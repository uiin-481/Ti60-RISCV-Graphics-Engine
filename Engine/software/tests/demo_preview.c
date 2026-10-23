#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "software_render.h"
#include "bitblt_demo.h"

static void save(const char *directory,const char *name,const void *pixels,unsigned bytes) {
    char path[1024];int n=snprintf(path,sizeof(path),"%s/%s.rgb565",directory,name);
    assert(n>0 && (unsigned)n<sizeof(path));FILE *file=fopen(path,"wb");assert(file);
    assert(fwrite(pixels,1,bytes,file)==bytes);assert(!fclose(file));
}
static void check_hud_updates(uint16_t *hud,demo_config_t c) {
    static uint16_t expected[DEMO_WIDTH*DEMO_HUD_HEIGHT];
    const demo_metrics_t values[]={
        {.fps10=600,.render_us=1324900,.errors=9999},
        {.fps10=97,.render_us=900,.errors=1},
        {0}};
    c.paused=0;demo_hud(hud,&c,&values[0],0);
    for(unsigned i=0;i<sizeof(values)/sizeof(values[0]);i++) {
        demo_hud_metrics(hud,&c,&values[i]);
        memcpy(expected,hud,sizeof(expected));
        demo_hud(hud,&c,&values[i],0);
        assert(!memcmp(expected,hud,sizeof(expected)));
        assert(hud[-1]==0xabcd && hud[DEMO_WIDTH*DEMO_HUD_HEIGHT]==0xdcba);
    }
}
static void check_pan_continuity(void) {
    const unsigned dimensions[][2]={{128,80},{768,640},{767,639}};
    for(unsigned d=0;d<3;d++) {
        demo_config_t c=demo_default();c.width=dimensions[d][0];c.height=dimensions[d][1];
        for(unsigned window=0;window<c.count;window++) {
            unsigned first=1u+window*(9u+c.size)+6u;
            demo_rect_t previous,start;unsigned moved=0;
            for(unsigned tick=0;tick<=DEMO_PHASES;tick++) {
                demo_rect_t r;
                assert(demo_test_commands(&c,tick&(DEMO_PHASES-1u),first,&r,1)==1);
                assert(r.op==ENGINE_OP_COPY);
                assert(r.source_x+c.width<=DEMO_PICTURE_WIDTH && r.source_y+c.height<=DEMO_PICTURE_HEIGHT);
                if(!tick) start=r;
                else {
                    int dx=(int)r.source_x-(int)previous.source_x,dy=(int)r.source_y-(int)previous.source_y;
                    assert(dx>=-2 && dx<=2 && dy>=-1 && dy<=1);
                    moved+=dx!=0 || dy!=0;
                }
                if(tick==DEMO_PHASES) assert(r.source_x==start.source_x && r.source_y==start.source_y);
                previous=r;
            }
            if(!d) assert(moved);
        }
    }
}
static void check_stress_tiles(const demo_config_t *c,unsigned phase,engine_surface_t target,void *memory) {
    static uint16_t expected[DEMO_WIDTH*DEMO_HEIGHT];
    uint16_t *pixels=(uint16_t *)(uintptr_t)target.address;
    memcpy(expected,pixels,sizeof(expected));
    demo_stress_bins(c,phase,memory,0);
    const engine_instance_t *v=(const engine_instance_t *)memory;
    const engine_tile_t *tiles=(const engine_tile_t *)((uint8_t *)memory+demo_stress_headers(c));
    const uint32_t *references=(const uint32_t *)((uint8_t *)memory+demo_stress_refs(c));
    engine_instance_t *local=(engine_instance_t *)(uintptr_t)0x10900000;
    for(unsigned tile=0;tile<DEMO_TILE_COUNT;tile++) {
        unsigned x=(tile%15u)*64u,y=(tile/15u)*64u;
        unsigned width=DEMO_WIDTH-x<64u?DEMO_WIDTH-x:64u,height=DEMO_HEIGHT-y<64u?DEMO_HEIGHT-y:64u;
        assert(tiles[tile].count<=c->count+1u);
        for(unsigned j=0;j<tiles[tile].count;j++) {
            local[j]=v[references[tiles[tile].offset+j]];
            local[j].x-=(int)x;local[j].y-=(int)y;
        }
        engine_scene_t image={{target.address+y*target.stride+x*2u,width,height,target.stride},
            0x10700000,DEMO_ASSETS,0x10900000,tiles[tile].count,0,0,0,DEMO_BACKGROUND,0,0};
        assert(!software_render(&image));
    }
    assert(!memcmp(expected,pixels,sizeof(expected)));
}
int main(int argc,char **argv) {
    assert(argc==2 || (argc==3 && !strcmp(argv[2],"--flow")));
    check_pan_continuity();
    void *memory=VirtualAlloc((void *)0x10000000,24u*1024u*1024u,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    assert(memory==(void *)0x10000000);
    engine_surface_t target={0x10010000,DEMO_WIDTH,DEMO_HEIGHT,DEMO_WIDTH*2};
    engine_surface_t sources[DEMO_SOURCE_COUNT];
    uint16_t *pictures[2]={(uint16_t *)(uintptr_t)0x10300000,(uint16_t *)(uintptr_t)0x10400000};
    for(unsigned v=0;v<2;v++) {
        volatile uint16_t *before=(volatile uint16_t *)((uintptr_t)pictures[v]-2u);
        *before=0xabcd;pictures[v][768u*640u]=0xdcba;
        demo_picture(pictures[v],v);
        assert(*before==0xabcd && pictures[v][768u*640u]==0xdcba);
        assert(pictures[v][0]==(v?0x21e9:0x526e));
        assert(pictures[v][430u*768u+400u]==(v?0x19ea:0x21ca));
        assert(pictures[v][(v?130u:163u)*768u+(v?558u:506u)]==(v?0xdef8:0xfe73));
        save(argv[1],v?"picture_b":"picture_a",pictures[v],768u*640u*2u);
    }
    engine_asset_t *assets=(engine_asset_t *)(uintptr_t)0x10700000;
    demo_assets(assets,(void *)0x10600000,0x10600000,0x10500000);
    volatile uint16_t *extra=(volatile uint16_t *)(uintptr_t)0x10800000;
    extra[-1]=0xabcd;extra[DEMO_EXTRA_USED/2u]=0xdcba;
    demo_scene_assets(assets,(void *)extra,0x10800000);
    assert(extra[-1]==0xabcd && extra[DEMO_EXTRA_USED/2u]==0xdcba);
    assert(assets[DEMO_STAR_ASSET].address+128u==0x10800000+DEMO_EXTRA_USED);
    demo_picture((uint16_t *)(uintptr_t)0x10a00000,2);
    save(argv[1],"picture_night_aligned",(void *)(uintptr_t)0x10a00000,768u*640u*2u);
    demo_landscape_prepare((void *)0x11100000,(void *)0x11200000,(void *)0x11400000);
    demo_sources(sources,assets,0x10300000,0x10400000,0x11200000,0x10500000);
    /* The streamed boundary cases check source reads and batch bounds, without
     * rendering a huge stress frame or relying on the generator's pixel maths. */
    for(unsigned edge=0;edge<3;edge++) {
        demo_config_t c=demo_default();
        if(edge==0) c.count=0;
        if(edge==2) {c.count=4096;c.width=768;c.height=640;c.size=3;}
        demo_rect_t batch[9];unsigned images=0,blends=0;
        for(unsigned first=0;;) {
            memset(batch+8,0xa5,sizeof(batch[8]));
            unsigned n=demo_test_commands(&c,127,first,batch,8);if(!n) break;
            const unsigned char *guard=(const unsigned char *)(batch+8);
            for(unsigned k=0;k<sizeof(batch[8]);k++) assert(guard[k]==0xa5);
            for(unsigned k=0;k<n;k++) {
                const demo_rect_t *r=batch+k;
                assert(r->source<DEMO_SOURCE_COUNT && r->width && r->height);
                if(r->source) {
                    assert(r->source_x+r->width<=sources[r->source].width);
                    assert(r->source_y+r->height<=sources[r->source].height);
                }
                images+=r->op==ENGINE_OP_COPY && r->source!=DEMO_SOURCE_HUD;
                blends+=r->op==ENGINE_OP_ALPHA;
            }
            first+=n;
        }
        assert(images==c.count && blends==c.count*c.size);
    }
    uint16_t *hud=(uint16_t *)(uintptr_t)sources[4].address;
    for(unsigned scene=0;scene<15;scene++) {
        demo_config_t c=demo_default();c.mode=0;c.paused=1;c.color=DEMO_BACKGROUND;
        const char *name;unsigned phase=0;
        if(scene>=13) {c.test=4;c.mode=1;c.count=16384;c.size=2;c.alpha=96;phase=scene==14?16:0;name=scene==14?"stress_motion":"stress";}
        else if(scene==0) {c.test=1;c.width=768;c.height=640;c.alpha=255;name="landscape";}
        else if(scene==1) {c.test=1;c.width=768;c.height=640;c.alpha=255;phase=2048;name="landscape_motion";}
        else if(scene==2 || scene==3) {c.test=2;c.count=224;c.width=40;c.height=40;c.color=0xdc72;c.alpha=31;phase=scene==3?256:0;name=scene==3?"wave_motion":"wave";}
        else if(scene==4) {c.test=0;name="overview";}
        else if(scene==5) {c.test=0;phase=32;name="overview_motion";}
        else if(scene==6) {c.test=0;c.count=64;c.size=2;name="overview_64";}
        else if(scene>=10) {c.test=1;c.width=768;c.height=640;c.alpha=scene==10?0:255;c.key_enable=0;phase=scene==11?2624:0;name=scene==10?"landscape_day":scene==11?"landscape_night":"landscape_no_forest";}
        else {c.test=3;c.mode=1;c.count=768;c.size=3;c.alpha=255;c.concentrated=scene==9;phase=scene==8?256:0;name=scene==9?"galaxy_cluster":scene==8?"galaxy_motion":"galaxy";}
        if(c.test==DEMO_TEST_LANDSCAPE) demo_landscape_update(&c,phase);
        demo_metrics_t metrics={0};hud[-1]=0xabcd;hud[DEMO_WIDTH*DEMO_HUD_HEIGHT]=0xdcba;
        check_hud_updates(hud,c);
        demo_hud(hud,&c,&metrics,0);
        assert(hud[-1]==0xabcd && hud[DEMO_WIDTH*DEMO_HUD_HEIGHT]==0xdcba);
        demo_rect_t commands[8];
        if(c.mode) {
            engine_instance_t *instances=(engine_instance_t *)(uintptr_t)0x10710000;
            if(c.test==DEMO_TEST_STRESS) {
                instances=(engine_instance_t *)(uintptr_t)0x10b00000;
                demo_stress_prepare(&c,instances);demo_stress_update(&c,phase,instances,0);
            }
            else demo_instances(&c,phase,instances);
            engine_scene_t picture={target,0x10700000,DEMO_ASSETS,(uint32_t)(uintptr_t)instances,demo_instance_count(&c),0,0,0,DEMO_BACKGROUND,0,0};
            assert(!software_render(&picture));
        } else for(unsigned first=0;;) {
            unsigned n=demo_test_commands(&c,phase,first,commands,8);if(!n) break;
            for(unsigned i=0;i<n;i++) {
                demo_rect_t *r=&commands[i];
                assert(r->key<=1u && (!r->key || r->op==ENGINE_OP_ALPHA));
                assert(r->width && r->height && r->source<DEMO_SOURCE_COUNT);
                if(r->source) {
                    assert(r->source_x+r->width<=sources[r->source].width);
                    assert(r->source_y+r->height<=sources[r->source].height);
                }
                engine_surface_t view=demo_source_view(r,sources);
                assert(!software_rectangle(r->op,&target,r->x,r->y,r->source?&view:0,
                    r->width,r->height,r->color,DEMO_KEY,r->alpha,r->key));
            }
            first+=n;
        }
        save(argv[1],name,(void *)(uintptr_t)target.address,DEMO_WIDTH*DEMO_HEIGHT*2);
    }
    if(argc==3) {
        demo_config_t c=demo_default();c.test=DEMO_TEST_STRESS;c.mode=1;c.count=16384;c.size=2;c.alpha=96;
        engine_instance_t *instances=(engine_instance_t *)(uintptr_t)0x10b00000;
        demo_stress_prepare(&c,instances);demo_metrics_t metrics={0};demo_hud(hud,&c,&metrics,0);
        char path[1024];assert(snprintf(path,sizeof(path),"%s/flow.rgb565",argv[1])<(int)sizeof(path));
        FILE *video=fopen(path,"wb");assert(video);
        static uint16_t previous[DEMO_WIDTH*DEMO_HEIGHT];
        uint16_t *pixels=(uint16_t *)(uintptr_t)target.address;
        for(unsigned frame=0;frame<45;frame++) {
            unsigned phase=demo_motion_phase(&c,0,frame*4u);
            demo_stress_update(&c,phase,instances,0);
            engine_scene_t image={target,0x10700000,DEMO_ASSETS,0x10b00000,c.count+1u,0,0,0,DEMO_BACKGROUND,0,0};
            assert(!software_render(&image));
            check_stress_tiles(&c,phase,target,instances);
            if(frame) {
                unsigned dy=frame/2u-(frame-1u)/2u;
                for(unsigned y=232;y<1040;y++) for(unsigned x=40;x<920;x++)
                    assert(pixels[(y+dy)*DEMO_WIDTH+x+2u]==previous[y*DEMO_WIDTH+x]);
            }
            memcpy(previous,pixels,sizeof(previous));assert(fwrite(pixels,1,sizeof(previous),video)==sizeof(previous));
        }
        assert(!fclose(video));puts("FLOW_PIXEL_CONTINUITY_PASS 45 frames, 15 FPS samples, coherent translated pixels; cached tiles identical to direct rendering");
    }
    VirtualFree(memory,0,MEM_RELEASE);
    puts("DEMO_PREVIEW_PASS production renderer; crop continuity including loop seam, HUD updates and memory guards");
    return 0;
}
