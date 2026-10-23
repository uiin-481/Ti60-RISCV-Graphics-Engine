#include "bitblt_demo.h"
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static engine_asset_t assets[DEMO_ASSETS];
static uint16_t textures[50000];
static uint8_t extra[DEMO_EXTRA_USED];
static engine_instance_t instances[DEMO_MAX_INSTANCES],seam[DEMO_MAX_INSTANCES];
static engine_tile_t tiles[DEMO_TILE_COUNT];
static uint32_t refs[DEMO_REF_CAPACITY+1],scratch[DEMO_TILE_COUNT+2*DEMO_MAX_INSTANCES+1];
static void stress_coverage(const demo_config_t *c,unsigned phase,void *memory,unsigned slot) {
    uint8_t *bank=(uint8_t *)memory+slot*demo_stress_stride(c);
    const engine_instance_t *v=(const engine_instance_t *)bank;
    const engine_tile_t *tiles=(const engine_tile_t *)(bank+demo_stress_headers(c));
    const uint32_t *references=(const uint32_t *)(bank+demo_stress_refs(c));
    unsigned count=demo_stress_bins(c,phase,memory,slot),total=0;
    assert(count<=4u*c->count+DEMO_STRESS_HUD_REFS);
    // 独立地逐块检查矩形相交，验证边缘裁切、完整覆盖和透明叠加顺序。
    for(unsigned tile=0;tile<DEMO_TILE_COUNT;tile++) {
        int left=(tile%15u)*64u,top=(tile/15u)*64u;
        int right=left+64,bottom=top+64;
        if(right>(int)DEMO_WIDTH) right=DEMO_WIDTH;
        if(bottom>(int)DEMO_HEIGHT) bottom=DEMO_HEIGHT;
        unsigned found=0;assert(tiles[tile].offset==total);
        for(unsigned j=0;j<tiles[tile].count;j++) {
            unsigned index=references[total+j];assert(index<=c->count);
            if(j) assert(index>references[total+j-1u]);
        }
        for(unsigned i=0;i<=c->count;i++) {
            const engine_asset_t *a=assets+v[i].asset;
            if((tile>=45u || i==c->count) && v[i].x<right && v[i].x+a->width>left && v[i].y<bottom && v[i].y+a->height>top) {
                while(found<tiles[tile].count && references[total+found]<i) found++;
                assert(found<tiles[tile].count && references[total+found]==i);
            }
        }
        total+=tiles[tile].count;
    }
    assert(total==count);
}
static void stress_bounds(void) {
    const unsigned counts[]={0,1,16384,DEMO_STRESS_MAX_COUNT},sizes[]={6,10,16,24};
    for(unsigned ci=0;ci<4;ci++) for(unsigned size=0;size<4;size++) for(unsigned dense=0;dense<2;dense++) {
        demo_config_t c=demo_default();c.test=DEMO_TEST_STRESS;c.mode=1;
        c.count=counts[ci];c.size=size;c.concentrated=dense;c.alpha=96;
        unsigned bytes=demo_stress_bytes(&c),stride=demo_stress_stride(&c);
        uint8_t *memory=malloc(bytes+16u),*other=malloc(stride);assert(memory && other);
        memset(memory+bytes,0xa5,16u);demo_stress_prepare(&c,memory);
        memcpy(other,memory+stride,stride);
        uint32_t *previous=malloc((c.count+1u)*4u);assert(previous);
        for(unsigned frame=0;frame<96u;frame++) {
            unsigned phase=demo_motion_phase(&c,0,frame*2u);
            demo_stress_update(&c,phase,memory,0);
            const engine_instance_t *v=(const engine_instance_t *)memory,*identity=(const engine_instance_t *)other;
            for(unsigned i=0;i<c.count;i++) {
                assert(v[i].x>=-(int)sizes[size] && v[i].x<(int)DEMO_WIDTH);
                assert(v[i].y>=(int)DEMO_HUD_HEIGHT-(int)sizes[size] && v[i].y<(int)DEMO_HEIGHT);
                assert(v[i].asset==identity[i].asset && v[i].alpha==identity[i].alpha && v[i].draw_order==i && v[i].object_handle==i);
                if(frame) {
                    int x=(int16_t)(previous[i]&65535u),y=(int16_t)(previous[i]>>16);
                    unsigned dx=(v[i].x-x+(int)DEMO_WIDTH+(int)sizes[size])%(DEMO_WIDTH+sizes[size]);
                    unsigned dy=(v[i].y-y+(int)DEMO_HEIGHT-(int)DEMO_HUD_HEIGHT+(int)sizes[size])%(DEMO_HEIGHT-DEMO_HUD_HEIGHT+sizes[size]);
                    assert(dx<=1 && dy<=1);
                }
                previous[i]=(uint16_t)v[i].x|((uint32_t)(uint16_t)v[i].y<<16);
            }
            assert(v[c.count].asset==DEMO_HUD_ASSET && v[c.count].x==0 && v[c.count].y==0);
            if(frame==0 || frame==95) stress_coverage(&c,phase,memory,0);
        }
        const unsigned edge_phases[]={(DEMO_WIDTH+sizes[size])*4u-1u,(DEMO_HEIGHT-DEMO_HUD_HEIGHT+sizes[size])*16u-1u,123456u};
        for(unsigned edge=0;edge<3u;edge++) {
            demo_stress_update(&c,edge_phases[edge],memory,0);stress_coverage(&c,edge_phases[edge],memory,0);
        }
        assert(!memcmp(other,memory+stride,stride));
        memcpy(other,memory,stride);demo_stress_update(&c,123456u,memory,1);
        stress_coverage(&c,123456u,memory,1);
        assert(!memcmp(other,memory,stride));
        for(unsigned i=0;i<16u;i++) assert(memory[bytes+i]==0xa5);
        demo_config_t decoded;
        assert(!demo_config_decode(&decoded,c.count,demo_config_flags(&c),demo_config_details(&c),demo_config_style(&c)));
        assert(decoded.test==DEMO_TEST_STRESS && decoded.count==c.count);
        assert(demo_config_decode(&decoded,DEMO_STRESS_MAX_COUNT+1u,demo_config_flags(&c),demo_config_details(&c),demo_config_style(&c))==-1);
        free(previous);free(other);free(memory);
    }
    demo_config_t c=demo_default();c.test=DEMO_TEST_STRESS;c.mode=1;c.count=1;c.size=2;
    uint8_t *memory=malloc(demo_stress_bytes(&c));assert(memory);demo_stress_prepare(&c,memory);
    int minx=960,maxx=-16;
    for(unsigned video=0;video<2400u;video++) {
        demo_stress_update(&c,demo_motion_phase(&c,0,video),memory,0);
        engine_instance_t *v=(engine_instance_t *)memory;
        if(v[0].x<minx) minx=v[0].x;
        if(v[0].x>maxx) maxx=v[0].x;
    }
    assert(maxx-minx>=960);free(memory);
}
static unsigned sky_color(uint16_t color) {
    const unsigned colors[]={0x464a69,0x544e71,0x785a79,0xad7284,0xd8948f,0xedb5a2,0xd4b4b6};
    for(unsigned i=0;i<7;i++) {
        unsigned v=colors[i],rgb=((v>>8)&0xf800u)|((v>>5)&0x07e0u)|((v>>3)&31u);
        if(abs((int)(color>>11)-(int)(rgb>>11))<=1 && abs((int)((color>>5)&63u)-(int)((rgb>>5)&63u))<=1 && abs((int)(color&31u)-(int)(rgb&31u))<=1) return 1;
    }
    return 0;
}
static void landscape_motion(void) {
    unsigned bytes=DEMO_PICTURE_WIDTH*DEMO_PICTURE_HEIGHT*2u;
    uint16_t *planes[3];
    for(unsigned i=0;i<3;i++) {planes[i]=malloc(bytes+4u);assert(planes[i]);planes[i][bytes/2u]=0x55aa;}
    planes[2][136u*129u]=0x55aa;
    demo_landscape_prepare(planes[0],planes[1],planes[2]);
    demo_config_t c=demo_default();c.test=DEMO_TEST_LANDSCAPE;c.width=768;c.height=640;c.alpha=255;
    for(unsigned frame=0;frame<=32;frame++) {
        unsigned phase=frame*256u;
        demo_landscape_update(&c,phase);
        int cx=506+demo_landscape_sine(phase)*112/32767,cy=163-demo_landscape_sine(phase+2048u)*36/32767;
        unsigned alpha=((unsigned)(32767-demo_landscape_sine(phase+3520u))*255u+32767u)/65534u;
        unsigned red=(255u*(255u-alpha)+217u*alpha+127u)/255u;
        unsigned green=(204u*(255u-alpha)+220u*alpha+127u)/255u;
        unsigned blue=(159u*(255u-alpha)+193u*alpha+127u)/255u;
        for(int y=-64;y<=64;y++) for(int x=-64;x<=64;x++) {
            unsigned ink=x*x+y*y<=4096 && sky_color(planes[0][(cy+y)*768+cx+x]);
            uint16_t actual=planes[2][(y+64)*136+x+64];
            if(!ink) assert(actual==DEMO_KEY);
            else {
                assert(abs((int)(actual>>11)*255-(int)red*31)<=255);
                assert(abs((int)((actual>>5)&63u)*255-(int)green*63)<=255);
                assert(abs((int)(actual&31u)*255-(int)blue*31)<=255);
            }
        }
        assert(planes[2][136u*129u]==0x55aa);
        for(unsigned i=0;i<3;i++) assert(planes[i][bytes/2u]==0x55aa);
    }
    for(unsigned value=0;value<256;value+=17) {
        unsigned sums[3]={0,0,0};
        for(unsigned y=0;y<4;y++) for(unsigned x=0;x<4;x++) {
            uint16_t color=demo_dither_rgb(value*0x10101u,x,y);
            sums[0]+=color>>11;sums[1]+=(color>>5)&63u;sums[2]+=color&31u;
        }
        assert(abs((int)sums[0]*255-(int)value*31*16)<=128);
        assert(abs((int)sums[1]*255-(int)value*63*16)<=128);
        assert(abs((int)sums[2]*255-(int)value*31*16)<=128);
    }
    unsigned previous=0;
    for(unsigned sequence=0;sequence<=1440;sequence++) {
        unsigned phase=demo_motion_phase(&c,0,sequence),alpha=0;demo_rect_t commands[8];
        for(unsigned first=0;;) {
            unsigned n=demo_test_commands(&c,phase,first,commands,8);if(!n) break;
            for(unsigned j=0;j<n;j++) if(commands[j].source==DEMO_SOURCE_NIGHT) alpha=commands[j].alpha;
            first+=n;
        }
        if(sequence) assert((int)alpha-(int)previous<=1 && (int)previous-(int)alpha<=1);
        previous=alpha;
    }
    for(unsigned i=0;i<3;i++) free(planes[i]);
}
static void scenic_bounds(void) {
    engine_surface_t sources[DEMO_SOURCE_COUNT];
    demo_sources(sources,assets,0xb00000,0xc00000,DEMO_NIGHT_ADDRESS,0xe00000);
    const unsigned counts[]={0,1,224,4096},sizes[][2]={{1,1},{40,40},{768,640}};
    const unsigned phases[]={0,1,255,328,512,1023,1024};
    for(unsigned scene=1;scene<=2;scene++) for(unsigned count=0;count<4;count++)
        for(unsigned size=0;size<3;size++) for(unsigned phase=0;phase<7;phase++) {
            demo_config_t c=demo_default();c.test=scene;c.count=counts[count];
            c.width=sizes[size][0];c.height=sizes[size][1];c.alpha=255;
            demo_rect_t batch[9],last={0};unsigned first=0;
            for(;;) {
                batch[8].width=0xa5a5a5a5u;
                unsigned n=demo_test_commands(&c,scene==1?phases[phase]*8u:phases[phase],first,batch,8);
                assert(batch[8].width==0xa5a5a5a5u && n<=8u);
                if(!n) break;
                for(unsigned i=0;i<n;i++) {
                    const demo_rect_t *r=batch+i;
                    assert(r->width && r->height && r->source<DEMO_SOURCE_COUNT);
                    assert(r->key<=1u && (!r->key || r->op==ENGINE_OP_ALPHA));
                    if(r->source) {
                        assert(r->source_x+r->width<=sources[r->source].width);
                        assert(r->source_y+r->height<=sources[r->source].height);
                    }
                    last=*r;
                }
                first+=n;assert(first<DEMO_MAX_COUNT*3u+1024u);
            }
            assert(first>2u && last.source==DEMO_SOURCE_HUD);
        }
}
int main(int argc,char **argv) {
    assert(argc==2);FILE *file=fopen(argv[1],"rb");assert(file);
    demo_serial_t parser={0};demo_config_t config=demo_default();unsigned packets=0;
    int b;while((b=fgetc(file))!=EOF) packets+=demo_serial_feed(&parser,(uint8_t)b,&config);fclose(file);
    assert(packets==5 && parser.rejected>=1 && config.count==4096 && demo_config_flags(&config)==111);
    assert(config.width==768 && config.height==640 && config.test==3 && config.picture==1 && config.color==0xf800 && config.alpha==77);
    demo_config_t before=config;
    assert(demo_config_decode(&config,4097,19,demo_config_details(&before),demo_config_style(&before))==-1);
    assert(demo_config_decode(&config,0,19,0,demo_config_style(&before))==-1);
    assert(config.width==before.width && config.count==before.count);
    demo_assets(assets,textures,0x900000,0xe00000);
    demo_scene_assets(assets,extra,DEMO_EXTRA_ADDRESS);
    stress_bounds();
    scenic_bounds();
    landscape_motion();
    for(unsigned size=0;size<4;size++) for(unsigned dense=0;dense<2;dense++) {
        config=demo_default();config.test=DEMO_TEST_GALAXY;config.mode=1;config.alpha=255;
        config.count=DEMO_MAX_COUNT;config.size=size;config.concentrated=dense;
        demo_instances(&config,0,instances);demo_instances(&config,DEMO_MOTION_PHASES,seam);
        assert(!__builtin_memcmp(instances,seam,sizeof(instances)));
        unsigned objects=demo_instance_count(&config);
        for(unsigned phase=0;phase<DEMO_MOTION_PHASES;phase+=8u) {
            demo_instances(&config,phase,instances);
            for(unsigned i=0;i<objects-1u;i++) {
                const engine_asset_t *a=assets+instances[i].asset;
                assert(instances[i].x>=0 && instances[i].y>=(int)DEMO_HUD_HEIGHT);
                assert((unsigned)instances[i].x+a->width<=DEMO_WIDTH);
                assert((unsigned)instances[i].y+a->height<=DEMO_HEIGHT);
            }
            if(phase!=0 && phase!=504 && phase!=1016) continue;
            unsigned n=DEMO_TILE_COUNT+2u*objects;scratch[n]=0xfeedabcd;refs[DEMO_REF_CAPACITY]=0xfeedabcd;
            uint32_t count;
            assert(!engine_build_tiles(assets,DEMO_ASSETS,instances,objects,DEMO_WIDTH,DEMO_HEIGHT,
                tiles,DEMO_TILE_COUNT,refs,DEMO_REF_CAPACITY,scratch,n,&count,0,0,0));
            assert(scratch[n]==0xfeedabcd && refs[DEMO_REF_CAPACITY]==0xfeedabcd && count<=DEMO_REF_CAPACITY);
            /* Independent rectangle/tile intersection oracle: exact coverage and draw order. */
            unsigned total=0;
            for(unsigned tile=0;tile<DEMO_TILE_COUNT;tile++) {
                unsigned columns=(DEMO_WIDTH+63u)/64u;
                int x=(tile%columns)*64,y=(tile/columns)*64;unsigned found=0;
                for(unsigned i=0;i<objects;i++) {
                    engine_instance_t *v=&instances[i];engine_asset_t *a=&assets[v->asset];
                    if(v->x<x+64 && v->x+a->width>x && v->y<y+64 && v->y+a->height>y) {
                        assert(found<tiles[tile].count && refs[tiles[tile].offset+found]==i);found++;
                    }
                }
                assert(found==tiles[tile].count);total+=found;
            }
            assert(total==count);
        }
    }
    config.count=0;config.alpha=0;demo_instances(&config,0,instances);uint32_t count;
    assert(!engine_build_tiles(assets,DEMO_ASSETS,instances,demo_instance_count(&config),DEMO_WIDTH,DEMO_HEIGHT,tiles,DEMO_TILE_COUNT,
        refs,DEMO_REF_CAPACITY,scratch,sizeof(scratch)/4,&count,0,0,0));
    assert(count==((DEMO_WIDTH+63u)/64u)*((DEMO_HUD_HEIGHT+63u)/64u));
    config.test=DEMO_TEST_LANDSCAPE;config.mode=0;config.speed=1;config.paused=0;
    assert(demo_motion_phase(&config,99,0)==0 && demo_motion_phase(&config,99,720)==4096 && demo_motion_phase(&config,99,1440)==0);
    config.paused=1;assert(demo_motion_phase(&config,99,720)==0);
    config.test=DEMO_TEST_OVERVIEW;assert(demo_motion_phase(&config,99,720)==99);
    puts("BITBLT_HOST_PASS: five scenes; stress 32768 particles, continuous small steps, full-screen travel, stable identity and immutable in-flight slot");
    return 0;
}
