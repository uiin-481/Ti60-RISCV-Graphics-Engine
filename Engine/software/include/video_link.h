#ifndef VIDEO_LINK_H
#define VIDEO_LINK_H
#include <stdint.h>
#define VIDEO_LINK_ID 0x53425705u
#define VIDEO_LINK_REG_ID 0x100u
#define VIDEO_LINK_REG_MODE 0x104u
#define VIDEO_LINK_REG_CONFIG 0x108u
#define VIDEO_LINK_REG_EPOCH 0x10cu
#define VIDEO_LINK_REG_PHASE 0x110u
#define VIDEO_LINK_REG_SEQUENCE 0x114u
#define VIDEO_LINK_REG_ERRORS 0x118u
#define VIDEO_LINK_REG_VALID 0x11cu
#define VIDEO_LINK_REG_DETAILS 0x130u
#define VIDEO_LINK_REG_STYLE 0x134u
enum { VIDEO_LINK_DEMO=0, VIDEO_LINK_GAME=1 };
typedef struct { uint32_t mode,config,epoch,phase,sequence,details,style; } video_link_state_t;
static inline uint32_t video_link_read(uintptr_t display,unsigned reg) {
    return *(volatile uint32_t *)(display+reg);
}
static inline void video_link_configure(uintptr_t display,unsigned mode,unsigned count,unsigned flags,unsigned details,unsigned style,unsigned epoch) {
    *(volatile uint32_t *)(display+VIDEO_LINK_REG_MODE)=mode;
    *(volatile uint32_t *)(display+VIDEO_LINK_REG_CONFIG)=count|(flags<<16);
    *(volatile uint32_t *)(display+VIDEO_LINK_REG_DETAILS)=details;
    *(volatile uint32_t *)(display+VIDEO_LINK_REG_STYLE)=style;
    __asm__ volatile("fence iorw,iorw" ::: "memory");
    *(volatile uint32_t *)(display+VIDEO_LINK_REG_EPOCH)=epoch;
    // The completed frame commits this state; waiting here would block its render.
}
static inline int video_link_snapshot(uintptr_t display,video_link_state_t *s) {
    if(!video_link_read(display,VIDEO_LINK_REG_VALID)) return 0;
    uint32_t sequence=video_link_read(display,VIDEO_LINK_REG_SEQUENCE);
    s->mode=video_link_read(display,VIDEO_LINK_REG_MODE);
    s->config=video_link_read(display,VIDEO_LINK_REG_CONFIG);
    s->epoch=video_link_read(display,VIDEO_LINK_REG_EPOCH);
    s->phase=video_link_read(display,VIDEO_LINK_REG_PHASE);
    s->details=video_link_read(display,VIDEO_LINK_REG_DETAILS);
    s->style=video_link_read(display,VIDEO_LINK_REG_STYLE);
    s->sequence=video_link_read(display,VIDEO_LINK_REG_SEQUENCE);
    return sequence==s->sequence;
}
#endif
