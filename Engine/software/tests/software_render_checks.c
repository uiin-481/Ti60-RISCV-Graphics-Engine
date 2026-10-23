#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <assert.h>
#include <limits.h>
#include <stdio.h>
#include <string.h>
#include "software_render.h"

#define BASE 0x10000000u
static uint8_t *memory;
static uint16_t expected[272u*256u];
static uint16_t blend(uint16_t source,uint16_t target,unsigned alpha) {
    /* Independent real-valued RGB565 contract; denominator 255 has no
     * half-integer ties. The renderer itself uses integer arithmetic. */
    const unsigned shifts[]={11,5,0},masks[]={31,63,31};
    unsigned value=0;
    for(unsigned i=0;i<3;i++) {
        double c=(((source>>shifts[i])&masks[i])*alpha+
                  ((target>>shifts[i])&masks[i])*(255u-alpha))/255.0;
        value|=(unsigned)(c+0.5)<<shifts[i];
    }
    return (uint16_t)value;
}
static void oracle(unsigned op,const engine_surface_t *t,int dx,int dy,const engine_surface_t *s,
                   unsigned width,unsigned height,uint16_t color,unsigned alpha,unsigned keyed) {
    for(unsigned y=0;y<t->height;y++) for(unsigned x=0;x<t->width;x++) {
        int64_t sx=(int64_t)x-dx,sy=(int64_t)y-dy;
        if(sx<0 || sy<0 || (uint64_t)sx>=width || (uint64_t)sy>=height) continue;
        uint16_t c=color;
        if(op!=ENGINE_OP_FILL) {
            if((uint64_t)sx>=s->width || (uint64_t)sy>=s->height) continue;
            c=*(const uint16_t *)(uintptr_t)(s->address+(unsigned)sy*s->stride+(unsigned)sx*2u);
        }
        if((op==ENGINE_OP_KEY || (op==ENGINE_OP_ALPHA && keyed)) && c==0xf81f) continue;
        unsigned at=y*t->stride/2u+x;
        expected[at]=op==ENGINE_OP_ALPHA?blend(c,expected[at],alpha):c;
    }
}
static void rectangles(void) {
    engine_surface_t t={BASE,256,256,544},s={BASE+0x100000u,256,256,528};
    uint16_t *dst=(uint16_t *)memory,*src=(uint16_t *)(memory+0x100000u);
    for(unsigned y=0;y<256;y++) for(unsigned x=0;x<256;x++) src[y*264u+x]=(uint16_t)(y*256u+x);
    const unsigned alphas[]={0,1,63,127,128,254,255};
    const int positions[][2]={{0,0},{-37,19},{23,-41},{255,255},{INT_MAX,1},{INT_MIN,1},{1,INT_MAX},{1,INT_MIN}};
    unsigned cases=0;
    for(unsigned op=ENGINE_OP_FILL;op<=ENGINE_OP_ALPHA;op++)
        for(unsigned ai=0;ai<7;ai++) for(unsigned pi=0;pi<8;pi++)
            for(unsigned key=0;key<(op==ENGINE_OP_ALPHA?2u:1u);key++) {
                for(unsigned i=0;i<272u*256u;i++) dst[i]=expected[i]=(uint16_t)(i*40503u+17u);
                oracle(op,&t,positions[pi][0],positions[pi][1],&s,300,300,0x5b6d,alphas[ai],key);
                assert(!software_rectangle(op,&t,positions[pi][0],positions[pi][1],&s,300,300,0x5b6d,0xf81f,alphas[ai],key));
                assert(!memcmp(dst,expected,sizeof(expected)));cases++;
            }
    assert(software_rectangle(ENGINE_OP_FILL,&t,0,0,0,65536,1,0,0,255,0)==-2);
    assert(software_rectangle(ENGINE_OP_COPY,&t,0,0,&s,1,1,0,0,255,1)==-2);
    assert(software_rectangle(ENGINE_OP_ALPHA,&t,0,0,&s,1,1,0,0,255,2)==-2);
    printf("RECTANGLE_PASS cases=%u all_rgb565_colors source_clip signed_extremes stride_guards\n",cases);
}
static void scenes(void) {
    engine_surface_t t={BASE,32,32,80};
    uint16_t *dst=(uint16_t *)memory;
    engine_asset_t *assets=(engine_asset_t *)(memory+0x200000u);
    engine_instance_t *v=(engine_instance_t *)(memory+0x210000u);
    for(unsigned i=0;i<4;i++) {
        assets[i]=(engine_asset_t){BASE+0x100000u,528,24,24,0xf81f,(uint8_t)i,128,1,{0,0,0}};
        v[i]=(engine_instance_t){(int16_t)((int)i*7-11),(int16_t)((int)i*9-13),(uint16_t)i,255,1,i,i};
    }
    engine_scene_t scene={t,BASE+0x200000u,4,BASE+0x210000u,4,0,0,0,0x20e4,0,0};
    for(unsigned alpha=0;alpha<256;alpha++) for(unsigned preserve=0;preserve<2;preserve++) {
        for(unsigned i=0;i<40u*32u;i++) dst[i]=expected[i]=(uint16_t)(i*2531u+19u);
        scene.preserve=(uint8_t)preserve;
        if(!preserve) oracle(ENGINE_OP_FILL,&t,0,0,0,32,32,scene.background,255,0);
        for(unsigned i=0;i<4;i++) {
            v[i].alpha=(uint8_t)alpha;
            engine_surface_t source={assets[i].address,24,24,assets[i].stride};
            unsigned op=i&2u?ENGINE_OP_ALPHA:i&1u?ENGINE_OP_KEY:ENGINE_OP_COPY;
            oracle(op,&t,v[i].x,v[i].y,&source,24,24,0,alpha,i&1u);
        }
        assert(!software_render(&scene));
        assert(!memcmp(dst,expected,40u*32u*2u));
    }
    puts("SCENE_PASS all_256_alphas ordered_overlap key_holes preserve stride_guards");
}
#ifdef RENDER_BASELINE
int baseline_rectangle(unsigned,const engine_surface_t *,int,int,const engine_surface_t *,unsigned,unsigned,uint16_t,uint16_t,uint8_t,unsigned);
int baseline_render(const engine_scene_t *);
static double timestamp(void) {
    LARGE_INTEGER t,hz;QueryPerformanceCounter(&t);QueryPerformanceFrequency(&hz);
    return (double)t.QuadPart/(double)hz.QuadPart;
}
static void benchmark(void) {
    engine_surface_t t={BASE,768,640,1536},s={BASE+0x100000u,768,640,1536};
    uint16_t *src=(uint16_t *)(memory+0x100000u);
    for(unsigned i=0;i<768u*640u;i++) src[i]=i%7u?(uint16_t)(i*1769u):0xf81fu;
    engine_asset_t *asset=(engine_asset_t *)(memory+0x200000u);
    engine_instance_t *v=(engine_instance_t *)(memory+0x210000u);
    *asset=(engine_asset_t){s.address,s.stride,768,640,0xf81f,ENGINE_ASSET_MODE_KEY_ALPHA,128,1,{0,0,0}};
    *v=(engine_instance_t){0,0,0,128,1,0,0};
    engine_scene_t scene={t,BASE+0x200000u,1,BASE+0x210000u,1,0,0,0,0,0,1};
    uint8_t *reference=memory+0x300000u;
    const unsigned alphas[]={0,128,255};
    for(unsigned path=0;path<2;path++) for(unsigned a=0;a<3;a++) {
        double values[2][5];
        v->alpha=(uint8_t)alphas[a];
        for(unsigned trial=0;trial<5;trial++) for(unsigned order=0;order<2;order++) {
            unsigned old=(order+trial)&1u;memset(memory,0x5a,768u*640u*2u);
            double start=timestamp();
            for(unsigned frame=0;frame<48;frame++) {
                int result=path?(old?baseline_render(&scene):software_render(&scene)):
                    (old?baseline_rectangle(ENGINE_OP_ALPHA,&t,0,0,&s,768,640,0,0xf81f,(uint8_t)alphas[a],1):
                         software_rectangle(ENGINE_OP_ALPHA,&t,0,0,&s,768,640,0,0xf81f,(uint8_t)alphas[a],1));
                assert(!result);
            }
            values[old][trial]=(timestamp()-start)*1000000.0/48.0;
            if(!order) memcpy(reference,memory,768u*640u*2u);
            else assert(!memcmp(reference,memory,768u*640u*2u));
        }
        for(unsigned side=0;side<2;side++) for(unsigned i=0;i<5;i++) for(unsigned j=i+1;j<5;j++)
            if(values[side][j]<values[side][i]) {double v=values[side][i];values[side][i]=values[side][j];values[side][j]=v;}
        printf("BENCH path=%s alpha=%u before_us=%.3f after_us=%.3f ratio=%.4f identical_pixels=1\n",
            path?"scene":"rectangle",alphas[a],values[1][2],values[0][2],values[1][2]/values[0][2]);
    }
}
#endif
int main(void) {
    memory=VirtualAlloc((void *)BASE,8u*1024u*1024u,MEM_COMMIT|MEM_RESERVE,PAGE_READWRITE);
    assert(memory==(void *)BASE);
    rectangles();scenes();
#ifdef RENDER_BASELINE
    benchmark();
#endif
    VirtualFree(memory,0,MEM_RELEASE);
    puts("SOFTWARE_RENDER_PASS");
}
