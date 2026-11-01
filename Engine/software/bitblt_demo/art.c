#include "bitblt_demo.h"
#define RGB(v) ((((v)>>8)&0xf800u)|(((v)>>5)&0x07e0u)|(((v)>>3)&31u))
_Static_assert(DEMO_EXTRA_USED<=DEMO_EXTRA_BYTES,"scene texture allocation");

static uint16_t *allocate(engine_asset_t *a,uint8_t *pixels,uint32_t address,unsigned *offset,
                          unsigned w,unsigned h,unsigned mode,uint16_t color) {
    unsigned stride=(w*2u+15u)&~15u,bytes=(stride*h+127u)&~127u;
    *a=(engine_asset_t){address+*offset,stride,(uint16_t)w,(uint16_t)h,DEMO_KEY,(uint8_t)mode,255,1,{0,0,0}};
    uint16_t *p=(uint16_t *)(pixels+*offset);
    for(unsigned i=0;i<bytes/2u;i++) p[i]=color;
    *offset+=bytes;
    return p;
}
static void tree_rect(uint16_t *p,int x,int y,int w,int h,uint16_t color) {
    for(int row=y;row<y+h;row++) for(int col=x;col<x+w;col++)
        if(row>=0 && row<400 && col>=0 && col<920) p[row*920+col]=color;
}
static void trees(uint16_t *p) {
    static const unsigned shapes[8][3]={{36,224,88},{152,132,60},{228,328,124},{362,172,72},
        {450,248,104},{574,140,68},{664,360,136},{826,216,92}};
    for(unsigned i=0;i<8;i++) {
        int x=(int)shapes[i][0],h=(int)shapes[i][1],w=(int)shapes[i][2];
        tree_rect(p,x-4,480-h,8,h,RGB(0x09151e));
        for(int n=0;n<5;n++) {
            int top=480-h+24+n*h*13/100,bottom=top+h/4,bw=w*(32+n*17)/100;
            for(int y=top;y<bottom;y++) {
                int half=bw*(y-top)/(2*(bottom-top));
                tree_rect(p,x-half,y,half*2+1,1,RGB(0x09151e));
            }
        }
    }
}
static void shape(uint16_t *p,unsigned stride,unsigned n,unsigned kind,uint16_t color) {
    for(unsigned y=0;y<n;y++) for(unsigned x=0;x<n;x++) {
        int dx=(int)(2u*x+1u)-(int)n,dy=(int)(2u*y+1u)-(int)n;
        unsigned d=(unsigned)(dx*dx+dy*dy),ax=(unsigned)(dx<0?-dx:dx),ay=(unsigned)(dy<0?-dy:dy);
        unsigned ink=kind==0?ax+ay<n:kind==1?d<n*n && d>n*n/3u:
            kind==2?d<n*n && (ax<=n/5u || ay<=n/5u):ax+ay<n+n/3u && ax<n*3u/4u && ay<n*3u/4u;
        p[y*stride/2u+x]=!ink?DEMO_KEY:d<n*n/8u?RGB(0xd9e3d5):color;
    }
}
void demo_scene_assets(engine_asset_t *a,void *pixels,uint32_t address) {
    uint8_t *base=(uint8_t *)pixels;unsigned offset=0;
    uint16_t *p=allocate(a+DEMO_TREE_ASSET,base,address,&offset,920,400,ENGINE_ASSET_MODE_KEY_ALPHA,DEMO_KEY);
    trees(p);
    allocate(a+DEMO_BAND_ASSET,base,address,&offset,832,34,ENGINE_ASSET_MODE_ALPHA,RGB(0xa4bebd));
    allocate(a+DEMO_BAND_ASSET+1u,base,address,&offset,832,2,ENGINE_ASSET_MODE_ALPHA,RGB(0xd9e3d5));
    allocate(a+DEMO_BAND_ASSET+2u,base,address,&offset,736,14,ENGINE_ASSET_MODE_ALPHA,RGB(0xdf8d91));
    static const unsigned sizes[4]={6,10,16,24};
    static const uint16_t colors[4]={RGB(0x5b9d9e),RGB(0xffbd91),RGB(0xae789a),RGB(0xa4bebd)};
    for(unsigned level=0;level<4;level++) for(unsigned kind=0;kind<4;kind++) for(unsigned color=0;color<4;color++) {
        unsigned index=DEMO_GALAXY_ASSET+level*16u+kind*4u+color;
        p=allocate(a+index,base,address,&offset,sizes[level],sizes[level],ENGINE_ASSET_MODE_KEY_ALPHA,DEMO_KEY);
        shape(p,a[index].stride,sizes[level],kind,colors[color]);
    }
    p=allocate(a+DEMO_CORE_ASSET,base,address,&offset,36,36,ENGINE_ASSET_MODE_KEY_ALPHA,DEMO_KEY);
    shape(p,a[DEMO_CORE_ASSET].stride,36,0,RGB(0xffbd91));
    allocate(a+DEMO_STAR_ASSET,base,address,&offset,2,2,ENGINE_ASSET_MODE_KEY_ALPHA,RGB(0xa4bebd));
    static const unsigned stress_sizes[2]={8,32};
    for(unsigned level=0;level<2;level++) for(unsigned kind=0;kind<4;kind++) for(unsigned color=0;color<4;color++) {
        unsigned index=DEMO_STRESS_ASSET+level*16u+kind*4u+color;
        p=allocate(a+index,base,address,&offset,stress_sizes[level],stress_sizes[level],ENGINE_ASSET_MODE_KEY_ALPHA,DEMO_KEY);
        shape(p,a[index].stride,stress_sizes[level],kind,colors[color]);
    }
}
