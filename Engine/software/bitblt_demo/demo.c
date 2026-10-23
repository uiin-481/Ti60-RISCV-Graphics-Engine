#include "bitblt_demo.h"

demo_config_t demo_default(void) {
    return (demo_config_t){.count=DEMO_DEFAULT_COUNT,.size=1,.mode=0,.speed=1,
        .width=128,.height=80,.color=0x07ff,.alpha=112,.key_enable=1};
}
int demo_config_decode(demo_config_t *c,uint32_t count,uint32_t flags,uint32_t details,uint32_t style) {
    unsigned width=details&1023u,height=(details>>10)&1023u;
    unsigned test=(details>>20)&3u;
    if(!test && (flags&1u)) test=DEMO_TEST_STRESS;
    if(count>(test==DEMO_TEST_STRESS?DEMO_STRESS_MAX_COUNT:DEMO_MAX_COUNT) || flags&~127u || ((flags>>4)&3u)>2u ||
       details>0xffffffu || style>0xffffffu || !width || width>DEMO_PICTURE_WIDTH ||
       !height || height>DEMO_PICTURE_HEIGHT ||
       (flags&1u)!=(test>=DEMO_TEST_GALAXY)) return -1;
    *c=(demo_config_t){.count=(uint16_t)count,.size=(flags>>1)&3u,.concentrated=(flags>>3)&1u,
        .mode=flags&1u,.speed=(flags>>4)&3u,.paused=(flags>>6)&1u,
        .width=(uint16_t)width,.height=(uint16_t)height,.color=(uint16_t)style,
        .alpha=(uint8_t)(style>>16),.test=test,.picture=(details>>22)&1u,.key_enable=(details>>23)&1u};
    return 0;
}
uint32_t demo_config_flags(const demo_config_t *c) {
    return c->mode|(c->size<<1)|(c->concentrated<<3)|(c->speed<<4)|(c->paused<<6);
}
uint32_t demo_config_details(const demo_config_t *c) {
    return c->width|((uint32_t)c->height<<10)|((uint32_t)(c->test&3u)<<20)|
        ((uint32_t)c->picture<<22)|((uint32_t)c->key_enable<<23);
}
uint32_t demo_config_style(const demo_config_t *c) {return c->color|((uint32_t)c->alpha<<16);}
int demo_serial_feed(demo_serial_t *s,uint8_t b,demo_config_t *out) {
    if(s->used<12) s->bytes[s->used++]=b;
    else { for(unsigned i=0;i<11;i++) s->bytes[i]=s->bytes[i+1];s->bytes[11]=b; }
    if(s->used<12 || s->bytes[0]!=0xaa || (s->bytes[1]!=0x72 && s->bytes[1]!=0x73)) return 0;
    unsigned crc=0;
    for(unsigned i=0;i<11;i++) {
        crc^=s->bytes[i];
        for(unsigned j=0;j<8;j++) crc=((crc<<1)^((crc&128u)?7u:0u))&255u;
    }
    if(crc!=s->bytes[11]) { s->rejected++;return 0; }
    if(s->bytes[1]==0x73) {
        for(unsigned i=2;i<11;i++) if(s->bytes[i]) {s->rejected++;return 0;}
        *out=demo_default();
    } else if(demo_config_decode(out,s->bytes[2]|((unsigned)s->bytes[3]<<8),s->bytes[4],
        s->bytes[5]|((uint32_t)s->bytes[6]<<8)|((uint32_t)s->bytes[7]<<16),
        s->bytes[8]|((uint32_t)s->bytes[9]<<8)|((uint32_t)s->bytes[10]<<16))) {
        s->rejected++;return 0;
    }
    s->used=0;s->accepted++;return 1;
}

static void label_pixels(uint16_t *pixels);
void demo_assets(engine_asset_t *a,void *pixels,uint32_t address,uint32_t hud) {
    static const uint16_t colors[4]={0x7bf1,0xfdb0,0x54b2,0xb390};
    unsigned offset=0;
    for(unsigned size=0;size<4;size++) for(unsigned color=0;color<4;color++) {
        unsigned n=8u<<size,index=size*4+color;
        a[index]=(engine_asset_t){address+offset,n*2,(uint16_t)n,(uint16_t)n,DEMO_KEY,
            ENGINE_ASSET_MODE_KEY_ALPHA,128,1,{0,0,0}};
        uint16_t *p=(uint16_t *)((uint8_t *)pixels+offset);
        for(unsigned y=0;y<n;y++) for(unsigned x=0;x<n;x++) {
            int dx=(int)(2*x+1)-(int)n,dy=(int)(2*y+1)-(int)n;
            unsigned d=(unsigned)(dx*dx+dy*dy),ax=(unsigned)(dx<0?-dx:dx),ay=(unsigned)(dy<0?-dy:dy);
            unsigned ink=color==0?ax+ay<n:color==1?d<n*n && d>n*n/3u:
                color==2?d<n*n && (ax<=n/5u || ay<=n/5u):ax+ay<n+n/3u && ax<n*3u/4u && ay<n*3u/4u;
            p[y*n+x]=!ink?DEMO_KEY:d<n*n/8u?0xe79c:colors[color];
        }
        offset+=n*n*2;
    }
    a[DEMO_LABEL_ASSET]=(engine_asset_t){address+offset,256,128,128,DEMO_KEY,
        ENGINE_ASSET_MODE_KEY,255,1,{0,0,0}};
    uint16_t *large=(uint16_t *)((uint8_t *)pixels+offset);
    label_pixels(large);
    a[DEMO_HUD_ASSET]=(engine_asset_t){hud,DEMO_WIDTH*2,DEMO_WIDTH,DEMO_HUD_HEIGHT,0,
        ENGINE_ASSET_MODE_COPY,255,1,{0,0,0}};
}
/* Offscreen HUD only. The FPGA copies this cached panel as one rectangle;
 * CPU never rasterizes the animated framebuffer. Original 5x7 bitmap font. */
static const uint8_t font[36][7]={
    {14,17,19,21,25,17,14},{4,12,4,4,4,4,14},{14,17,1,2,4,8,31},{30,1,1,14,1,1,30},
    {2,6,10,18,31,2,2},{31,16,16,30,1,1,30},{14,16,16,30,17,17,14},{31,1,2,4,8,8,8},
    {14,17,17,14,17,17,14},{14,17,17,15,1,1,14},
    {14,17,17,31,17,17,17},{30,17,17,30,17,17,30},{14,17,16,16,16,17,14},
    {30,17,17,17,17,17,30},{31,16,16,30,16,16,31},{31,16,16,30,16,16,16},
    {14,17,16,23,17,17,14},{17,17,17,31,17,17,17},{14,4,4,4,4,4,14},
    {7,2,2,2,18,18,12},{17,18,20,24,20,18,17},{16,16,16,16,16,16,31},
    {17,27,21,21,17,17,17},{17,25,21,19,17,17,17},{14,17,17,17,17,17,14},
    {30,17,17,30,16,16,16},{14,17,17,17,21,18,13},{30,17,17,30,20,18,17},
    {15,16,16,14,1,1,30},{31,4,4,4,4,4,4},{17,17,17,17,17,17,14},
    {17,17,17,17,17,10,4},{17,17,17,21,21,21,10},{17,17,10,4,10,17,17},
    {17,17,10,4,4,4,4},{31,1,2,4,8,16,31}};
static void label_pixels(uint16_t *p) {
    for(unsigned i=0;i<128u*128u;i++) p[i]=DEMO_KEY;
    const char *const labels[]={"DAY","NIGHT"};
    for(unsigned line=0;line<2;line++) for(unsigned letter=0;labels[line][letter];letter++)
        for(unsigned y=0;y<7;y++) for(unsigned x=0;x<5;x++)
            if((font[labels[line][letter]-'A'+10][y]>>(4u-x))&1u)
                for(unsigned yy=0;yy<4;yy++) for(unsigned xx=0;xx<4;xx++)
                    p[(line*32u+y*4u+yy)*128u+letter*24u+x*4u+xx]=line?0xa5f7u:0xfdd2u;
}
static void text(uint16_t *p,unsigned x,unsigned y,const char *s,uint16_t color) {
    for(;*s;s++,x+=24) for(unsigned row=0;row<7;row++) for(unsigned col=0;col<5;col++) {
        unsigned ink=0;
        if(*s>='0'&&*s<='9') ink=(font[*s-'0'][row]>>(4-col))&1u;
        else if(*s>='A'&&*s<='Z') ink=(font[*s-'A'+10][row]>>(4-col))&1u;
        else if(*s=='.') ink=row==6&&col==2;
        else if(*s=='/') ink=col==4-row*5/7;
        else if(*s=='-') ink=row==3;
        if(ink) for(unsigned yy=0;yy<4;yy++) for(unsigned xx=0;xx<4;xx++)
            if(x+col*4+xx<DEMO_WIDTH && y+row*4+yy<DEMO_HUD_HEIGHT)
                p[(y+row*4+yy)*DEMO_WIDTH+x+col*4+xx]=color;
    }
}
static void number(uint16_t *p,unsigned x,unsigned y,uint32_t value,unsigned digits,unsigned decimals) {
    char b[16];unsigned len=digits+(decimals?1:0);b[len]=0;
    for(unsigned i=len;i;i--) {
        if(decimals&&i==len-decimals) b[i-1]='.';
        else {b[i-1]=(char)('0'+value%10);value/=10;}
    }
    text(p,x,y,b,0xffff);
}
void demo_hud_metrics(uint16_t *p,const demo_config_t *c,const demo_metrics_t *m) {
    /* Only these fields change during animation. Keep the immutable panel
     * cached so a statistics refresh does not postpone the next presentation. */
    static const unsigned fields[3][2]={{128,96},{424,144},{824,96}};
    for(unsigned field=0;field<3;field++) for(unsigned y=72;y<100;y++)
        for(unsigned x=fields[field][0];x<fields[field][0]+fields[field][1];x++)
            p[y*DEMO_WIDTH+x]=DEMO_BACKGROUND;
    number(p,128,72,c->paused?0:m->fps10,3,1);
    number(p,424,72,m->render_us/100u,5,1);
    number(p,824,72,m->errors,4,0);
}
void demo_hud(uint16_t *p,const demo_config_t *c,const demo_metrics_t *m,unsigned cpu) {
    const uint16_t accent=0xfdb0,muted=0x9db7;
    for(unsigned i=0;i<DEMO_WIDTH*DEMO_HUD_HEIGHT;i++) p[i]=DEMO_BACKGROUND;
    static const char *const names[]={"COMPOSITOR","DAY / NIGHT","COLOR WAVE","STAR GALAXY","PARTICLES"};
    for(unsigned y=0;y<3;y++) for(unsigned x=32;x<DEMO_WIDTH-32;x++) p[y*DEMO_WIDTH+x]=accent;
    for(unsigned y=176;y<178;y++) for(unsigned x=32;x<DEMO_WIDTH-32;x++) p[y*DEMO_WIDTH+x]=0x29e8;
    text(p,32,16,cpu?"TI60 CPU":"TI60 FPGA",accent);
    text(p,304,16,names[c->test],0xe79c);
    text(p,752,16,c->paused?"PAUSED":"RUNNING",muted);
    text(p,32,72,"FPS",accent);
    text(p,304,72,"DRAW",muted);text(p,592,72,"MS",muted);
    text(p,744,72,"ERR",muted);
    demo_hud_metrics(p,c,m);
    if(c->test==DEMO_TEST_LANDSCAPE) {
        text(p,32,128,"DAY NIGHT",muted);text(p,304,128,"AUTO MIX",muted);
        text(p,640,128,c->key_enable?"FOREST ON":"FOREST OFF",muted);
        return;
    }
    text(p,32,128,c->mode?"SPRITES":c->test==DEMO_TEST_OVERVIEW?"WINDOWS":"TILES",muted);
    number(p,224,128,c->count,c->test==DEMO_TEST_STRESS?5:4,0);
    if(c->mode) {
        text(p,392,128,"KEY ALPHA",muted);
        text(p,704,128,c->test==DEMO_TEST_STRESS?"STRESS":c->concentrated?"CLUSTER":"SPREAD",muted);
    } else if(c->test==DEMO_TEST_OVERVIEW) {
        text(p,368,128,"LAYERS",muted);number(p,536,128,c->size,1,0);
        text(p,648,128,"ALPHA",muted);number(p,792,128,c->alpha,3,0);
    } else {
        text(p,392,128,"FILL ALPHA",muted);
    }
}

/* Rasterize the two immutable landscapes once during startup. The existing
 * 768x640 RGB565 slots are reused; no artwork is generated per frame. */
#define PICTURE_RGB(v) (v)
uint16_t demo_dither_rgb(uint32_t color,unsigned x,unsigned y) {
    static const unsigned threshold[16]={0,8,2,10,12,4,14,6,3,11,1,9,15,7,13,5};
    unsigned limit=threshold[(y&3u)*4u+(x&3u)]*255u+127u;
    unsigned r=(color>>16)*31u,g=((color>>8)&255u)*63u,b=(color&255u)*31u;
    return (uint16_t)(((r/255u+(r%255u*16u>limit))<<11)|
        ((g/255u+(g%255u*16u>limit))<<5)|(b/255u+(b%255u*16u>limit)));
}
static uint16_t picture_rgb(uint32_t color,int x,int y,unsigned dither) {
    if(!dither) return (uint16_t)(((color>>8)&0xf800u)|((color>>5)&0x07e0u)|((color>>3)&31u));
    return demo_dither_rgb(color,(unsigned)x,(unsigned)y);
}

typedef struct {int16_t x,y;} picture_point_t;
static void picture_rect(uint16_t *p,int x,int y,int w,int h,uint32_t color,unsigned dither) {
    int right=x+w,bottom=y+h;
    if(x<0) x=0;
    if(y<0) y=0;
    if(right>(int)DEMO_PICTURE_WIDTH) right=DEMO_PICTURE_WIDTH;
    if(bottom>(int)DEMO_PICTURE_HEIGHT) bottom=DEMO_PICTURE_HEIGHT;
    for(int row=y;row<bottom;row++) for(int col=x;col<right;col++) p[row*DEMO_PICTURE_WIDTH+col]=picture_rgb(color,col,row,dither);
}
static void picture_polygon(uint16_t *p,const picture_point_t *points,unsigned count,uint32_t color,unsigned dither) {
    int top=DEMO_PICTURE_HEIGHT,bottom=0;
    for(unsigned i=0;i<count;i++) {if(points[i].y<top) top=points[i].y;if(points[i].y>bottom) bottom=points[i].y;}
    if(top<0) top=0;
    if(bottom>(int)DEMO_PICTURE_HEIGHT) bottom=DEMO_PICTURE_HEIGHT;
    for(int y=top;y<bottom;y++) {
        int crossings[16];unsigned n=0;
        for(unsigned i=0,j=count-1;i<count;j=i++) {
            picture_point_t a=points[j],b=points[i];
            if((a.y<=y && b.y>y)||(b.y<=y && a.y>y)) crossings[n++]=a.x+(y-a.y)*(b.x-a.x)/(b.y-a.y);
        }
        for(unsigned i=1;i<n;i++) {int value=crossings[i];unsigned j=i;while(j && crossings[j-1]>value) {crossings[j]=crossings[j-1];j--;}crossings[j]=value;}
        for(unsigned i=0;i+1<n;i+=2) picture_rect(p,crossings[i],y,crossings[i+1]-crossings[i],1,color,dither);
    }
}
static void picture(uint16_t *p,unsigned variant,unsigned disc,unsigned dither) {
    static const uint32_t sky[2][5]={
        {PICTURE_RGB(0x544e71),PICTURE_RGB(0x785a79),PICTURE_RGB(0xad7284),PICTURE_RGB(0xd8948f),PICTURE_RGB(0xedb5a2)},
        {PICTURE_RGB(0x213c4c),PICTURE_RGB(0x294b5a),PICTURE_RGB(0x326775),PICTURE_RGB(0x4b898a),PICTURE_RGB(0x79a5a1)}};
    unsigned aligned=variant==2u;
    variant=variant?1u:0u;
    picture_rect(p,0,0,768,640,variant?PICTURE_RGB(0x203949):PICTURE_RGB(0x464a69),dither);
    for(unsigned i=0;i<5;i++) picture_rect(p,0,(int)i*66,768,68,sky[variant][i],dither);
    for(unsigned i=0;i<52;i++) picture_rect(p,(i*137u+41u)%760u,(i*i*53u+19u)%185u,i%5u?2:4,2,
        variant?PICTURE_RGB(0xd6e0c9):PICTURE_RGB(0xd4b4b6),dither);
    int radius=aligned?64:variant?56:64,cx=aligned?506:variant?558:506,cy=aligned?163:variant?130:163;
    if(disc) for(int y=-radius;y<=radius;y++) for(int x=-radius;x<=radius;x++)
        if(x*x+y*y<=radius*radius) p[(cy+y)*DEMO_PICTURE_WIDTH+cx+x]=picture_rgb(variant?PICTURE_RGB(0xd9dcc1):PICTURE_RGB(0xffcc9f),cx+x,cy+y,dither);
    if(!variant) for(int y=180;y<230;y+=10) picture_rect(p,430,y,155,3,sky[0][3],dither);
    static const picture_point_t far[]={{0,348},{0,277},{85,230},{142,296},{261,161},{348,269},{433,193},{548,305},{646,216},{768,312},{768,400}};
    static const picture_point_t snow[]={{190,241},{261,161},{307,221},{272,208},{250,226},{239,211}};
    static const picture_point_t near[]={{0,403},{0,330},{133,292},{221,343},{334,247},{448,351},{577,289},{705,349},{768,328},{768,445}};
    static const picture_point_t left[]={{0,640},{0,479},{92,459},{182,504},{297,499},{386,557},{482,552},{581,615},{768,640}};
    static const picture_point_t right[]={{768,640},{768,449},{689,470},{655,508},{578,527},{511,599},{490,640}};
    picture_polygon(p,far,sizeof(far)/sizeof(*far),variant?PICTURE_RGB(0x3a6f7a):PICTURE_RGB(0x7c748c),dither);
    picture_polygon(p,snow,sizeof(snow)/sizeof(*snow),variant?PICTURE_RGB(0xadc4be):PICTURE_RGB(0xe7c4ba),dither);
    picture_polygon(p,near,sizeof(near)/sizeof(*near),variant?PICTURE_RGB(0x28535e):PICTURE_RGB(0x4d5b78),dither);
    picture_rect(p,0,407,768,233,variant?PICTURE_RGB(0x193f50):PICTURE_RGB(0x263b57),dither);
    for(unsigned i=0;i<34;i++) picture_rect(p,(i*97u)%720u,414+(int)i*6,22+(int)(i*31u)%110,2,
        variant?PICTURE_RGB(0x416c71):PICTURE_RGB(0x6e667b),dither);
    for(unsigned i=0;i<15;i++) {int w=75+(int)(i%4u)*16;picture_rect(p,506-w/2+(int)(i%3u)*8,416+(int)i*11,w,3,
        variant?PICTURE_RGB(0x9bac9a):PICTURE_RGB(0xb58385),dither);}
    picture_polygon(p,left,sizeof(left)/sizeof(*left),variant?PICTURE_RGB(0x132f3c):PICTURE_RGB(0x1a2a40),dither);
    picture_polygon(p,right,sizeof(right)/sizeof(*right),variant?PICTURE_RGB(0x102a35):PICTURE_RGB(0x172337),dither);
    for(unsigned i=0;i<29;i++) {
        int x=i<18?(int)(i*41u)%330:610+(int)((i-18u)*43u)%160;
        int y=i<18?450+(int)(i*29u)%120:461+(int)((i-18u)%4u)*19;
        picture_rect(p,x-2,y,4,i<18?38+(int)(i%4u)*14:72,variant?PICTURE_RGB(0x122b31):PICTURE_RGB(0x101f32),dither);
        for(int k=0;k<4;k++) {
            int spread=i<18?17+k*3:17;
            picture_point_t tree[]={{x,y+k*10-(i<18?28:22)},{x-spread,y+k*10+16},{x+spread,y+k*10+16}};
            picture_polygon(p,tree,3,variant?PICTURE_RGB(0x193d42):PICTURE_RGB(0x1b3042),dither);
        }
    }
}
void demo_picture(uint16_t *p,unsigned variant) {picture(p,variant,1,0);}
void demo_picture_base(uint16_t *p,unsigned variant,unsigned dither) {picture(p,variant,0,dither);}
