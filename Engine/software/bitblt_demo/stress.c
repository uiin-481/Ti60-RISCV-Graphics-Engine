#include "bitblt_demo.h"

#define HEADER_BYTES ((DEMO_TILE_COUNT*8u+127u)&~127u)
#define MAX_STRIDE ((((DEMO_STRESS_MAX_COUNT+1u)*16u+127u)&~127u)+HEADER_BYTES+((4u*(4u*DEMO_STRESS_MAX_COUNT+DEMO_STRESS_HUD_REFS)+127u)&~127u))
_Static_assert(DEMO_STRESS_ADDRESS+2u*MAX_STRIDE+DEMO_STRESS_MAX_COUNT*8u<=DEMO_STRESS_LIMIT,"stress allocation");

unsigned demo_stress_headers(const demo_config_t *c) {return ((c->count+1u)*16u+127u)&~127u;}
unsigned demo_stress_refs(const demo_config_t *c) {return demo_stress_headers(c)+HEADER_BYTES;}
unsigned demo_stress_stride(const demo_config_t *c) {return demo_stress_refs(c)+((4u*(4u*c->count+DEMO_STRESS_HUD_REFS)+127u)&~127u);}
unsigned demo_stress_bytes(const demo_config_t *c) {return 2u*demo_stress_stride(c)+c->count*8u;}
/* 粒子压力四档尺寸 8/16/24/32，与星河 6/10/16/24 分开。 */
static const unsigned sizes[4]={8,16,24,32};
static unsigned stress_asset(unsigned size) {
    static const unsigned bases[4]={DEMO_STRESS_ASSET,DEMO_GALAXY_ASSET+32u,DEMO_GALAXY_ASSET+48u,DEMO_STRESS_ASSET+16u};
    return bases[size];
}
static uint32_t noise(unsigned i) {
    uint32_t v=i*0x9e3779b9u+0x715ab31du;
    v^=v>>16;v*=0x7feb352du;return v^(v>>15);
}
static unsigned sweep_mask(unsigned anchor,unsigned size,unsigned delta,unsigned period,unsigned visible) {
    unsigned left=anchor>size?anchor-size:0u,right=anchor+delta,mask=0;
    if(right>visible) right=visible;
    if(right>left) {
        unsigned first=left>>6,last=(right-1u)>>6;
        mask=((1u<<(last-first+1u))-1u)<<first;
    }
    if(anchor+delta>period) mask|=(1u<<((anchor+delta-period+63u)>>6))-1u;
    return mask;
}
unsigned demo_stress_bins(const demo_config_t *c,unsigned phase,void *memory,unsigned slot) {
    unsigned size=sizes[c->size],stride=demo_stress_stride(c);
    uint8_t *bank=(uint8_t *)memory+slot*stride;
    engine_tile_t *tiles=(engine_tile_t *)(bank+demo_stress_headers(c));
    uint32_t *refs=(uint32_t *)(bank+demo_stress_refs(c));
    uint32_t *cache=(uint32_t *)(bank+demo_stress_headers(c)+DEMO_TILE_COUNT*8u);
    unsigned segment=phase>>7;
    if(cache[0]==segment) return cache[1];
    const uint32_t *bases=(const uint32_t *)((const uint8_t *)memory+2u*stride);
    uint32_t *footprints=(uint32_t *)((uint8_t *)memory+2u*stride+c->count*4u);
    unsigned width=DEMO_WIDTH+size,height=DEMO_HEIGHT-DEMO_HUD_HEIGHT+size;
    unsigned dx=(segment*32u)%width,dy=(segment*8u)%height;
    uint32_t cursors[DEMO_TILE_COUNT];
    for(unsigned tile=0;tile<DEMO_TILE_COUNT;tile++) cursors[tile]=tile<DEMO_STRESS_HUD_REFS;
    // 一份列表覆盖接下来横向31像素、纵向7像素的全部位置，约一秒才重建。
    // 坐标仍逐帧更新，候选引用只多做裁切，不改变画面或叠加顺序。
    for(unsigned i=0;i<c->count;i++) {
        unsigned base=bases[i],x=(base&65535u)+dx,y=(base>>16)+dy;
        if(x>=width) x-=width;
        if(y>=height) y-=height;
        unsigned xm=sweep_mask(x,size,31u,width,DEMO_WIDTH);
        unsigned ym=sweep_mask(y,size,7u,height,DEMO_HEIGHT-DEMO_HUD_HEIGHT);
        unsigned footprint=0xffffffffu,shift=0;
        while(ym) {
            unsigned row=(unsigned)__builtin_ctz(ym)+DEMO_HUD_HEIGHT/64u;ym&=ym-1u;
            unsigned columns=xm;
            while(columns) {
                unsigned tile=row*15u+(unsigned)__builtin_ctz(columns);columns&=columns-1u;
                footprint=(footprint&~(255u<<shift))|(tile<<shift);shift+=8u;cursors[tile]++;
            }
        }
        footprints[i]=footprint;
    }
    unsigned next=0;
    for(unsigned tile=0;tile<DEMO_TILE_COUNT;tile++) {
        unsigned count=cursors[tile];tiles[tile]=(engine_tile_t){next,count};cursors[tile]=next;next+=count;
    }
    // 始终保留原始绘制顺序，使透明叠加与整幅画面逐粒子绘制一致。
    for(unsigned i=0;i<c->count;i++) {
        unsigned footprint=footprints[i];
        for(unsigned n=0;n<4u;n++,footprint>>=8) {
            unsigned tile=footprint&255u;if(tile==255u) break;
            refs[cursors[tile]++]=i;
        }
    }
    for(unsigned tile=0;tile<DEMO_STRESS_HUD_REFS;tile++) refs[cursors[tile]++]=c->count;
    cache[0]=segment;cache[1]=next;return next;
}
void demo_stress_prepare(const demo_config_t *c,void *memory) {
    unsigned size=sizes[c->size],width=DEMO_WIDTH+size,height=DEMO_HEIGHT-DEMO_HUD_HEIGHT+size;
    unsigned stride=demo_stress_stride(c);
    uint32_t *bases=(uint32_t *)((uint8_t *)memory+2u*stride);
    engine_instance_t *a=(engine_instance_t *)memory,*b=(engine_instance_t *)((uint8_t *)memory+stride);
    for(unsigned i=0;i<c->count;i++) {
        uint32_t r=noise(i);
        // 仅按初始空间位置排列提交顺序，提高显存局部性；运动不受这些区域限制。
        unsigned tile=i*210u/c->count;
        unsigned x=((tile%15u)*64u+(r&63u))*width/960u;
        unsigned y=((tile/15u)*64u+((r>>8)&63u))*height/896u;
        if(c->concentrated) {x=width*3u/10u+x*2u/5u;y=height*3u/10u+y*2u/5u;}
        bases[i]=x|(y<<16);
        // 外观固定，宽色带随粒子整体移动，提供容易追踪的流向。
        unsigned band=(unsigned)((int)x+demo_sine(y*1024u/height)*60/32767+(int)width)/180u;
        unsigned color=(band+(i%17u==0u))&3u;
        unsigned asset=stress_asset(c->size)+((r>>22)&3u)*4u+color;
        unsigned alpha=(c->alpha*(144u+((r>>16)&111u))+127u)/255u;
        a[i]=b[i]=(engine_instance_t){(int16_t)((int)x-(int)size),(int16_t)((int)y+DEMO_HUD_HEIGHT-(int)size),
            (uint16_t)asset,(uint8_t)alpha,1,i,i};
    }
    a[c->count]=b[c->count]=(engine_instance_t){0,0,DEMO_HUD_ASSET,255,0,c->count,0};
    for(unsigned slot=0;slot<2;slot++) {
        uint32_t *cache=(uint32_t *)((uint8_t *)memory+slot*stride+demo_stress_headers(c)+DEMO_TILE_COUNT*8u);
        cache[0]=0xffffffffu;cache[1]=0;
    }
}
void demo_stress_update(const demo_config_t *c,unsigned phase,void *memory,unsigned slot) {
    unsigned size=sizes[c->size],width=DEMO_WIDTH+size,height=DEMO_HEIGHT-DEMO_HUD_HEIGHT+size;
    unsigned stride=demo_stress_stride(c),dx=(phase>>2)%width,dy=(phase>>4)%height;
    const uint32_t *bases=(const uint32_t *)((const uint8_t *)memory+2u*stride);
    typedef uint32_t alias_word __attribute__((__may_alias__));
    alias_word *words=(alias_word *)((uint8_t *)memory+slot*stride);
    for(unsigned i=0;i<c->count;i++) {
        uint32_t base=bases[i];unsigned x=(base&65535u)+dx,y=(base>>16)+dy;
        if(x>=width) x-=width;
        if(y>=height) y-=height;
        uint16_t px=(uint16_t)((int)x-(int)size),py=(uint16_t)((int)y+DEMO_HUD_HEIGHT-(int)size);
        words[i*4u]=(uint32_t)px|((uint32_t)py<<16);
    }
}
