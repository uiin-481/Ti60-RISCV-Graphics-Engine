#include "bitblt_demo.h"
typedef uint32_t alias_word __attribute__((__may_alias__));
#define RGB(v) ((((v)>>8)&0xf800u)|(((v)>>5)&0x07e0u)|(((v)>>3)&31u))
static uint16_t *base_day,*base_night,*disc;
static uint16_t skyline[DEMO_PICTURE_WIDTH];
static unsigned half_width[129];
static int previous_x,previous_y;
static unsigned previous_color;

int demo_landscape_sine(unsigned phase) {
    unsigned index=phase>>3,fraction=phase&7u;
    return (demo_sine(index)*(int)(8u-fraction)+demo_sine(index+1u)*(int)fraction)/8;
}
static unsigned night_alpha(const demo_config_t *c,unsigned phase) {
    return ((unsigned)(32767-demo_landscape_sine(phase+3520u+c->picture*4096u))*c->alpha+32767u)/65534u;
}
void demo_landscape_prepare(void *bd,void *bn,void *d) {
    base_day=bd;base_night=bn;disc=d;
    demo_picture_base(base_day,0,0);demo_picture_base(base_night,2,0);
    // 两张山体轮廓相同，保存每列山体顶端，让移动的日月自然被山遮住。
    for(unsigned x=0;x<DEMO_PICTURE_WIDTH;x++) {
        unsigned y=0;
        while(y<DEMO_PICTURE_HEIGHT) {
            uint16_t color=base_day[y*DEMO_PICTURE_WIDTH+x];
            if(color==RGB(0x7c748c) || color==RGB(0xe7c4ba) || color==RGB(0x4d5b78)) break;
            y++;
        }
        skyline[x]=(uint16_t)y;
    }
    // 静态素材用细小的有序量化分布细化颜色，不增加逐帧全图计算。
    demo_picture_base(base_day,0,1);demo_picture_base(base_night,2,1);
    for(int y=-64;y<=64;y++) {
        unsigned x=0;while((x+1u)*(x+1u)+(unsigned)(y*y)<=4096u) x++;
        half_width[y+64]=x;
    }
    previous_x=previous_y=-1;previous_color=0;
}
int demo_landscape_update(const demo_config_t *c,unsigned phase) {
    int cx=506+demo_landscape_sine(phase)*112/32767;
    int cy=163-demo_landscape_sine(phase+2048u)*36/32767;
    unsigned alpha=night_alpha(c,phase);
    unsigned red=(255u*(255u-alpha)+217u*alpha+127u)/255u;
    unsigned green=(204u*(255u-alpha)+220u*alpha+127u)/255u;
    unsigned blue=(159u*(255u-alpha)+193u*alpha+127u)/255u;
    unsigned color=(red<<16)|(green<<8)|blue;
    if(cx==previous_x && cy==previous_y && color==previous_color) return 0;
    uint16_t colors[16];for(unsigned i=0;i<16;i++) colors[i]=demo_dither_rgb(color,i&3u,i>>2);
    // 只更新129×129的小纹理，按山体轮廓裁掉隐藏部分，无需擦写整张山湖。
    for(int y=-64;y<=64;y++) {
        int world_y=cy+y,half=(int)half_width[y+64];
        alias_word *row=(alias_word *)(disc+(y+64)*136);
        unsigned color_row=((unsigned)world_y&3u)*4u;
        for(int x=-64;x<=64;x+=2) {
            unsigned ink0=x>=-half && x<=half && world_y<(int)skyline[cx+x];
            unsigned ink1=x<64 && x+1>=-half && x+1<=half && world_y<(int)skyline[cx+x+1];
            uint32_t a=ink0?colors[color_row+((unsigned)(cx+x)&3u)]:DEMO_KEY;
            uint32_t b=ink1?colors[color_row+((unsigned)(cx+x+1)&3u)]:DEMO_KEY;
            row[(x+64)/2]=a|(b<<16);
        }

    }
    previous_x=cx;previous_y=cy;previous_color=color;return 1;
}
engine_surface_t demo_landscape_surface(void) {
    return (engine_surface_t){(uint32_t)(uintptr_t)base_day,768,640,1536};
}
engine_surface_t demo_landscape_disc_surface(void) {
    return (engine_surface_t){(uint32_t)(uintptr_t)disc,129,129,272};
}
