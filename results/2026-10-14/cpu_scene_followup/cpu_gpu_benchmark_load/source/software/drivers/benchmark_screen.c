#include "benchmark_screen.h"
/* Original 3x5 bitmap lettering; no external font/asset dependency. */
static uint16_t glyph(char c) {
    static const char alphabet[]="0123456789.CPUFGARENDST";
    static const uint16_t shapes[]={
        0x7b6f,0x2492,0x73e7,0x73cf,0x5bc9,0x79cf,0x79ef,0x7249,0x7bef,0x7bcf,
        0x0002,0x7927,0x7be4,0x5b6f,0x79e4,0x796f,0x7bed,0x6bad,0x79e7,
        0x5fed,0x6b6e,0x79cf,0x7492};
    for(unsigned i=0;alphabet[i];i++) if(c==alphabet[i]) return shapes[i];
    return 0;
}
static void text(engine_surface_t *s,unsigned x,unsigned y,const char *str,unsigned scale,uint16_t color) {
    for(;*str;str++,x+=4u*scale) {
        uint16_t bits=glyph(*str);
        for(unsigned r=0;r<5;r++) for(unsigned c=0;c<3;c++) if(bits&(1u<<(14u-r*3u-c)))
            for(unsigned yy=0;yy<scale;yy++) for(unsigned xx=0;xx<scale;xx++) {
                unsigned px=x+c*scale+xx,py=y+r*scale+yy;
                if(px<s->width && py<s->height)
                    *(uint16_t *)(uintptr_t)(s->address+py*s->stride+px*2u)=color;
            }
    }
}
static void number(engine_surface_t *s,unsigned x,unsigned y,uint32_t value,unsigned scale) {
    char b[14],reverse[12];unsigned n=0,k=0,integer=value/10u;
    do {reverse[n++]=(char)('0'+integer%10u);integer/=10u;} while(integer);
    while(n) b[k++]=reverse[--n];
    b[k++]='.';b[k++]=(char)('0'+value%10u);b[k]=0;
    text(s,x,y,b,scale,0xffff);
}
void benchmark_screen(engine_surface_t *s,const uint32_t render[2],const uint32_t shown[2]) {
    unsigned scale=s->width/160u;if(!scale) scale=1;
    unsigned x=s->width/16u,y=s->height/8u,col=s->width/2u;
    text(s,x,y,"CPU",scale,0xffe0);text(s,col,y,"FPGA",scale,0x07ff);
    y+=12u*scale;text(s,x,y,"RENDER FPS",scale/2u+1u,0xffff);
    text(s,col,y,"RENDER FPS",scale/2u+1u,0xffff);
    y+=8u*scale;number(s,x,y,render[0],scale);number(s,col,y,render[1],scale);
    y+=12u*scale;text(s,x,y,"PRESENT FPS",scale/2u+1u,0xffff);
    text(s,col,y,"PRESENT FPS",scale/2u+1u,0xffff);
    y+=8u*scale;number(s,x,y,shown[0],scale);number(s,col,y,shown[1],scale);
}
