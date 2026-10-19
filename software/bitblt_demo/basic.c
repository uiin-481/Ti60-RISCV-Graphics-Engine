#include "bitblt_demo.h"
/* One command list defines both boards' basic demo, including clipped and
 * moving rectangles. source selects the same immutable source on each board. */
unsigned demo_basic_commands(unsigned phase,demo_rect_t *v) {
    unsigned n=0;
    static const uint16_t colors[8]={0xf800,0xfd20,0xffe0,0x07e0,0x07ff,0x001f,0x781f,0xffff};
    v[n++]=(demo_rect_t){ENGINE_OP_FILL,0,0,0,DEMO_WIDTH,DEMO_HEIGHT,DEMO_BACKGROUND,255,0};
    for(unsigned i=0;i<8;i++) v[n++]=(demo_rect_t){ENGINE_OP_FILL,0,(int)i*120,208,120,48,colors[i],255,0};
    v[n++]=(demo_rect_t){ENGINE_OP_COPY,DEMO_SOURCE_PICTURE0,96,280,768,576,0,255,0};
    if(phase) v[n++]=(demo_rect_t){ENGINE_OP_COPY,DEMO_SOURCE_PICTURE1,96,280,phase*6,576,0,255,0};
    v[n++]=(demo_rect_t){ENGINE_OP_COPY,DEMO_SOURCE_PICTURE0,(int)phase*12-256,956,256,320,0,255,0};
    v[n++]=(demo_rect_t){ENGINE_OP_COPY,DEMO_SOURCE_PICTURE1,900,(int)phase*12-320,256,320,0,255,0};
    v[n++]=(demo_rect_t){ENGINE_OP_KEY,DEMO_SOURCE_SPRITE,32,888,128,128,0,255,0};
    v[n++]=(demo_rect_t){ENGINE_OP_ALPHA,DEMO_SOURCE_SPRITE,208,888,128,128,0,128,1};
    v[n++]=(demo_rect_t){ENGINE_OP_FILL,0,448,888,448,128,0x001f,255,0};
    v[n++]=(demo_rect_t){ENGINE_OP_ALPHA,DEMO_SOURCE_PICTURE0,480,888,384,128,0,128,0};
    v[n++]=(demo_rect_t){ENGINE_OP_COPY,DEMO_SOURCE_HUD,0,0,DEMO_WIDTH,DEMO_HUD_HEIGHT,0,255,0};
    return n;
}
