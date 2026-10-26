#include "bitblt_demo.h"
#define RGB(v) ((((v)>>8)&0xf800u)|(((v)>>5)&0x07e0u)|(((v)>>3)&31u))
#define EMIT(...) do {if(!index){*out=(demo_rect_t){__VA_ARGS__};return 1;}index--;} while(0)

static unsigned night_alpha(const demo_config_t *c,unsigned phase) {
    return ((unsigned)(32767-demo_landscape_sine(phase+3520u+c->picture*4096u))*c->alpha+32767u)/65534u;
}
static unsigned least(unsigned a,unsigned b) {return a<b?a:b;}
static unsigned disc_rect(const demo_config_t *c,unsigned phase,demo_rect_t *out) {
    int crop_x=(768-(int)c->width)/2,crop_y=(640-(int)c->height)/2;
    int left=506+demo_landscape_sine(phase)*112/32767-64;
    int top=163-demo_landscape_sine(phase+2048u)*36/32767-64;
    int x0=left>crop_x?left:crop_x,y0=top>crop_y?top:crop_y;
    int x1=left+129<crop_x+c->width?left+129:crop_x+c->width;
    int y1=top+129<crop_y+c->height?top+129:crop_y+c->height;
    if(x1<=x0 || y1<=y0) return 0;
    *out=(demo_rect_t){ENGINE_OP_KEY,DEMO_SOURCE_DISC,(int)(DEMO_WIDTH-c->width)/2+x0-crop_x,
        264+y0-crop_y,(unsigned)(x1-x0),(unsigned)(y1-y0),
        0,255,0,(unsigned)(x0-left),(unsigned)(y0-top)};
    return 1;
}
static int landscape(const demo_config_t *c,unsigned phase,unsigned index,demo_rect_t *out) {
    unsigned night=night_alpha(c,phase),w=c->width,h=c->height;
    int x=(int)(DEMO_WIDTH-w)/2,y=264;
    if(index<52u) {
        unsigned i=index;
        *out=(demo_rect_t){ENGINE_OP_FILL,0,24+(int)((i*137u+41u)%908u),216+(int)((i*i*53u+19u)%828u),
            i%7u?2u:4u,2,demo_mix(RGB(0xa4bebd),DEMO_BACKGROUND,31u+night*89u/255u),255,0,0,0};
        return 1;
    }
    index-=52u;
    // 图片内部随后被不透明复制覆盖，只绘制外露的阴影和四边。
    unsigned sw=least(w,8u),sh=least(h,10u);
    EMIT(ENGINE_OP_FILL,0,x+8+(int)(w-sw),y+10,sw,h,RGB(0x09151e),255,0,0,0);
    if(w>sw) {EMIT(ENGINE_OP_FILL,0,x+8,y+10+(int)(h-sh),w-sw,sh,RGB(0x09151e),255,0,0,0);}
    EMIT(ENGINE_OP_FILL,0,x-4,y-4,w+8u,4,RGB(0x2a4149),255,0,0,0);
    EMIT(ENGINE_OP_FILL,0,x-4,y,4,h,RGB(0x2a4149),255,0,0,0);
    EMIT(ENGINE_OP_FILL,0,x+(int)w,y,4,h,RGB(0x2a4149),255,0,0,0);
    EMIT(ENGINE_OP_FILL,0,x-4,y+(int)h,w+8u,4,RGB(0x2a4149),255,0,0,0);
    EMIT(ENGINE_OP_COPY,DEMO_SOURCE_LANDSCAPE_DAY,x,y,w,h,0,255,0,(768u-w)/2u,(640u-h)/2u);
    EMIT(ENGINE_OP_ALPHA,DEMO_SOURCE_NIGHT,x,y,w,h,0,night,0,(768u-w)/2u,(640u-h)/2u);
    demo_rect_t disc;
    if(disc_rect(c,phase,&disc)) {if(!index) {*out=disc;return 1;}index--;}
    // 松林前120行全透明，直接从第一行树冠开始绘制。
    if(c->key_enable && h>360u) {
        int tree_x=24+demo_landscape_sine(phase)*52/32767;
        EMIT(ENGINE_OP_ALPHA,DEMO_SOURCE_TREE,x,y+360,w,h-360u,0,158u+night*61u/255u,1,(unsigned)(x-tree_x),120);
    }
    EMIT(ENGINE_OP_FILL,0,x,y,w,2,RGB(0x637d80),255,0,0,0);
    EMIT(ENGINE_OP_KEY,DEMO_SOURCE_LABEL,x,956,72,28,0,255,0,0,0);
    EMIT(ENGINE_OP_KEY,DEMO_SOURCE_LABEL,x+(int)w-120,956,120,28,0,255,0,0,32);
    EMIT(ENGINE_OP_FILL,0,x,1010,w,6,RGB(0x2a4149),255,0,0,0);
    unsigned day_width=w*(255u-night)/255u;
    if(day_width) {EMIT(ENGINE_OP_FILL,0,x,1010,day_width,6,RGB(0xdf8d91),255,0,0,0);}
    EMIT(ENGINE_OP_FILL,0,x+(int)day_width-2,1002,4,22,RGB(0xd9e3d5),255,0,0,0);
    return 0;
}
static uint16_t shade(uint16_t color,unsigned factor) {
    return (uint16_t)((((color>>11)*factor/65535u)<<11)|
        ((((color>>5)&63u)*factor/65535u)<<5)|((color&31u)*factor/65535u));
}
/* 同一色块的三条命令共用位置与颜色，网格列数和间距只随配置变化。
 * 按配置和色块缓存中间结果，输出与逐条重算完全一致。 */
static struct {
    unsigned valid,count,width,height,columns,rows,dx,dy;
    unsigned tile,phase,color,pulse,h;
    int x,y;
    uint16_t fill;
} wave_cache;
static int wave(const demo_config_t *c,unsigned phase,unsigned index,demo_rect_t *out) {
    if(index<c->count*3u) {
        unsigned j=index/3u,part=index%3u;
        if(!wave_cache.valid || wave_cache.count!=c->count || wave_cache.width!=c->width ||
           wave_cache.height!=c->height) {
            unsigned columns=1;
            while(columns*columns*7u<c->count*8u) columns++;
            unsigned rows=c->count?(c->count+columns-1u)/columns:1u;
            wave_cache.columns=columns;wave_cache.rows=rows;
            wave_cache.dx=columns>1u?least(c->width+10u,(DEMO_WIDTH-168u-c->width)/(columns-1u)):0;
            wave_cache.dy=rows>1u?least(c->height+8u,(DEMO_HEIGHT-DEMO_HUD_HEIGHT-216u-c->height)/(rows-1u)):0;
            wave_cache.count=c->count;wave_cache.width=c->width;wave_cache.height=c->height;
            wave_cache.valid=1;wave_cache.tile=~0u;
        }
        if(wave_cache.tile!=j || wave_cache.phase!=phase || wave_cache.color!=c->color) {
            unsigned columns=wave_cache.columns,rows=wave_cache.rows,dx=wave_cache.dx,dy=wave_cache.dy;
            unsigned col=j%columns,row=j/columns;
            int x=(int)(DEMO_WIDTH-(columns-1u)*dx-c->width)/2+(int)(col*dx)+demo_sine(row*49u-phase)*8/32767;
            int y=(int)(DEMO_HEIGHT+DEMO_HUD_HEIGHT-(rows-1u)*dy-c->height)/2+(int)(row*dy)+demo_sine(col*47u+row*28u-phase)*28/32767;
            unsigned pulse=(unsigned)(demo_sine(col*55u+row*70u-phase)+32767);
            unsigned h=(c->height*(3u*65534u+2u*pulse)+5u*65534u/2u)/(5u*65534u);
            int u=(columns>1u?(int)(col*65535u/(columns-1u)):32767)+demo_sine(row*49u-phase)*24/100;
            if(u<0) u=0;
            if(u>65535) u=65535;
            uint16_t color=u<34078?demo_mix(RGB(0xae789a),c->color,(unsigned)u*255u/34078u):
                demo_mix(RGB(0x5b9d9e),RGB(0xae789a),(unsigned)(u-34078)*255u/(65535u-34078u));
            wave_cache.fill=shade(color,42598u+pulse*22937u/65534u);
            wave_cache.x=x;wave_cache.y=y;wave_cache.pulse=pulse;wave_cache.h=h;
            wave_cache.tile=j;wave_cache.phase=phase;wave_cache.color=c->color;
        }
        int x=wave_cache.x,y=wave_cache.y;
        unsigned pulse=wave_cache.pulse,h=wave_cache.h;
        uint16_t color=wave_cache.fill;
        *out=(demo_rect_t){ENGINE_OP_FILL,0,x+(part==0?4:0),y+(part==0?6:0),c->width,part==2?2u:h,
            part==0?demo_mix(RGB(0x09151e),DEMO_BACKGROUND,191):part==2?demo_mix(RGB(0xd9e3d5),color,31u+pulse*41u/65534u):color,
            255,0,0,0};
        return 1;
    }
    index-=c->count*3u;
    int band=296+(int)((phase*700u/DEMO_MOTION_PHASES+172u)%700u);
    unsigned line=least(255u,c->alpha*7u/4u);
    EMIT(ENGINE_OP_ALPHA,DEMO_SOURCE_BAND,76,band,810,34,0,c->alpha,0,0,0);
    EMIT(ENGINE_OP_ALPHA,DEMO_SOURCE_BAND+1u,76,band,810,2,0,line,0,0,0);
    EMIT(ENGINE_OP_ALPHA,DEMO_SOURCE_BAND+2u,112,band+46,734,14,0,c->alpha*5u/6u,0,0,0);
    return 0;
}
unsigned demo_scenic_commands(const demo_config_t *c,unsigned phase,unsigned first,demo_rect_t *v,unsigned capacity) {
    unsigned night=night_alpha(c,phase);
    demo_rect_t disc;
    unsigned count=c->test==DEMO_TEST_LANDSCAPE?64u+(c->width>8u)+(c->key_enable && c->height>360u)+(c->width*(255u-night)/255u!=0)+disc_rect(c,phase,&disc):c->count*3u+3u;
    unsigned n=0,backgrounds=c->test==DEMO_TEST_LANDSCAPE?4u:1u;
    while(first<count+backgrounds+1u && n<capacity) {
        unsigned i=first++;
        if(i<backgrounds) {
            demo_rect_t r={ENGINE_OP_FILL,0,0,DEMO_HUD_HEIGHT,DEMO_WIDTH,DEMO_HEIGHT-DEMO_HUD_HEIGHT,DEMO_BACKGROUND,255,0,0,0};
            if(backgrounds==4u) {
                int x=(int)(DEMO_WIDTH-c->width)/2,y=264;
                // 不透明图片每帧覆盖内部，背景只清理外围四个互不重叠的区域。
                if(i==0) r.height=(unsigned)y-DEMO_HUD_HEIGHT;
                else if(i==1) {r.y=y;r.width=(unsigned)x;r.height=c->height;}
                else if(i==2) {r.x=x+c->width;r.y=y;r.width=DEMO_WIDTH-(unsigned)r.x;r.height=c->height;}
                else {r.y=y+c->height;r.height=DEMO_HEIGHT-(unsigned)r.y;}
            }
            v[n++]=r;
        } else if(i==count+backgrounds) v[n++]=(demo_rect_t){ENGINE_OP_COPY,DEMO_SOURCE_HUD,0,0,DEMO_WIDTH,DEMO_HUD_HEIGHT,0,255,0,0,0};
        else {
            int ok=c->test==DEMO_TEST_LANDSCAPE?landscape(c,phase,i-backgrounds,v+n):wave(c,phase,i-backgrounds,v+n);
            if(!ok) return 0;
            n++;
        }
    }
    return n;
}
