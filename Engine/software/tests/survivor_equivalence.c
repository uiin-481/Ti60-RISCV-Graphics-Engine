#include <stdio.h>
#include "survivor.h"
static sv_game_t game;
static engine_instance_t instances[SV_INSTANCES];
static sv_metrics_t metrics;
static uint32_t workspace[SV_WORKSPACE_BYTES/4u];
static uint32_t h;
static void word(uint32_t value) { for(unsigned i=0;i<4;i++) { h=(h^(value&255u))*16777619u;value>>=8; } }
#define H(field) word((uint32_t)(field))
static uint32_t state(void) {
    h=2166136261u;
    H(game.tick);H(game.rng);H(game.kills);H(game.shots_fired);H(game.melee_casts);H(game.wave_casts);
    H(game.x);H(game.y);H(game.wave_x);H(game.wave_y);H(game.hp);H(game.invincible);
    H(game.fire_cd);H(game.melee_cd);H(game.wave_cd);H(game.melee_left);H(game.wave_age);
    H(game.facing);H(game.melee_dir);H(game.wave_dir);H(game.paused);H(game.dead);H(game.wave_active);
    H(game.enemies);H(game.shots);H(game.target_enemies);H(game.spawn_cursor);H(game.god_mode);H(game.contacts);H(game.time_fraction);
    for(unsigned i=0;i<SV_ENEMIES;i++) {
        const sv_enemy_t *e=&game.enemy[i];H(e->x);H(e->y);H(e->old_x);H(e->old_y);
        H(e->vx);H(e->vy);H(e->melee_tag);H(e->wave_tag);H(e->hp);H(e->alive);H(e->flash);H(e->turn);
    }
    for(unsigned i=0;i<SV_SHOTS;i++) {
        const sv_shot_t *s=&game.shot[i];H(s->x);H(s->y);H(s->vx);H(s->vy);H(s->life);
    }
    return h;
}
int main(void) {
    sv_use_workspace(workspace);
    const unsigned populations[5]={64,128,256,512,4096};
    for(unsigned c=0;c<5;c++) {
        sv_init(&game,20261016u);sv_set_population(&game,populations[c]);
        for(unsigned t=0;t<120;t++) {
            const uint32_t directions[4]={SV_RIGHT,SV_DOWN,SV_LEFT,SV_UP};
            uint32_t held=SV_FIRE|directions[(t/30u)%4u];
            uint32_t pressed=(t%30u==0 ? SV_MELEE : 0)|(t%90u==0 ? SV_WAVE : 0);
            if(t==40 || t==43) pressed|=SV_PAUSE;
            if(t==70) sv_set_population(&game,0);
            if(t==74) sv_set_population(&game,populations[c]);
            sv_step(&game,held,pressed,SV_Q);uint32_t world=state();
            h=2166136261u;
            int count=sv_scene(&game,&metrics,instances,SV_INSTANCES);
            if(count<0) return 2;
            for(int i=0;i<count;i++) {
                H(instances[i].x);H(instances[i].y);H(instances[i].asset);H(instances[i].alpha);
                H(instances[i].flags);H(instances[i].draw_order);H(instances[i].object_handle);
            }
            printf("%u %u %08x %08x %d\n",populations[c],t,world,h,count);
        }
    }
    /* Cell borders, subpixel rounding and wave knockback in the same step.
     * The original all-enemy scan remains the independent reference. */
    for(unsigned c=0;c<128;c++) {
        sv_init(&game,20261016u+c);sv_set_population(&game,16);
        int32_t px=(64+(int)(c%((SV_WIDTH-128u)/64u+1u))*64)*SV_Q;
        int32_t py=(128+(int)(c%((SV_HEIGHT-224u)/64u+1u))*64)*SV_Q;
        game.x=px;game.y=py;game.wave_x=px;game.wave_y=py;
        game.wave_active=1;game.wave_casts=1;game.wave_dir=(uint8_t)(c%8u);
        for(unsigned i=0;i<16;i++) {
            sv_enemy_t *e=&game.enemy[i];
            e->x=px+((int)(i%4u)-2)*24*SV_Q+(int32_t)(c*37u%256u);
            e->y=py+(int)(i/4u)*24*SV_Q+(int32_t)(c*53u%256u);
            e->old_x=e->x;e->old_y=e->y;e->hp=5;
        }
        game.shots=4;
        for(unsigned i=0;i<4;i++) {
            sv_shot_t *s=&game.shot[i];
            s->x=px+((int)i-2)*14*SV_Q;s->y=py+((int)(c%5u)-2)*14*SV_Q;
            s->vx=(i&1u) ? 12*SV_Q : -12*SV_Q;s->vy=(i&2u) ? 4*SV_Q : -4*SV_Q;s->life=2*SV_Q;
        }
        const uint32_t durations[]={1,SV_Q/2,SV_Q,2*SV_Q,4*SV_Q,9*SV_Q,30*SV_Q,120*SV_Q};
        sv_step(&game,0,0,durations[c%8]);printf("EDGE %u %08x\n",c,state());
    }
    /* Exercise fractional expiry, repeated shots inside a long frame, and
     * moving targets over time spans larger than the nominal step. This is
     * an enumeration oracle, not a claim that different step sizes produce
     * identical crowd trajectories. */
    sv_init(&game,20261017u);sv_set_population(&game,256);
    for(unsigned t=0;t<120;t++) {
        const uint32_t durations[]={1,63,192,257,512,2048,4096};
        const uint32_t directions[]={SV_RIGHT,SV_DOWN,SV_LEFT,SV_UP};
        uint32_t held=SV_FIRE|directions[t/30u];
        uint32_t pressed=(t%30u==0 ? SV_MELEE : 0)|(t%50u==0 ? SV_WAVE : 0);
        if(t==40 || t==43) pressed|=SV_PAUSE;
        sv_step(&game,held,pressed,durations[t%7]);uint32_t world=state();
        h=2166136261u;int count=sv_scene(&game,&metrics,instances,SV_INSTANCES);
        if(count<0) return 2;
        for(int i=0;i<count;i++) {
            H(instances[i].x);H(instances[i].y);H(instances[i].asset);H(instances[i].alpha);
            H(instances[i].flags);H(instances[i].draw_order);H(instances[i].object_handle);
        }
        printf("VARIABLE %u %08x %08x %d\n",t,world,h,count);
    }
    return 0;
}
