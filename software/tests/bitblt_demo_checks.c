#include "bitblt_demo.h"
#include <assert.h>
#include <stdio.h>
static engine_asset_t assets[DEMO_ASSETS];
static uint16_t textures[50000];
static engine_instance_t instances[DEMO_MAX_COUNT+1];
static engine_tile_t tiles[DEMO_TILE_COUNT];
static uint32_t refs[DEMO_REF_CAPACITY+1],scratch[DEMO_TILE_COUNT+2*(DEMO_MAX_COUNT+1)+1];
int main(int argc,char **argv) {
    assert(argc==2);FILE *file=fopen(argv[1],"rb");assert(file);
    demo_serial_t parser={0};demo_config_t config=demo_default();unsigned packets=0;
    int b;while((b=fgetc(file))!=EOF) packets+=demo_serial_feed(&parser,(uint8_t)b,&config);fclose(file);
    assert(packets==5 && parser.rejected>=1 && config.count==4096 && demo_config_flags(&config)==111);
    demo_assets(assets,textures,0x900000,0xe00000);
    for(unsigned size=0;size<4;size++) for(unsigned dense=0;dense<2;dense++) {
        config=demo_default();config.count=DEMO_MAX_COUNT;config.size=size;config.concentrated=dense;
        for(unsigned phase=0;phase<DEMO_PHASES;phase++) {
            demo_instances(&config,phase,instances);
            for(unsigned i=0;i<config.count;i++) {
                assert(instances[i].x>=0 && instances[i].y>=(int)DEMO_HUD_HEIGHT);
                assert((unsigned)instances[i].x+(8u<<size)<=DEMO_WIDTH);
                assert((unsigned)instances[i].y+(8u<<size)<=DEMO_HEIGHT);
            }
            if(phase!=0 && phase!=63 && phase!=127) continue;
            unsigned n=DEMO_TILE_COUNT+2*(DEMO_MAX_COUNT+1);scratch[n]=0xfeedabcd;refs[DEMO_REF_CAPACITY]=0xfeedabcd;
            uint32_t count;
            assert(!engine_build_tiles(assets,DEMO_ASSETS,instances,config.count+1,DEMO_WIDTH,DEMO_HEIGHT,
                tiles,DEMO_TILE_COUNT,refs,DEMO_REF_CAPACITY,scratch,n,&count,0,0,0));
            assert(scratch[n]==0xfeedabcd && refs[DEMO_REF_CAPACITY]==0xfeedabcd && count<=DEMO_REF_CAPACITY);
            /* Independent rectangle/tile intersection oracle: exact coverage and draw order. */
            unsigned total=0;
            for(unsigned tile=0;tile<DEMO_TILE_COUNT;tile++) {
                unsigned columns=(DEMO_WIDTH+63u)/64u;
                int x=(tile%columns)*64,y=(tile/columns)*64;unsigned found=0;
                for(unsigned i=0;i<=config.count;i++) {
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
    config.count=0;demo_instances(&config,0,instances);uint32_t count;
    assert(!engine_build_tiles(assets,DEMO_ASSETS,instances,1,DEMO_WIDTH,DEMO_HEIGHT,tiles,DEMO_TILE_COUNT,
        refs,DEMO_REF_CAPACITY,scratch,sizeof(scratch)/4,&count,0,0,0));
    assert(count==((DEMO_WIDTH+63u)/64u)*((DEMO_HUD_HEIGHT+63u)/64u));
    puts("BITBLT_HOST_PASS: browser packets, all-phase bounds, maximum-load tile coverage, zero particles");
    return 0;
}
