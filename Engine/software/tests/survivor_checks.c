#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "survivor.h"
enum { CX=SV_WIDTH/2, CY=SV_HEIGHT/2 };
static sv_game_t g;
static engine_instance_t instances[SV_INSTANCES];
static sv_metrics_t metrics;
static uint32_t workspace[SV_WORKSPACE_BYTES/4u];
static void timing_checks(void) {
    /* Sub-tick polls and irregular long frames must preserve elapsed time,
     * including fractions that do not individually reach one Q8 unit. */
    const uint32_t hz=200000000u,spans[]={1,63,1333333,3333334,10000000,400000000};
    uint32_t remainder=0;uint64_t elapsed=0,duration=0;
    for(unsigned i=0;i<600;i++) {
        uint32_t span=spans[i%6];elapsed+=span;duration+=sv_elapsed(span,hz,&remainder);
        assert(duration==elapsed*(SV_HZ*SV_Q)/hz && remainder<hz);
    }
    /* Unsigned subtraction preserves a single timer wrap. The conversion
     * also accepts the full 64-bit timer used for extended stalls. */
    uint32_t old=UINT32_MAX-1000000u,current=old+3333334u;
    remainder=0;assert(sv_elapsed((uint32_t)(current-old),hz,&remainder)==SV_Q);
    remainder=0;assert(sv_elapsed(6000000000ull,hz,&remainder)==30u*SV_HZ*SV_Q);
}
static void blank(void) {
    sv_init(&g,7);memset(g.enemy,0,sizeof(g.enemy));g.enemies=0;g.target_enemies=0;
    /* Isolate geometry/projectile fixtures from unrelated automatic casts. */
    g.fire_cd=g.melee_cd=g.wave_cd=UINT16_MAX;
}
static void enemy(unsigned i,int x,int y,unsigned hp) {
    assert(x>=-12 && x<=(int)SV_WIDTH+12 && y>=-12 && y<=(int)SV_HEIGHT+12);
    g.enemy[i]=(sv_enemy_t){.x=x*SV_Q,.y=y*SV_Q,.old_x=x*SV_Q,.old_y=y*SV_Q,.hp=(uint16_t)hp,.alive=1};g.enemies++;
    if(g.target_enemies<=i) g.target_enemies=(uint16_t)(i+1);
}
static int outside(const sv_enemy_t *e) {
    return e->x<=-12*SV_Q || e->x>=((int)SV_WIDTH+12)*SV_Q ||
           e->y<=-12*SV_Q || e->y>=((int)SV_HEIGHT+12)*SV_Q;
}
static void assert_separated(void) {
    for(unsigned i=0;i<g.target_enemies;i++) if(g.enemy[i].alive)
        for(unsigned j=0;j<i;j++) if(g.enemy[j].alive) {
            int64_t x=g.enemy[i].x-g.enemy[j].x,y=g.enemy[i].y-g.enemy[j].y;
            assert(x*x+y*y>=(int64_t)(22*SV_Q)*(22*SV_Q));
        }
}
static void assert_population_and_scene(void) {
    /* Independently enumerate every slot, including those beyond the current
     * target, instead of trusting the optimized traversal's live count. */
    unsigned alive=0;
    int count=sv_scene(&g,&metrics,instances,SV_INSTANCES);assert(count>=0);
    for(unsigned i=0;i<SV_ENEMIES;i++) if(g.enemy[i].alive) {
        const sv_enemy_t *e=&g.enemy[i];assert(i<g.target_enemies);
        assert(alive<(unsigned)count);
        assert(instances[alive].x==e->x/SV_Q-12 && instances[alive].y==e->y/SV_Q-12);
        assert(instances[alive].asset==(e->flash ? SV_FLASH : e->hp>3 ? SV_HEAVY : SV_ENEMY));
        assert(instances[alive].draw_order==alive);alive++;
    }
    assert(alive==g.enemies);
    assert(alive<(unsigned)count && instances[alive].asset!=SV_ENEMY && instances[alive].asset!=SV_HEAVY && instances[alive].asset!=SV_FLASH);
}
static void sparse_population_checks(void) {
    /* A count of three is not an upper slot index. The highest slot must be
     * exported, moved, and considered when choosing the nearest enemy. */
    blank();enemy(7,200,200,5);enemy(2048,(CX+260),CY+240,5);enemy(4095,(CX-80),CY,5);
    assert(g.enemies==3 && g.target_enemies==SV_ENEMIES);assert_population_and_scene();
    int32_t high_x=g.enemy[4095].x;
    g.fire_cd=0;sv_step(&g,0,0,SV_Q);
    assert(g.enemy[4095].x>high_x && g.shots_fired==1 && g.shot[0].vx<0);
    assert_population_and_scene();assert_separated();
    /* The high-numbered body must also enter the collision grid: omitting it
     * lets slot zero move straight into its occupied circle. */
    blank();enemy(0,300,CY,3);enemy(512,(CX+260),CY+240,5);enemy(4095,322,CY,5);
    sv_step(&g,0,0,SV_Q);assert_separated();assert_population_and_scene();
    assert(g.enemy[0].y!=CY*SV_Q || g.enemy[0].x==300*SV_Q);
    /* Killing one early slot cannot truncate a later kill. After both are
     * removed, fire must find the surviving middle slot across the holes;
     * replacements then fill low free slots at the perimeter. */
    blank();enemy(7,(CX+42),CY,1);enemy(2048,(CX+260),CY+240,5);enemy(4095,(CX+56),CY+30,1);
    g.fire_cd=g.melee_cd=0;sv_step(&g,0,0,0);
    assert(g.kills==2 && !g.enemy[4095].alive && g.enemy[2048].alive);
    assert(g.shots_fired==1 && g.shot[0].vx>0 && g.shot[0].vy>0);
    assert(g.enemy[0].alive && outside(&g.enemy[0]));
    assert_population_and_scene();assert_separated();
    /* Shrinking removes high slots before rebuilding the count and grid.
     * Regrowing cannot revive stale high-slot entries or skip new bodies. */
    sv_set_population(&g,10);
    assert(g.target_enemies==10 && g.enemies==10 && !g.enemy[2048].alive && !g.enemy[4095].alive);
    assert_population_and_scene();assert_separated();
    sv_set_population(&g,0);assert(!g.enemies);assert_population_and_scene();
    sv_set_population(&g,SV_ENEMIES);
    assert(g.enemies>0 && g.enemies<SV_ENEMIES && !g.enemy[4095].alive);
    enemy(4095,CX,CY+40,5);assert_population_and_scene();
    int32_t high_y=g.enemy[4095].y;
    sv_step(&g,0,0,SV_Q);assert(g.enemy[4095].y<high_y);assert_population_and_scene();
    sv_set_population(&g,4095);assert(!g.enemy[4095].alive);assert_population_and_scene();assert_separated();
}
static void duration_checks(void) {
    const uint32_t pieces[]={1,63,192,257,1024,512,4096};
    blank();g.x=200*SV_Q;g.melee_cd=24*SV_Q;g.wave_cd=150*SV_Q;g.invincible=45*SV_Q;
    uint32_t remaining=30*SV_Q;
    for(unsigned i=0;remaining;i++) {
        uint32_t dt=pieces[i%7];if(dt>remaining) dt=remaining;
        sv_step(&g,SV_RIGHT,0,dt);remaining-=dt;
    }
    assert(g.tick==30 && !g.time_fraction && g.x==320*SV_Q);
    assert(g.melee_cd==18*SV_Q && g.wave_cd==120*SV_Q && g.invincible==15*SV_Q);
    /* A half tick survives pause/resume; paused wall time is never charged. */
    sv_step(&g,0,0,SV_Q/2);uint32_t tick=g.tick;int32_t x=g.x;
    sv_step(&g,SV_RIGHT,SV_PAUSE,120*SV_Q);
    sv_step(&g,SV_RIGHT,0,120*SV_Q);
    sv_step(&g,SV_RIGHT,SV_PAUSE,120*SV_Q);
    assert(!g.paused && g.tick==tick && g.time_fraction==SV_Q/2 && g.x==x);
    sv_step(&g,0,0,SV_Q/2);assert(g.tick==tick+1 && !g.time_fraction);
    /* A projectile crosses a body even when both frame endpoints miss it.
     * Repeat with fractional and extended intervals, including life expiry
     * inside an interval, and require exactly one damage event. */
    const uint32_t intervals[]={SV_Q/2,SV_Q,2*SV_Q,3*SV_Q,6*SV_Q,12*SV_Q};
    for(unsigned c=0;c<6;c++) {
        blank();enemy(0,(CX+60),CY,5);
        g.shot[0]=(sv_shot_t){.x=(CX-40)*SV_Q,.y=CY*SV_Q,.vx=12*SV_Q,.life=10*SV_Q};g.shots=1;
        for(uint32_t elapsed=0;elapsed<12*SV_Q;elapsed+=intervals[c]) sv_step(&g,0,0,intervals[c]);
        assert(g.enemy[0].hp==4 && g.shots==0 && g.kills==0);assert_separated();
    }
    /* Continuous fire schedules all due shots within a long step. Starting
     * fire at time zero makes the 0,9,18,27,36-tick schedule unambiguous. */
    for(unsigned c=0;c<2;c++) {
        blank();g.x=200*SV_Q;enemy(0,(SV_WIDTH-180),CY,500);g.fire_cd=0;sv_step(&g,0,0,0);
        for(unsigned i=0;i<(c ? 1u : 36u);i++) sv_step(&g,0,0,c ? 36*SV_Q : SV_Q);
        assert(g.shots_fired==5 && g.fire_cd==9*SV_Q && g.tick==36);
    }
    /* A long move must not tunnel through a dense row of touching bodies. */
    blank();enemy(0,300,CY,3);enemy(1,322,CY,5);enemy(2,322,CY+22,5);
    for(unsigned i=0;i<6;i++) { sv_step(&g,0,0,8*SV_Q);assert_separated(); }
}
static void automatic_attack_checks(void) {
    /* Six seconds of zero input: the absolute schedules are independent of
     * update rate, including sub-ticks and a single multi-cooldown stall. */
    const uint32_t intervals[]={SV_Q/2,SV_Q,7*SV_Q,360*SV_Q};
    for(unsigned c=0;c<4;c++) {
        blank();enemy(0,SV_WIDTH-80,CY,500);g.fire_cd=g.melee_cd=g.wave_cd=0;
        uint32_t remaining=360*SV_Q;
        while(remaining) {
            uint32_t dt=remaining<intervals[c] ? remaining : intervals[c];
            sv_step(&g,0,0,dt);remaining-=dt;
        }
        assert(g.shots_fired==41 && g.melee_casts==16 && g.wave_casts==3);
        assert(g.fire_cd==9*SV_Q && g.melee_cd==24*SV_Q && g.wave_cd==90*SV_Q);
        uint32_t casts=g.melee_casts,waves=g.wave_casts,shots=g.shots_fired,tick=g.tick;
        uint16_t fire_cd=g.fire_cd,melee_cd=g.melee_cd,wave_cd=g.wave_cd;
        sv_step(&g,0,SV_PAUSE,360*SV_Q);sv_step(&g,0,0,360*SV_Q);
        sv_step(&g,0,SV_PAUSE,360*SV_Q);
        assert(g.tick==tick && g.shots_fired==shots && g.melee_casts==casts && g.wave_casts==waves);
        assert(g.fire_cd==fire_cd && g.melee_cd==melee_cd && g.wave_cd==wave_cd);
    }
    /* Empty arenas never emit untargeted shots. A later target is acquired
     * immediately without a button press; dead players never auto-cast. */
    blank();g.fire_cd=g.melee_cd=g.wave_cd=0;sv_step(&g,0,0,12*SV_Q);
    assert(!g.shots_fired && !g.fire_cd && g.melee_casts==1 && g.wave_casts==1);
    enemy(0,(CX-80),CY,500);sv_step(&g,0,0,SV_Q);
    assert(g.shots_fired==1 && g.shot[0].vx<0);
    g.dead=1;g.fire_cd=g.melee_cd=g.wave_cd=0;
    sv_step(&g,0,0,360*SV_Q);
    assert(g.shots_fired==1 && g.melee_casts==1 && g.wave_casts==1);
    /* Casts begin partway through a slow frame: only their own active
     * interval hits, even when the entire wave ends before the next frame. */
    blank();enemy(0,(CX+42),CY,100);g.melee_cd=10*SV_Q;
    sv_step(&g,0,0,40*SV_Q);
    assert(g.melee_casts==2 && g.enemy[0].hp==96 && g.melee_left==3*SV_Q);
    blank();enemy(0,(CX+260),CY,10);g.wave_cd=10*SV_Q;
    sv_step(&g,0,0,40*SV_Q);
    assert(g.wave_casts==1 && g.enemy[0].hp==7 && !g.wave_active && g.wave_cd==120*SV_Q);
}
static void collision_checks(void) {
    /* Initial and added enemies start fully outside, on all four sides.
     * A full entrance waits for movement, never filling an interior vacancy. */
    sv_init(&g,7);sv_set_population(&g,4096);
    assert(g.enemies>0 && g.enemies<g.target_enemies && g.target_enemies==SV_ENEMIES);
    unsigned sides=0,initial=g.enemies;uint8_t previous_alive[SV_ENEMIES];
    for(unsigned i=0;i<g.target_enemies;i++) if(g.enemy[i].alive) {
        const sv_enemy_t *e=&g.enemy[i];assert(outside(e));
        sides|=(e->x<0 ? 1u : 0u)|(e->x>(int32_t)SV_WIDTH*SV_Q ? 2u : 0u)|
               (e->y<0 ? 4u : 0u)|(e->y>(int32_t)SV_HEIGHT*SV_Q ? 8u : 0u);
    }
    assert(sides==15);assert_separated();
    sv_scene(&g,&metrics,instances,SV_INSTANCES);
    for(unsigned i=0;i<g.enemies;i++) assert(instances[i].x+24<=0 || instances[i].x>=(int)SV_WIDTH ||
                                            instances[i].y+24<=0 || instances[i].y>=(int)SV_HEIGHT);
    for(unsigned t=0;t<120;t++) {
        for(unsigned i=0;i<g.target_enemies;i++) previous_alive[i]=g.enemy[i].alive;
        sv_step(&g,0,0,SV_Q);
        for(unsigned i=0;i<g.target_enemies;i++) if(g.enemy[i].alive && !previous_alive[i]) assert(outside(&g.enemy[i]));
    }
    unsigned visible=0;
    for(unsigned i=0;i<g.target_enemies;i++) if(g.enemy[i].alive && !outside(&g.enemy[i])) visible++;
    assert(visible && g.enemies>initial && g.target_enemies==SV_ENEMIES);
    assert_separated();
    /* A blocked passing side must not hide the open side of a touching pair. */
    for(int side=-1;side<=1;side+=2) for(int wall=-1;wall<=1;wall+=2) {
        blank();enemy(0,300,CY,3);enemy(1,322,CY,5);enemy(2,300,CY+wall*22,5);
        g.enemy[0].turn=(int8_t)side;sv_step(&g,0,0,SV_Q);
        assert(g.enemy[0].y!=CY*SV_Q);assert_separated();
        int64_t sx=g.enemy[0].x-g.x,sy=g.enemy[0].y-g.y,initial=sx*sx+sy*sy;
        for(unsigned t=0;t<60;t++) {
            int64_t x,y;
            sv_step(&g,0,0,SV_Q);x=g.enemy[0].x-g.x;y=g.enemy[0].y-g.y;
            assert_separated();
            if(t==59) assert(x*x+y*y<initial);
        }
    }
    /* A touching pair outside the left edge enters without teleporting. */
    blank();enemy(0,-12,CY,5);enemy(1,-12,CY+22,5);
    sv_step(&g,0,0,SV_Q);assert(g.enemy[0].x<0 && g.enemy[1].x<0);
    for(unsigned t=0;t<120;t++) sv_step(&g,0,0,SV_Q);
    assert(g.enemy[0].x>30*SV_Q && g.enemy[1].x>30*SV_Q);assert_separated();
    /* A tangent pointing outside the top wall must not report success for
     * zero movement: try the free inward tangent instead. */
    blank();g.y=-12*SV_Q;enemy(0,-12,-12,5);enemy(1,10,-12,5);
    sv_step(&g,0,0,SV_Q);assert(g.enemy[0].y>-12*SV_Q);assert_separated();
    /* Opposing pursuit cannot move two enemies through each other. */
    blank();enemy(0,(CX-11),CY,5);enemy(1,(CX+11),CY,5);
    for(unsigned t=0;t<30;t++) sv_step(&g,0,0,SV_Q);
    assert_separated();assert(g.x==CX*SV_Q && g.hp==100);
    /* Cross-cell contact and knockback obey the same occupied-space rule. */
    blank();enemy(0,(CX+35),CY,5);enemy(1,(CX+57),CY,5);g.wave_cd=0;sv_step(&g,0,0,SV_Q);
    for(unsigned t=0;t<15;t++) { sv_step(&g,SV_LEFT,0,SV_Q);assert_separated(); }
    /* Player remains unrestricted inside enemy bodies. */
    blank();enemy(0,CX,CY,5);enemy(1,(CX+22),CY,5);sv_step(&g,SV_RIGHT,0,SV_Q);
    assert(g.x==(CX+4)*SV_Q && g.hp==100);assert_separated();
    /* Edge-crossing shots still hit approaching bodies in the outer cells,
     * including above the HUD, before being discarded outside the screen. */
    const int edge[4][2]={{-12,CY},{(SV_WIDTH+12),CY},{CX,-12},{CX,(SV_HEIGHT+12)}};
    const int shot[4][4]={{16,CY,-12,0},{(SV_WIDTH-16),CY,12,0},{CX,16,0,-12},{CX,(SV_HEIGHT-16),0,12}};
    for(unsigned side=0;side<4;side++) {
        blank();enemy(0,edge[side][0],edge[side][1],1);
        g.shot[0]=(sv_shot_t){.x=shot[side][0]*SV_Q,.y=shot[side][1]*SV_Q,
                            .vx=shot[side][2]*SV_Q,.vy=shot[side][3]*SV_Q,.life=2*SV_Q};g.shots=1;
        for(unsigned t=0;t<2 && !g.kills;t++) sv_step(&g,0,0,SV_Q);
        assert(g.kills==1 && g.enemies==1 && outside(&g.enemy[0]));assert_separated();
    }
}
int main(void) {
    sv_use_workspace(workspace);
    timing_checks();
    sparse_population_checks();
    duration_checks();
    automatic_attack_checks();
    collision_checks();
    /* The player faces right while the nearest enemy is behind them. */
    blank();enemy(0,(CX-80),CY,5);enemy(1,(CX+210),CY,5);g.fire_cd=0;sv_step(&g,0,0,SV_Q);
    assert(g.shots_fired==1 && g.shot[0].vx<0 && g.facing==0);
    /* Crossing in the middle of a step must hit despite separate endpoints. */
    assert(sv_contact(-20,0,20,0,3));assert(!sv_contact(-20,10,20,10,3));
    assert(sv_contact(0,-20,0,20,3));
    blank();enemy(0,(CX+42),CY,5);g.melee_cd=0;sv_step(&g,0,0,SV_Q);
    assert(g.enemy[0].hp==3 && g.melee_casts==1);
    for(unsigned i=0;i<5;i++) sv_step(&g,0,0,SV_Q);
    assert(g.enemy[0].hp==3 && g.melee_casts==1);
    blank();enemy(0,(CX+40),CY,5);g.wave_cd=0;sv_step(&g,0,0,SV_Q);
    for(unsigned i=0;i<6;i++) sv_step(&g,SV_LEFT,0,SV_Q);
    assert(g.facing==4 && g.wave_dir==0 && g.enemy[0].hp==2 && g.wave_casts==1);
    uint32_t tick=g.tick;sv_step(&g,0,SV_PAUSE,SV_Q);sv_step(&g,SV_RIGHT,0,SV_Q);
    assert(g.paused && g.tick==tick);sv_step(&g,0,SV_PAUSE,SV_Q);assert(g.tick==tick);
    sv_step(&g,0,0,SV_Q);assert(g.tick==tick+1);
    sv_step(&g,0,SV_RESTART,SV_Q);assert(!g.paused && g.hp==100 && g.kills==0 && g.shots_fired==0);
    for(unsigned i=0;i<1200;i++) {
        unsigned movement=(i/120u)%4u;uint32_t directions[4]={SV_RIGHT,SV_DOWN,SV_LEFT,SV_UP};
        sv_step(&g,directions[movement],0,SV_Q);
        assert(g.enemies<=SV_ENEMIES && g.shots<=SV_SHOTS);
        int count=sv_scene(&g,&metrics,instances,SV_INSTANCES);assert(count>=0 && count<=(int)SV_INSTANCES);
    }
    blank();enemy(0,CX,CY,1);g.fire_cd=0;sv_step(&g,0,0,SV_Q);
    assert(g.god_mode && g.hp==100 && !g.dead && g.contacts && g.kills==1 && g.enemies==1);
    assert(outside(&g.enemy[0]));
    sv_set_population(&g,4096);assert(g.enemies>0 && g.enemies<SV_ENEMIES && g.target_enemies==SV_ENEMIES);
    assert(sv_scene(&g,&metrics,instances,SV_INSTANCES)<=(int)SV_INSTANCES);
    sv_set_population(&g,64);assert(g.enemies==64);
    sv_set_population(&g,0);assert(!g.enemies && !g.target_enemies);
    static unsigned char pixels[SV_TEXTURE_BYTES];static engine_asset_t assets[SV_ASSETS];
    assert(sv_assets_init(assets,pixels,0x800000,SV_TEXTURE_BYTES)>0);
    /* This retained prototype has no current board runtime. The production
     * Starport serial contract is covered separately by check_gamepad.py. */
    printf("SURVIVOR_CHECK_PASS elapsed_remainder sparse_slots variable_duration swept_projectiles automatic_attacks fire_schedule pause_resume timer_wrap offscreen_spawn gradual_entry enemy_separation attacks god_mode population refill HUD; state_bytes=%zu\n",sizeof(g));
    return 0;
}
