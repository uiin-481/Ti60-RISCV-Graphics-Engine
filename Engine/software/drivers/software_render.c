#include "software_render.h"
static unsigned mix(unsigned s,unsigned d,unsigned a) {
    return (s*a+d*(255u-a)+127u)/255u;
}
int software_rectangle(unsigned op,const engine_surface_t *t,int x,int y,
                       const engine_surface_t *s,unsigned width,unsigned height,
                       uint16_t color,uint16_t key,uint8_t alpha,unsigned key_enable) {
    if(!t || t->width>65535u || t->height>65535u || width>65535u || height>65535u ||
       t->stride<t->width*2u || op<ENGINE_OP_FILL || op>ENGINE_OP_ALPHA ||
       key_enable>1u || (key_enable && op!=ENGINE_OP_ALPHA)) return -2;
    if(op!=ENGINE_OP_FILL) {
        if(!s || s->width>65535u || s->height>65535u || s->stride<s->width*2u) return -2;
        /* Source starts at (0,0), so clipping either source edge simply
         * shortens the request, exactly as rect_engine's shared clip does. */
        if(width>s->width) width=s->width;
        if(height>s->height) height=s->height;
    }
    /* Reject invisible extents before adding signed coordinates. In
     * particular INT_MAX + width must never overflow during clipping. */
    if(!width || !height || x>=(int)t->width || y>=(int)t->height ||
       x<=-(int)width || y<=-(int)height) return 0;
    if(op==ENGINE_OP_ALPHA) {
        if(!alpha) return 0;
        if(alpha==255u) op=key_enable?ENGINE_OP_KEY:ENGINE_OP_COPY;
    }
    int left=x<0?0:x,top=y<0?0:y,right=x+(int)width,bottom=y+(int)height;
    if(right>(int)t->width) right=(int)t->width;
    if(bottom>(int)t->height) bottom=(int)t->height;
    for(int yy=top;yy<bottom;yy++) {
        uint16_t *dst=(uint16_t *)(uintptr_t)(t->address+(unsigned)yy*t->stride);
        const uint16_t *src=op==ENGINE_OP_FILL?0:(const uint16_t *)(uintptr_t)(s->address+(unsigned)(yy-y)*s->stride);
        for(int xx=left;xx<right;xx++) {
            uint16_t c=src?src[xx-x]:color;
            if((op==ENGINE_OP_KEY || (op==ENGINE_OP_ALPHA && key_enable)) && c==key) continue;
            if(op==ENGINE_OP_ALPHA) {
                uint16_t d=dst[xx];
                c=(uint16_t)((mix(c>>11,d>>11,alpha)<<11) |
                    (mix((c>>5)&63u,(d>>5)&63u,alpha)<<5) | mix(c&31u,d&31u,alpha));
            }
            dst[xx]=c;
        }
    }
    return 0;
}
int software_render(const engine_scene_t *s) {
    if(!s || !s->target.width || !s->target.height || s->target.width>65535u ||
       s->target.height>65535u || s->target.stride<s->target.width*2u) return -2;
    const engine_asset_t *assets=(const engine_asset_t *)(uintptr_t)s->assets;
    const engine_instance_t *v=(const engine_instance_t *)(uintptr_t)s->instances;
    if(!s->preserve) for(unsigned y=0;y<s->target.height;y++) {
        uint16_t *row=(uint16_t *)(uintptr_t)(s->target.address+y*s->target.stride);
        for(unsigned x=0;x<s->target.width;x++) row[x]=s->background;
    }
    for(unsigned i=0;i<s->instance_count;i++) {
        if(v[i].asset>=s->asset_count || (v[i].flags&~1u)) return -2;
        const engine_asset_t *a=assets+v[i].asset;
        if(a->mode>3 || a->stride<a->width*2u) return -2;
        unsigned alpha=(v[i].flags&1u) ? v[i].alpha : a->alpha;
        if((a->mode&2u) && !alpha) continue;
        int x0=v[i].x<0 ? 0 : v[i].x, y0=v[i].y<0 ? 0 : v[i].y;
        int x1=v[i].x+a->width, y1=v[i].y+a->height;
        if(x1>(int)s->target.width) x1=(int)s->target.width;
        if(y1>(int)s->target.height) y1=(int)s->target.height;
        for(int y=y0;y<y1;y++) {
            uint16_t *dst=(uint16_t *)(uintptr_t)(s->target.address+(unsigned)y*s->target.stride);
            const uint16_t *src=(const uint16_t *)(uintptr_t)(a->address+(unsigned)(y-v[i].y)*a->stride);
            for(int x=x0;x<x1;x++) {
                uint16_t c=src[x-v[i].x];
                if((a->mode&1u) && c==a->key) continue;
                if(a->mode&2u) {
                    uint16_t d=dst[x];
                    c=(uint16_t)((mix(c>>11,d>>11,alpha)<<11) |
                       (mix((c>>5)&63u,(d>>5)&63u,alpha)<<5) | mix(c&31u,d&31u,alpha));
                }
                dst[x]=c;
            }
        }
    }
    return 0;
}
