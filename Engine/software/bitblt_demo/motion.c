#include "bitblt_demo.h"
#include "sine_table.h"

int demo_sine(unsigned phase) {
    phase&=DEMO_MOTION_PHASES-1u;
    unsigned quadrant=phase>>8,offset=phase&255u;
    int value=sine_quarter[(quadrant&1u)?256u-offset:offset];
    return quadrant&2u?-value:value;
}
unsigned demo_motion_phase(const demo_config_t *c,unsigned phase,uint32_t sequence) {
    if(c->test==DEMO_TEST_OVERVIEW) return phase&(DEMO_PHASES-1u);
    if(c->paused) return 0;
    if(c->test==DEMO_TEST_STRESS) {
        return sequence<<c->speed;
    }
    unsigned period=2880u>>c->speed;
    if(c->test==DEMO_TEST_LANDSCAPE) return (sequence%period)*DEMO_LANDSCAPE_PHASES/period;
    return (sequence%period)*DEMO_MOTION_PHASES/period;
}
uint16_t demo_mix(uint16_t s,uint16_t d,unsigned a) {
    unsigned r=(((s>>11)*a+(d>>11)*(255u-a)+127u)/255u)<<11;
    unsigned g=(((s>>5)&63u)*a+((d>>5)&63u)*(255u-a)+127u)/255u;
    unsigned b=((s&31u)*a+(d&31u)*(255u-a)+127u)/255u;
    return (uint16_t)(r|(g<<5)|b);
}
void demo_sources(engine_surface_t *s,const engine_asset_t *a,uint32_t p0,uint32_t p1,uint32_t night,uint32_t hud) {
    s[0]=(engine_surface_t){0,0,0,0};
    s[1]=(engine_surface_t){p0,DEMO_PICTURE_WIDTH,DEMO_PICTURE_HEIGHT,DEMO_PICTURE_WIDTH*2u};
    s[2]=(engine_surface_t){p1,DEMO_PICTURE_WIDTH,DEMO_PICTURE_HEIGHT,DEMO_PICTURE_WIDTH*2u};
    s[3]=(engine_surface_t){a[DEMO_LABEL_ASSET].address,128,128,256};
    s[4]=(engine_surface_t){hud,DEMO_WIDTH,DEMO_HUD_HEIGHT,DEMO_WIDTH*2u};
    s[5]=(engine_surface_t){a[DEMO_ICON_ASSET].address,16,16,32};
    s[6]=(engine_surface_t){night,DEMO_PICTURE_WIDTH,DEMO_PICTURE_HEIGHT,DEMO_PICTURE_WIDTH*2u};
    for(unsigned i=0;i<4;i++) {
        const engine_asset_t *v=&a[DEMO_TREE_ASSET+i];
        s[7u+i]=(engine_surface_t){v->address,v->width,v->height,v->stride};
    }
    s[DEMO_SOURCE_LANDSCAPE_DAY]=demo_landscape_surface();
    s[DEMO_SOURCE_DISC]=demo_landscape_disc_surface();
}
