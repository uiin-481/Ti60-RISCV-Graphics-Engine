#include "bitblt_demo.h"
/* Both producers stream the same ordered commands, eight at a time.
 * Coordinates and picture crops need no extra frame or trajectory storage. */
static unsigned ease(unsigned value) {
    value&=127u;
    if(value>64u) value=128u-value;
    return value*value*(192u-2u*value)/4096u;
}
static unsigned least(unsigned a,unsigned b) {return a<b?a:b;}
static unsigned pan(unsigned phase,unsigned seed,unsigned extent,unsigned travel) {
    unsigned span=least(extent,travel);
    return seed%(extent-span+1u)+ease(phase)*span/64u;
}
static demo_rect_t frame(int x,int y,unsigned w,unsigned h,unsigned part,unsigned color) {
    unsigned ow=w+8u,oh=h+28u;
    demo_rect_t r={ENGINE_OP_FILL,0,x,y,ow,oh,color,255,0,0,0};
    /* Paint the visible strips only; images cover the frame interior. */
    if(part==0) {r.x+=(int)ow;r.y+=6;r.width=5;r.color=0x0842;}
    else if(part==1) {r.x+=5;r.y+=(int)oh;r.width=ow-5u;r.height=6;r.color=0x0842;}
    else if(part==2) r.height=24;
    else if(part==3) {r.y+=24;r.width=4;r.height=h;}
    else if(part==4) {r.x+=(int)ow-4;r.y+=24;r.width=4;r.height=h;}
    else {r.y+=(int)oh-4;r.height=4;}
    return r;
}
static demo_rect_t composite(const demo_config_t *c,unsigned phase,unsigned index,unsigned columns,unsigned rows) {
    static const uint16_t accents[8]={0x7bf1,0x54b2,0xb390,0x3370,0xe471,0x29e8,0x9db7,0x536e};
    unsigned per=9u+c->size,j=index/per,part=index%per,w=c->width,h=c->height;
    unsigned ow=w+8u,oh=h+28u,col=j%columns,row=j/columns;
    int x=columns>1u?(int)(col*(DEMO_WIDTH-ow+ow/3u)/(columns-1u))-(int)(ow/6u):(int)(DEMO_WIDTH-ow)/2;
    int y=DEMO_HUD_HEIGHT+(rows>1u?(int)(row*(DEMO_HEIGHT-DEMO_HUD_HEIGHT-oh+oh/4u)/(rows-1u))-(int)(oh/8u):
        (int)(DEMO_HEIGHT-DEMO_HUD_HEIGHT-oh)/2);
    x+=((int)ease(phase+j*11u)-32)*20/32;
    y+=((int)ease(phase+j*17u+32u)-32)*16/32;
    unsigned picture=DEMO_SOURCE_PICTURE0+(j&1u);
    if(part<6u) return frame(x,y,w,h,part,accents[j&7u]);
    demo_rect_t r;
    if(part==6) {
        r=(demo_rect_t){ENGINE_OP_COPY,picture,x+4,y+24,w,h,0,255,0,
            pan(phase+j*11u,j*83u,DEMO_PICTURE_WIDTH-w,64u),
            pan(phase+j*17u+32u,j*47u,DEMO_PICTURE_HEIGHT-h,32u)};
    } else if(part==7) {
        r=(demo_rect_t){ENGINE_OP_KEY,DEMO_SOURCE_ICON,x+4,y+3,least(w,16),16,0,255,0,0,0};
    } else if(part==8) {
        r=(demo_rect_t){ENGINE_OP_FILL,0,x+(w>32u?26:4),y+9,least(w,24),3,0xe79c,255,0,0,0};
    } else {
        unsigned layer=part-9u,pw=w/2u?w/2u:1u,ph=h/3u?h/3u:1u;
        unsigned dx=w/4u+layer*least(w/12u,8u),dy=h/3u+layer*least(h/12u,8u);
        r=(demo_rect_t){ENGINE_OP_ALPHA,DEMO_SOURCE_PICTURE0+((j+1u)&1u),x+4+(int)dx,y+24+(int)dy,
            pw,ph,0,c->alpha,0,(j*61u+layer*37u)%(DEMO_PICTURE_WIDTH-pw+1u),
            (j*73u+layer*29u)%(DEMO_PICTURE_HEIGHT-ph+1u)};
    }
    return r;
}
unsigned demo_test_commands(const demo_config_t *c,unsigned phase,unsigned first,demo_rect_t *v,unsigned capacity) {
    if(c->test!=DEMO_TEST_OVERVIEW) return demo_scenic_commands(c,phase,first,v,capacity);
    unsigned total=c->count*(9u+c->size)+2u,n=0,columns=1;
    while(columns*columns<c->count) columns++;
    unsigned rows=c->count?(c->count+columns-1u)/columns:1u;
    while(first<total && n<capacity) {
        unsigned i=first++;
        if(!i) v[n++]=(demo_rect_t){ENGINE_OP_FILL,0,0,DEMO_HUD_HEIGHT,DEMO_WIDTH,DEMO_HEIGHT-DEMO_HUD_HEIGHT,DEMO_BACKGROUND,255,0,0,0};
        else if(i==total-1u) v[n++]=(demo_rect_t){ENGINE_OP_COPY,DEMO_SOURCE_HUD,0,0,DEMO_WIDTH,DEMO_HUD_HEIGHT,0,255,0,0,0};
        else v[n++]=composite(c,phase,i-1u,columns,rows);
    }
    return n;
}