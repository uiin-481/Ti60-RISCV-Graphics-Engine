#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include "bitblt_demo.h"
#include "software_render.h"

/* Exact board address layout inside one private host mapping. The output is
 * a CPU reference for hardware comparison, never a measured board frame. */
int main(int argc,char **argv) {
    assert(argc==7);
    unsigned values[5];
    for(unsigned i=0;i<5;i++) {
        char *end;unsigned long long value=strtoull(argv[i+1],&end,0);
        assert(*end==0 && value<=UINT32_MAX);values[i]=(unsigned)value;
    }
    demo_config_t c;
    assert(!demo_config_decode(&c,values[0],values[1],values[2],values[3]));
    unsigned phase=values[4];
    void *memory=VirtualAlloc((void *)0x200000,0x5400000u-0x200000u,MEM_COMMIT|MEM_RESERVE,PAGE_READWRITE);
    assert(memory==(void *)0x200000);
    engine_asset_t *assets=(engine_asset_t *)0x800000;
    demo_assets(assets,(void *)0x900000,0x900000,0xe00000);
    demo_scene_assets(assets,(void *)DEMO_EXTRA_ADDRESS,DEMO_EXTRA_ADDRESS);
    demo_picture((void *)0xb00000,0);demo_picture((void *)0xc00000,1);demo_picture((void *)DEMO_NIGHT_ADDRESS,2);
    demo_landscape_prepare((void *)DEMO_LANDSCAPE_BASE_DAY,(void *)DEMO_LANDSCAPE_BASE_NIGHT,(void *)DEMO_LANDSCAPE_DISC);
    demo_metrics_t metrics={0};demo_hud((void *)0xe00000,&c,&metrics,0);
    engine_surface_t target={0x200000,DEMO_WIDTH,DEMO_HEIGHT,DEMO_WIDTH*2u};
    if(c.mode) {
        unsigned address=0x1000000;
        if(c.test==DEMO_TEST_STRESS) {
            address=DEMO_STRESS_ADDRESS;
            demo_stress_prepare(&c,(void *)(uintptr_t)address);
            demo_stress_update(&c,phase,(void *)(uintptr_t)address,0);
        } else demo_instances(&c,phase,(void *)(uintptr_t)address);
        engine_scene_t scene={target,0x800000,DEMO_ASSETS,address,demo_instance_count(&c),0,0,0,DEMO_BACKGROUND,0,0};
        assert(!software_render(&scene));
    } else {
        if(c.test==DEMO_TEST_LANDSCAPE) demo_landscape_update(&c,phase);
        engine_surface_t sources[DEMO_SOURCE_COUNT];
        demo_sources(sources,assets,0xb00000,0xc00000,DEMO_LANDSCAPE_BASE_NIGHT,0xe00000);
        demo_rect_t commands[8];
        for(unsigned first=0;;) {
            unsigned count=demo_test_commands(&c,phase,first,commands,8);if(!count) break;
            for(unsigned i=0;i<count;i++) {
                const demo_rect_t *r=commands+i;
                assert(r->source<DEMO_SOURCE_COUNT);
                if(r->source) {
                    assert(r->source_x+r->width<=sources[r->source].width);
                    assert(r->source_y+r->height<=sources[r->source].height);
                }
                engine_surface_t source=demo_source_view(r,sources);
                assert(!software_rectangle(r->op,&target,r->x,r->y,r->source?&source:0,
                    r->width,r->height,(uint16_t)r->color,DEMO_KEY,(uint8_t)r->alpha,r->key));
            }
            first+=count;
        }
    }
    FILE *out=fopen(argv[6],"wb");assert(out);
    assert(fwrite((void *)(uintptr_t)target.address,2,DEMO_WIDTH*DEMO_HEIGHT,out)==DEMO_WIDTH*DEMO_HEIGHT);
    assert(!fclose(out));VirtualFree(memory,0,MEM_RELEASE);
    printf("DEMO_REFERENCE_PASS test=%u count=%u phase=%u\n",c.test,c.count,phase);
}
