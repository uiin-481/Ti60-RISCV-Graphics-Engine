#include "frame.h"
static uint32_t rd(frame_t f,unsigned reg) { return *(volatile uint32_t *)(f.base+reg); }
static void wr(frame_t f,unsigned reg,uint32_t value) { *(volatile uint32_t *)(f.base+reg)=value; }
static void fence(void) { __asm__ volatile("fence iorw,iorw" ::: "memory"); }
uint32_t frame_clock(frame_t f) { return rd(f,0x1c); }
int frame_init(frame_t f) {
    if(rd(f,0)!=0x4652414du || rd(f,4)!=1) return -3;
    return rd(f,8)&0x304u ? -2 : 0;
}
static int submit(frame_t f,const uint32_t descriptor[16],frame_slot_t *slot) {
    if(!slot) return -2;
    uint32_t state=rd(f,8);
    if(state&4u) return -3;
    if(slot->in_flight || !(state&1u)) return -1;
    for(unsigned i=0;i<16;i++) wr(f,0x100u+i*4u,descriptor[i]);
    fence();wr(f,0x10,1);fence();
    slot->token=rd(f,0x14);slot->in_flight=1;return 0;
}
int frame_submit(frame_t f,const engine_scene_t *s,uint32_t id,frame_slot_t *slot) {
    if(!s || s->tiled>1 || s->preserve || !s->target.width || !s->target.height ||
        s->target.width>65535 || s->target.height>65535 || s->target.stride<s->target.width*2u ||
        ((s->target.stride|s->assets|s->instances)&15u) || s->asset_count>65536 ||
        (s->tiled && ((s->tile_headers|s->tile_refs)&15u))) return -2;
    const uint32_t words[16]={s->tiled ? 0u : 1u,id,0,s->target.width,s->target.height,s->target.stride,
        s->background,s->assets,s->asset_count,s->instances,s->instance_count,
        s->tile_headers,s->tile_refs,s->ref_count,0,0};
    return submit(f,words,slot);
}
int frame_submit_rects(frame_t f,uint32_t commands,uint32_t count,
                       uint32_t width,uint32_t height,uint32_t stride,
                       uint32_t id,frame_slot_t *slot) {
    if(!count || count>ENGINE_LAYOUT_RECT_LIST_MAX || (commands&63u) ||
       (uint64_t)commands+(uint64_t)count*ENGINE_LAYOUT_RECT_LIST_BYTES>0x10000000u ||
       !width || !height || width>65535 || height>65535 || (stride&15u) || stride<width*2u) return -2;
    const uint32_t words[16]={3,id,commands,width,height,stride,count,0,0,0,0,0,0,0,0,0};
    return submit(f,words,slot);
}
int frame_acquire_cpu(frame_t f,display_t d,engine_t e,engine_surface_t *surface) {
    uint32_t state=rd(f,8);
    if(state&4u) return -3;
    if((state&0x300u) || (*(volatile uint32_t *)(e.base+ENGINE_REG_STATUS)&1u)) return -1;
    return display_acquire_back_cpu(d,surface);
}
int frame_publish_cpu(frame_t f,const engine_surface_t *s,uint32_t id,frame_slot_t *slot) {
    if(!s || !s->width || !s->height || s->width>65535 || s->height>65535 ||
        ((s->address|s->stride)&15u) || s->stride<s->width*2u) return -2;
    if(rd(f,8)&0x300u) return -1;
    const uint32_t words[16]={2,id,s->address,s->width,s->height,s->stride,0,0,0,0,0,0,0,0,0,0};
    return submit(f,words,slot);
}
int frame_reclaim(frame_t f,frame_slot_t *slot,frame_result_t *result) {
    if(!slot || !result || !slot->in_flight) return -2;
    if(!(rd(f,8)&2u)) return 0;
    if(rd(f,0x200)!=slot->token) return -2;
    typedef uint32_t alias_word __attribute__((__may_alias__));
    alias_word *out=(alias_word *)result;
    for(unsigned i=0;i<sizeof(*result)/4u;i++) out[i]=rd(f,0x200u+i*4u);
    fence();wr(f,0x18,slot->token);fence();slot->in_flight=0;
    return 1;
}
