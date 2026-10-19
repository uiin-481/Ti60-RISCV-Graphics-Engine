#include "bitblt_demo.h"

demo_config_t demo_default(void) { return (demo_config_t){DEMO_DEFAULT_COUNT,1,0,1,1,0}; }
int demo_config_decode(demo_config_t *c,uint32_t count,uint32_t flags) {
    if(count>DEMO_MAX_COUNT || flags&~127u || ((flags>>4)&3u)>2u) return -1;
    *c=(demo_config_t){(uint16_t)count,(flags>>1)&3u,(flags>>3)&1u,flags&1u,(flags>>4)&3u,(flags>>6)&1u};
    return 0;
}
uint32_t demo_config_flags(const demo_config_t *c) {
    return c->mode|(c->size<<1)|(c->concentrated<<3)|(c->speed<<4)|(c->paused<<6);
}
int demo_serial_feed(demo_serial_t *s,uint8_t b,demo_config_t *out) {
    if(s->used<6) s->bytes[s->used++]=b;
    else { for(unsigned i=0;i<5;i++) s->bytes[i]=s->bytes[i+1];s->bytes[5]=b; }
    if(s->used<6 || s->bytes[0]!=0xaa || (s->bytes[1]!=0x70 && s->bytes[1]!=0x71)) return 0;
    unsigned crc=0;
    for(unsigned i=0;i<5;i++) {
        crc^=s->bytes[i];
        for(unsigned j=0;j<8;j++) crc=((crc<<1)^((crc&128u)?7u:0u))&255u;
    }
    if(crc!=s->bytes[5]) { s->rejected++;return 0; }
    if(s->bytes[1]==0x71) {
        if(s->bytes[2] || s->bytes[3] || s->bytes[4]) {s->rejected++;return 0;}
        *out=demo_default();
    } else if(demo_config_decode(out,s->bytes[2]|((unsigned)s->bytes[3]<<8),s->bytes[4])) {
        s->rejected++;return 0;
    }
    s->used=0;s->accepted++;return 1;
}

void demo_assets(engine_asset_t *a,void *pixels,uint32_t address,uint32_t hud) {
    static const uint16_t colors[4]={0x07ff,0xffe0,0xfa89,0x7f6c};
    unsigned offset=0;
    for(unsigned size=0;size<4;size++) for(unsigned color=0;color<4;color++) {
        unsigned n=8u<<size,index=size*4+color;
        a[index]=(engine_asset_t){address+offset,n*2,(uint16_t)n,(uint16_t)n,DEMO_KEY,
            ENGINE_ASSET_MODE_KEY_ALPHA,128,1,{0,0,0}};
        uint16_t *p=(uint16_t *)((uint8_t *)pixels+offset);
        for(unsigned y=0;y<n;y++) for(unsigned x=0;x<n;x++) {
            int dx=(int)(2*x+1)-(int)n,dy=(int)(2*y+1)-(int)n;
            unsigned d=(unsigned)(dx*dx+dy*dy);
            p[y*n+x]=d>n*n ? DEMO_KEY : d<n*n/5 ? 0xffff : colors[color];
        }
        offset+=n*n*2;
    }
    a[DEMO_BASIC_ASSET]=(engine_asset_t){address+offset,256,128,128,DEMO_KEY,
        ENGINE_ASSET_MODE_KEY_ALPHA,128,1,{0,0,0}};
    uint16_t *large=(uint16_t *)((uint8_t *)pixels+offset);
    for(unsigned y=0;y<128;y++) for(unsigned x=0;x<128;x++) {
        int dx=(int)(2*x+1)-128,dy=(int)(2*y+1)-128;
        unsigned d=(unsigned)(dx*dx+dy*dy);
        large[y*128+x]=d>128u*128u ? DEMO_KEY : d<128u*128u/5u ? 0xffff : colors[0];
    }
    a[DEMO_HUD_ASSET]=(engine_asset_t){hud,DEMO_WIDTH*2,DEMO_WIDTH,DEMO_HUD_HEIGHT,0,
        ENGINE_ASSET_MODE_COPY,255,1,{0,0,0}};
}
static uint32_t random_next(uint32_t *v) { uint32_t x=*v;x^=x<<13;x^=x>>17;x^=x<<5;return *v=x; }
static int triangle(unsigned phase) { phase&=127u;return phase<64 ? (int)phase-32 : 96-(int)phase; }
void demo_instances(const demo_config_t *c,unsigned phase,engine_instance_t *v) {
    uint32_t seed=0x715ab31du;unsigned n=8u<<c->size;
    for(unsigned i=0;i<c->count;i++) {
        uint32_t r=random_next(&seed),s=random_next(&seed);
        int x,y;
        if(c->concentrated) {x=(int)DEMO_WIDTH/2-96+(int)(r%192u);y=(int)(DEMO_HEIGHT+DEMO_HUD_HEIGHT)/2-96+(int)(s%192u);}
        else {x=64+(int)(r%(DEMO_WIDTH-n-128u));y=DEMO_HUD_HEIGHT+48+(int)(s%(DEMO_HEIGHT-DEMO_HUD_HEIGHT-n-96u));}
        x+=2*triangle(phase+(r>>16));y+=triangle(phase*2u+(s>>16));
        v[i]=(engine_instance_t){(int16_t)x,(int16_t)y,(uint16_t)(c->size*4+(i&3u)),255,0,i,i};
    }
    v[c->count]=(engine_instance_t){0,0,DEMO_HUD_ASSET,255,0,c->count,0};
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
void demo_hud(uint16_t *p,const demo_config_t *c,const demo_metrics_t *m,unsigned cpu) {
    for(unsigned i=0;i<DEMO_WIDTH*DEMO_HUD_HEIGHT;i++) p[i]=0x10a5;
    text(p,16,12,cpu?"CPU":"FPGA",0x07ff);
    text(p,144,12,c->mode?"PARTICLES":"FILL COPY KEY ALPHA",0x07ff);
    text(p,768,12,c->paused?"PAUSED":"RUNNING",c->paused?0xffe0:0x7f6c);
    text(p,16,56,"FPS",0xad75);number(p,112,56,c->paused?0:m->fps10,3,1);
    text(p,240,56,"N",0xad75);number(p,288,56,c->count,4,0);
    text(p,432,56,"SIZE",0xad75);number(p,552,56,8u<<c->size,2,0);
    text(p,672,56,c->concentrated?"CLUSTER":"SPREAD",0xad75);
    text(p,16,100,"DRAW MS",0xad75);number(p,208,100,m->render_us/100u,6,1);
    text(p,400,100,"MAX",0xad75);number(p,496,100,m->render_max_us/100u,6,1);
    text(p,688,100,"ERR",0xad75);number(p,784,100,m->errors,5,0);
    text(p,16,148,"960X1080",0x7bef);
    text(p,224,148,"REPEAT",0x7bef);number(p,392,148,m->repeats,4,0);
    text(p,536,148,"PREP MS",0x7bef);number(p,728,148,m->prepare_us/1000,6,0);
}
void demo_picture(uint16_t *p,unsigned variant) {
    for(unsigned y=0;y<DEMO_PICTURE_HEIGHT;y++) for(unsigned x=0;x<DEMO_PICTURE_WIDTH;x++) {
        unsigned r=(x*31u/(DEMO_PICTURE_WIDTH-1u)),g=(y*63u/(DEMO_PICTURE_HEIGHT-1u)),b=((x/32u+y/32u)&1u)?24u:8u;
        if(variant) {unsigned t=r;r=b;b=t;g=63-g;}
        uint16_t color=(uint16_t)((r<<11)|(g<<5)|b);
        if(x%96u<2u || y%160u<2u) color=0xffff;
        p[y*DEMO_PICTURE_WIDTH+x]=color;
    }
}
