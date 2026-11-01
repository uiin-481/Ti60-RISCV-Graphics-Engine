#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "software_render.h"
#include "bitblt_demo.h"
/* Fixed low-address memory exercises the production 32-bit DDR ABI on a
 * 64-bit host. Expected colors below are fixed RGB565 examples, not a copy
 * of the renderer's blend loop. Guard pixels cover clipping and row stride. */
typedef struct {int x,y;uint16_t color;} probe_t;
static probe_t probes[512];
static unsigned probe_count;
/* Evaluate one destination pixel independently of the renderer's row loops.
 * Scene tests use the real generated assets/commands, including source crops,
 * clipping, instance alpha override, draw order and the last HUD operation. */
static uint16_t blend_pixel(uint16_t src,uint16_t dst,unsigned alpha) {
    unsigned value=0;
    const unsigned shifts[]={0,5,11},masks[]={31,63,31};
    for(unsigned c=0;c<3;c++) {
        int s=(src>>shifts[c])&masks[c],d=(dst>>shifts[c])&masks[c];
        value|=(unsigned)(255*d+(int)alpha*(s-d)+127)/255u<<shifts[c];
    }
    return (uint16_t)value;
}
static void reference(unsigned op,int x,int y,const engine_surface_t *source,
                      unsigned w,unsigned h,uint16_t color,uint16_t key,unsigned alpha,unsigned keyed) {
    for(unsigned i=0;i<probe_count;i++) {
        int dx=probes[i].x-x,dy=probes[i].y-y;
        if(dx<0 || dy<0 || (unsigned)dx>=w || (unsigned)dy>=h) continue;
        uint16_t s=color;
        if(op!=ENGINE_OP_FILL) {
            if((unsigned)dx>=source->width || (unsigned)dy>=source->height) continue;
            s=*(uint16_t *)(uintptr_t)(source->address+(unsigned)dy*source->stride+(unsigned)dx*2u);
        }
        if((op==ENGINE_OP_KEY || (op==ENGINE_OP_ALPHA && keyed)) && s==key) continue;
        probes[i].color=op==ENGINE_OP_ALPHA?blend_pixel(s,probes[i].color,alpha):s;
    }
}
static void check_scenes(unsigned char *memory) {
    engine_asset_t *assets=(engine_asset_t *)(memory+0x800000);
    uint32_t address=(uint32_t)(uintptr_t)memory;
    uint32_t textures=address+0x900000,picture0=address+0xb00000,picture1=address+0xc00000;
    uint32_t hud=address+0xe00000,extra=address+0xf00000,day=address+0x1100000,night=address+0x1200000,disc=address+0x1400000;
    engine_surface_t target={address+0x200000,DEMO_WIDTH,DEMO_HEIGHT,(DEMO_WIDTH+8u)*2u};
    uint16_t *canvas=(uint16_t *)(uintptr_t)target.address;
    demo_assets(assets,(void *)(uintptr_t)textures,textures,hud);
    demo_scene_assets(assets,(void *)(uintptr_t)extra,extra);
    demo_picture((uint16_t *)(uintptr_t)picture0,0);demo_picture((uint16_t *)(uintptr_t)picture1,1);
    demo_landscape_prepare((void *)(uintptr_t)day,(void *)(uintptr_t)night,(void *)(uintptr_t)disc);
    engine_surface_t sources[DEMO_SOURCE_COUNT];demo_sources(sources,assets,picture0,picture1,night,hud);
    probe_count=0;
    for(unsigned y=0;y<DEMO_HEIGHT;y+=47) for(unsigned x=0;x<DEMO_WIDTH;x+=61)
        probes[probe_count++]=(probe_t){(int)x,(int)y,0};
    probes[probe_count++]=(probe_t){959,1079,0};
    probes[probe_count++]=(probe_t){0,191,0};
    probes[probe_count++]=(probe_t){959,191,0};
    static const unsigned stress_sizes[]={8,16,24,32};
    for(unsigned test=0;test<=DEMO_TEST_STRESS;test++)
    for(unsigned size=0;size<(test==DEMO_TEST_STRESS?4u:1u);size++)
    for(unsigned frame=0;frame<2;frame++) {
        demo_config_t c=demo_default();c.test=test;c.mode=test>=DEMO_TEST_GALAXY;
        c.count=test==DEMO_TEST_STRESS?DEMO_STRESS_MAX_COUNT:32;
        if(test==DEMO_TEST_STRESS) c.size=size;
        c.width=test==DEMO_TEST_LANDSCAPE?768:128;c.height=test==DEMO_TEST_LANDSCAPE?640:80;
        unsigned phase=demo_motion_phase(&c,frame?63:0,frame?537:0);
        demo_metrics_t metrics={0};demo_hud((uint16_t *)(uintptr_t)hud,&c,&metrics,1);
        if(test==DEMO_TEST_LANDSCAPE) demo_landscape_update(&c,phase);
        for(unsigned i=0;i<(DEMO_WIDTH+8u)*DEMO_HEIGHT;i++) canvas[i]=0xdead;
        for(unsigned i=0;i<probe_count;i++) probes[i].color=c.mode?DEMO_BACKGROUND:0xdead;
        if(!c.mode) {
            demo_rect_t commands[9];
            for(unsigned first=0;;) {
                commands[8].op=0xfeedabcd;
                unsigned n=demo_test_commands(&c,phase,first,commands,8);
                assert(n<=8 && commands[8].op==0xfeedabcd && first<100000);
                if(!n) break;
                for(unsigned i=0;i<n;i++) {
                    const demo_rect_t *r=&commands[i];assert(r->source<DEMO_SOURCE_COUNT);
                    if(r->source) assert(r->source_x<sources[r->source].width && r->source_y<sources[r->source].height);
                    engine_surface_t view=demo_source_view(r,sources);
                    assert(!software_rectangle(r->op,&target,r->x,r->y,r->source?&view:0,
                        r->width,r->height,r->color,DEMO_KEY,r->alpha,r->key));
                    reference(r->op,r->x,r->y,&view,r->width,r->height,r->color,DEMO_KEY,r->alpha,r->key);
                }
                first+=n;
            }
        } else {
            engine_instance_t *instances=(engine_instance_t *)(memory+0x1500000);
            if(test==DEMO_TEST_STRESS) {demo_stress_prepare(&c,instances);demo_stress_update(&c,phase,instances,0);}
            else demo_instances(&c,phase,instances);
            engine_scene_t scene={target,(uint32_t)(uintptr_t)assets,DEMO_ASSETS,
                (uint32_t)(uintptr_t)instances,demo_instance_count(&c),0,0,0,DEMO_BACKGROUND,0,0};
            assert(!software_render(&scene));
            for(unsigned i=0;i<scene.instance_count;i++) {
                const engine_instance_t *v=&instances[i];assert(v->asset<DEMO_ASSETS);
                const engine_asset_t *a=&assets[v->asset];
                if(test==DEMO_TEST_STRESS && i<c.count)
                    assert(a->width==stress_sizes[size] && a->height==stress_sizes[size]);
                engine_surface_t source={a->address,a->width,a->height,a->stride};
                unsigned op=(a->mode&2u)?ENGINE_OP_ALPHA:(a->mode&1u)?ENGINE_OP_KEY:ENGINE_OP_COPY;
                reference(op,v->x,v->y,&source,a->width,a->height,0,(uint16_t)a->key,
                    (v->flags&1u)?v->alpha:a->alpha,a->mode&1u);
            }
        }
        for(unsigned i=0;i<probe_count;i++) {
            uint16_t actual=canvas[probes[i].y*(DEMO_WIDTH+8u)+probes[i].x];
            if(actual!=probes[i].color) {fprintf(stderr,"scene=%u size_level=%u phase=%u pixel=%d,%d got=%04x expected=%04x\n",
                test,c.size,phase,probes[i].x,probes[i].y,actual,probes[i].color);assert(0);}
        }
        for(unsigned y=0;y<DEMO_HEIGHT;y++) for(unsigned x=DEMO_WIDTH;x<DEMO_WIDTH+8u;x++)
            assert(canvas[y*(DEMO_WIDTH+8u)+x]==0xdead);
        printf("CPU_SCENE_PASS scene=%u size_level=%u phase=%u objects=%u probes=%u row_guards=8640\n",test,c.size,phase,c.count,probe_count);
    }
}
int main(void) {
    unsigned char *memory=VirtualAlloc((void *)0x10000000,32u*1024u*1024u,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    assert(memory==(void *)0x10000000);
    uint16_t *dst=(uint16_t *)(memory+4096),*src=(uint16_t *)(memory+8192);
    engine_surface_t target={0x10001000,8,4,32},source={0x10002000,4,2,16};
    for(unsigned i=0;i<64;i++) dst[i]=0xdead;
    src[0]=0xf800;src[1]=0x07e0;src[2]=0xffff;src[3]=0xf81f;
    src[8]=0x001f;src[9]=0;src[10]=0xffff;src[11]=0xf81f;
    assert(!software_rectangle(ENGINE_OP_FILL,&target,-3,-2,0,11,6,0x001f,0,255,0));
    for(unsigned y=0;y<4;y++) for(unsigned x=0;x<16;x++) assert(dst[y*16+x]==(x<8?0x001f:0xdead));
    assert(!software_rectangle(ENGINE_OP_COPY,&target,-2,1,&source,4,2,0,0,255,0));
    assert(dst[16]==0xffff && dst[17]==0xf81f && dst[18]==0x001f);
    assert(!software_rectangle(ENGINE_OP_KEY,&target,4,0,&source,4,2,0,0xf81f,255,0));
    assert(dst[4]==0xf800 && dst[5]==0x07e0 && dst[6]==0xffff && dst[7]==0x001f);
    assert(!software_rectangle(ENGINE_OP_ALPHA,&target,0,3,&source,4,2,0,0xf81f,128,1));
    assert(dst[48]==0x800f && dst[49]==0x040f && dst[50]==0x841f && dst[51]==0x001f);
    engine_asset_t *asset=(engine_asset_t *)(memory+12288);
    engine_instance_t *instances=(engine_instance_t *)(memory+16384);
    *asset=(engine_asset_t){source.address,source.stride,4,2,0xf81f,ENGINE_ASSET_MODE_KEY_ALPHA,128,1,{0,0,0}};
    instances[0]=(engine_instance_t){0,0,0,255,0,0,0};
    instances[1]=(engine_instance_t){1,0,0,255,1,1,0};
    engine_scene_t scene={target,0x10003000,1,0x10004000,2,0,0,0,0x001f,0,0};
    assert(!software_render(&scene));
    assert(dst[0]==0x800f && dst[1]==0xf800 && dst[2]==0x07e0 && dst[3]==0xffff && dst[4]==0x001f);
    for(unsigned y=0;y<4;y++) for(unsigned x=8;x<16;x++) assert(dst[y*16+x]==0xdead);
    check_scenes(memory);
    VirtualFree(memory,0,MEM_RELEASE);
    puts("CPU_PIXELS_PASS fill+copy+key+alpha+clipping+stride+draw_order+five_current_scenes+stress32768_sizes8_16_24_32+independent_pixel_probes");
}
