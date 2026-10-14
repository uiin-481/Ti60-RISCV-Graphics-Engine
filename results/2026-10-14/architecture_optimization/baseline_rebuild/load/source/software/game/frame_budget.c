#include "frame_budget.h"
static uint32_t sat(uint64_t v) { return v>UINT32_MAX ? UINT32_MAX : (uint32_t)v; }
uint32_t frame_budget_predict(const frame_budget_t *b,uint32_t work) {
    if(!b->samples) return UINT32_MAX;
    return sat(((uint64_t)b->ticks_per_unit_q8*work+255u)/256u+b->overhead+b->absolute_error);
}
void frame_budget_observe(frame_budget_t *b,uint32_t work,uint32_t elapsed,uint32_t estimate) {
    uint32_t units=work ? work : 1;
    uint32_t per=sat((((uint64_t)elapsed<<8)+units-1u)/units);
    if(!b->samples) { b->ticks_per_unit_q8=per; b->overhead=0; b->absolute_error=0; }
    else {
        b->ticks_per_unit_q8=(uint32_t)(((uint64_t)b->ticks_per_unit_q8*7u+per)/8u);
        if(estimate!=UINT32_MAX) {
            uint32_t error=elapsed>estimate ? elapsed-estimate : estimate-elapsed;
            b->absolute_error=(uint32_t)(((uint64_t)b->absolute_error*7u+error)/8u);
            if(elapsed>estimate) b->underestimates++;
        }
    }
    if(b->samples!=UINT32_MAX) b->samples++;
}
int frame_budget_fits(const frame_budget_t *b,uint32_t work,uint32_t remaining) {
    return b->samples && frame_budget_predict(b,work)<remaining;
}
