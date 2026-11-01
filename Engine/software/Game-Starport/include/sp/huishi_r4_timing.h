#ifndef SP_HUISHI_R4_TIMING_H
#define SP_HUISHI_R4_TIMING_H
/* Visual selection only. Never spawns a bullet, changes damage or advances time.
 * Source sequence: idle [0,32), charge [32,46), fire [46,52), recover [52,60).
 * Frame 47 marks the start of a barrage and the real laser emission tick.
 * A sustained barrage must not replay the whole pose for every small volley. */
#include "sp/game.h"
#include "sp/boss_patterns.h"
#include "sp/boss_assembly.h"
typedef struct sp_huishi_r4_pose {
    uint8_t frame;
    uint8_t opacity[4]; /* mist, arcs, body, glow */
} sp_huishi_r4_pose;

static inline uint8_t sp_huishi_r4_sample(uint32_t t,uint32_t duration,
                                        uint32_t first,uint32_t count) {
    uint32_t k=duration ? t*count/duration : count-1u;
    if(k>=count)k=count-1u;
    return (uint8_t)(first+k);
}
static inline uint8_t sp_huishi_r4_fade(uint32_t elapsed,uint32_t begin,uint32_t end){
    if(elapsed<=begin)return 255u;
    if(elapsed>=end)return 0u;
    return (uint8_t)((end-elapsed)*255u/(end-begin));
}
/* Open once, then gently breathe between adjacent open poses. The authored
 * 50 ms frames are never squeezed into the 5-tick spiral shot interval.
 * Finish on 51 so the 52..59 recovery follows without another discharge. */
static inline uint8_t sp_huishi_r4_sustain(uint32_t elapsed,uint32_t duration){
    static const uint8_t open_pose[4]={51u,50u,49u,50u};
    if(elapsed<12u)return (uint8_t)(47u+elapsed/3u);
    if(elapsed>=duration-6u)return 51u;
    if(elapsed>=duration-12u)return 50u;
    return open_pose[((elapsed-12u)/6u)%4u];
}
static inline sp_huishi_r4_pose sp_huishi_r4_select(const sp_game_snapshot *s,
                                                   const sp_entity_view *v,
                                                   uint64_t tick) {
    sp_huishi_r4_pose p;
    uint32_t i,state=v->reserved>>8,c=s?s->boss_pattern_tick:0u;
    uint64_t visual_tick=s&&s->boss_visual_clock_valid?s->tick:tick;
    p.frame=(uint8_t)((visual_tick/3u)%32u);
    for(i=0;i<4;i++)p.opacity[i]=255u;
    /* Existing death lasts 48 ticks. New art only supplies attack cycle:
     * use a staggered global-alpha exit, NOT unapproved R3 death artwork. */
    if((v->flags&SP_ENTITY_DYING)||state==5u){
        uint32_t t=s&&s->boss_visual_clock_valid?s->boss_death_elapsed:(uint32_t)v->animation_frame*6u;
        if(t>48u)t=48u;
        p.frame=59u;
        p.opacity[0]=sp_huishi_r4_fade(t,12u,48u);
        p.opacity[1]=sp_huishi_r4_fade(t,0u,34u);
        p.opacity[2]=sp_huishi_r4_fade(t,4u,42u);
        p.opacity[3]=sp_huishi_r4_fade(t,20u,48u);
        return p;
    }
    if(state==7u){
        uint32_t t=s&&s->boss_visual_clock_valid?s->boss_entry_elapsed:(uint32_t)v->animation_frame*12u;
        if(s && s->boss_assembly_active) {
            /* Mist gathers first, the light seeds a core, then the four arc
             * sectors close. Reuse approved frames instead of changing art. */
            p.frame=0u;
            p.opacity[0]=sp_boss_assembly_fade_in(t,24u,84u);
            p.opacity[1]=sp_boss_assembly_fade_in(t,SP_BOSS_RING_ASSEMBLY_BEGIN,SP_BOSS_RING_ASSEMBLY_END);
            p.opacity[2]=sp_boss_assembly_fade_in(t,72u,132u);
            p.opacity[3]=sp_boss_assembly_fade_in(t,48u,108u);
            if(t>=SP_BOSS_RING_ASSEMBLY_END)
                p.frame=sp_huishi_r4_sample(t-SP_BOSS_RING_ASSEMBLY_END,
                    SP_BOSS_ASSEMBLY_TICKS-SP_BOSS_RING_ASSEMBLY_END,24u,8u);
            return p;
        }
        uint8_t a=(uint8_t)(t>=30u?255u:t*255u/30u);
        for(i=0;i<4;i++)p.opacity[i]=a;
        return p;
    }
    /* Facing remains a simulation/beam rule; no fictional back-view art is
     * synthesized. The approved floating relic uses the same front artwork. */
    if(state==6u)return p;
    if(!s||!s->boss_visual_clock_valid){
        if(state==1u)p.frame=(uint8_t)(32u+(v->animation_frame%6u)*13u/5u);
        else if(state==2u)p.frame=(uint8_t)(47u+(v->animation_frame%4u));
        else if(state==3u)p.frame=sp_huishi_r4_sample(v->animation_frame,6u,52u,8u);
        return p;
    }
    if(s->boss_transition_ticks){
        uint32_t elapsed=72u-s->boss_transition_ticks;
        p.frame=elapsed<48u?sp_huishi_r4_sample(elapsed,48u,32u,14u):
                  sp_huishi_r4_sample(elapsed-48u,24u,52u,8u);
        return p; /* no fake discharge while phase-locked */
    }
    if(c>=200u&&c<224u) p.frame=sp_huishi_r4_sample(c-200u,24u,32u,14u);
    else if(c>=224u&&c<241u) p.frame=sp_huishi_r4_sample(c-224u,17u,47u,5u);
    else if(c>=241u&&c<265u) p.frame=sp_huishi_r4_sample(c-241u,24u,52u,8u);
    else if(c<SP_BOSS_CAST_TELL_TICKS){
        p.frame=sp_huishi_r4_sample(c,SP_BOSS_CAST_TELL_TICKS,32u,14u);
    } else if(c<SP_BOSS_CAST_END){
        p.frame=sp_huishi_r4_sustain(c-SP_BOSS_CAST_TELL_TICKS,
                                     SP_BOSS_CAST_END-SP_BOSS_CAST_TELL_TICKS);
    } else if(c<SP_BOSS_LASER_TELL_BEGIN){
        p.frame=sp_huishi_r4_sample(c-SP_BOSS_CAST_END,
                SP_BOSS_LASER_TELL_BEGIN-SP_BOSS_CAST_END,52u,8u);
    } else if(c>=265u){
        /* One slow idle cycle ends at 31, then the next 24-tick tell begins
         * at 32. Do not charge twice across the phrase boundary. */
        p.frame=sp_huishi_r4_sample(c-265u,SP_BOSS_PATTERN_TICKS-265u,0u,32u);
    }
    /* Ordinary hit flashes do not reset/cancel the attack animation clock. */
    return p;
}
#endif
