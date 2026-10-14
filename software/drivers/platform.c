#include "platform.h"
static uint32_t rd(platform_t p,uint32_t a) { return *(volatile uint32_t *)(p.base+a); }
static void wr(platform_t p,uint32_t a,uint32_t v) { *(volatile uint32_t *)(p.base+a)=v; }
static void fence(void) { __asm__ volatile ("fence iorw, iorw" ::: "memory"); }
int platform_init(platform_t p) {
    return rd(p,PLATFORM_REG_ID)==PLATFORM_ID_VALUE &&
           rd(p,PLATFORM_REG_VERSION)==PLATFORM_VERSION_VALUE &&
           rd(p,PLATFORM_REG_SCRATCH_BYTES)==PLATFORM_LAYOUT_SCRATCH_BYTES ? 0 : -3;
}
void platform_input(platform_t p,platform_input_t *out) {
    wr(p,PLATFORM_REG_INPUT_CAPTURE,1); fence();
    out->held=rd(p,PLATFORM_REG_HELD); out->pressed=rd(p,PLATFORM_REG_PRESSED); out->released=rd(p,PLATFORM_REG_RELEASED);
}
void platform_snapshot(platform_t p,platform_perf_t *out) {
    wr(p,PLATFORM_REG_PERF_SNAPSHOT,1); fence();
    out->id=rd(p,PLATFORM_REG_SNAPSHOT_ID);
    uint32_t low=rd(p,PLATFORM_REG_TIME_LO);
    out->cycles=((uint64_t)rd(p,PLATFORM_REG_TIME_HI)<<32)|low;
    out->queue_peak=rd(p,PLATFORM_REG_QUEUE_PEAK);
    for(unsigned i=0;i<PERF_COUNT;i++) out->counters[i]=rd(p,PLATFORM_REG_COUNTERS+4*i);
}
void platform_perf_clear(platform_t p) { wr(p,PLATFORM_REG_PERF_CLEAR,1); fence(); }
int platform_schedule(platform_t p,uint32_t control,uint32_t batch,uint32_t display,uint32_t wait) {
    if(control>3 || !batch || batch>255 || !display || display>255 || !wait || wait>65535) return -2;
    wr(p,PLATFORM_REG_BATCH_QUOTA,batch); wr(p,PLATFORM_REG_DISPLAY_QUOTA,display);
    wr(p,PLATFORM_REG_MAX_WAIT,wait); fence(); wr(p,PLATFORM_REG_SCHEDULE,control); fence(); return 0;
}
