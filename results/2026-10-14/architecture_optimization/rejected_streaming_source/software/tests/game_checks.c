#include <assert.h>
#include <stdio.h>
#include "game.h"
#include "game_scene.h"

static game_t g;
static engine_asset_t assets[GAME_ASSET_COUNT];
static unsigned char pixels[GAME_TEXTURE_CAPACITY];
static engine_instance_t instances[GAME_INSTANCE_CAPACITY];
static void quiet(void) { game_init(&g,123); g.boss_wait=1000; }
static uint32_t enemy(int x,int y,int vx,int vy,int behavior) {
    return game_spawn(&g,x*GAME_Q,y*GAME_Q,vx*GAME_Q,vy*GAME_Q,200,GAME_ENEMY,0,behavior);
}
static void invariant(void) {
    unsigned seen[GAME_CAPACITY]={0};
    assert(g.count+g.free_count==GAME_CAPACITY);
    for (unsigned i=0;i<g.count;i++) {
        unsigned slot=g.active[i]; assert(slot<GAME_CAPACITY && !seen[slot]++);
        assert(g.bullets[slot].alive && g.bullets[slot].position==i);
    }
    for (unsigned i=0;i<g.free_count;i++) {
        unsigned slot=g.free_slots[i]; assert(slot<GAME_CAPACITY && !seen[slot]++);
        assert(!g.bullets[slot].alive);
    }
}
/* Wide-arithmetic oracle retains the original sweep calculation. */
static int sweep_within(int64_t x,int64_t y,int64_t vx,int64_t vy,
                        int64_t dot,int64_t length,uint32_t radius) {
    int64_t rr=(int64_t)radius*radius;
    if(!length || dot>=0) return x*x+y*y<=rr;
    if(-dot>=length) return (x+vx)*(x+vx)+(y+vy)*(y+vy)<=rr;
    int64_t cross=x*vy-y*vx;
    return cross*cross<=rr*length;
}
static unsigned sweep_oracle(int32_t x,int32_t y,int32_t nx,int32_t ny,uint32_t hit,uint32_t graze) {
    int32_t r=(int32_t)graze;
    if((x>r && nx>r) || (x<-r && nx<-r) || (y>r && ny>r) || (y<-r && ny<-r)) return 0;
    int64_t vx=(int64_t)nx-x,vy=(int64_t)ny-y;
    int64_t dot=(int64_t)x*vx+(int64_t)y*vy,length=vx*vx+vy*vy;
    return (unsigned)sweep_within(x,y,vx,vy,dot,length,hit) |
           ((unsigned)sweep_within(x,y,vx,vy,dot,length,graze)<<1);
}
static uint32_t test_random(uint32_t *state) {
    uint32_t x=*state; x^=x<<13; x^=x>>17; x^=x<<5; return *state=x;
}
static void sweep_equivalence(void) {
    uint32_t rng=0x6149a723u;
    for(unsigned i=0;i<1000000;i++) {
        int32_t range=(i%3==0 ? 1536 : 102)*GAME_Q;
        int32_t x=(int32_t)(test_random(&rng)%(2u*(uint32_t)range+1u))-range;
        int32_t y=(int32_t)(test_random(&rng)%(2u*(uint32_t)range+1u))-range;
        int32_t vx=(int32_t)(test_random(&rng)%(140*GAME_Q+1))-70*GAME_Q;
        int32_t vy=(int32_t)(test_random(&rng)%(140*GAME_Q+1))-70*GAME_Q;
        uint32_t hit=test_random(&rng)%(32*GAME_Q+1),graze=test_random(&rng)%(32*GAME_Q+1);
        if(i%17==0) vx=vy=0;
        assert(game_sweep(x,y,x+vx,y+vy,hit,graze)==sweep_oracle(x,y,x+vx,y+vy,hit,graze));
    }
    for(int r=0;r<=32*GAME_Q;r++) for(int offset=-1;offset<=1;offset++) {
        int y=r+offset;
        assert(game_sweep(-35*GAME_Q,y,35*GAME_Q,y,(unsigned)r,(unsigned)r)==
               sweep_oracle(-35*GAME_Q,y,35*GAME_Q,y,(unsigned)r,(unsigned)r));
    }
    puts("SWEEP_EQUIVALENCE_PASS random=1000000 tangent=24579 exact_integer=PASS");
}
int main(void) {
    sweep_equivalence();
    quiet();
    uint32_t first=enemy(100,100,0,0,0), middle=enemy(110,100,0,0,0), last=enemy(120,100,0,0,0);
    assert(game_remove(&g,middle)); invariant();
    assert(game_resolve(&g,last) && game_resolve(&g,first));
    uint32_t reuse=enemy(130,100,0,0,0);
    assert((reuse&GAME_SLOT_MASK)==(middle&GAME_SLOT_MASK) && reuse!=middle && !game_resolve(&g,middle));
    while (g.free_count) assert(enemy(100,100,0,0,0)!=GAME_INVALID_HANDLE);
    assert(g.count==2048);
    uint32_t high=(g.bullets[2047].generation<<GAME_SLOT_BITS)|2047u;
    assert(game_resolve(&g,high)==&g.bullets[2047]);
    assert(game_resolve(&g,high)!=game_resolve(&g,first));
    assert(enemy(100,100,0,0,0)==GAME_INVALID_HANDLE && g.dropped==1); invariant();
    while (g.count) assert(game_remove(&g,(g.bullets[g.active[0]].generation<<GAME_SLOT_BITS)|g.active[0]));
    invariant();
    assert(!game_resolve(&g,high) && !game_resolve(&g,GAME_INVALID_HANDLE));

    /* A 64 px bullet crosses the player while both endpoints miss. */
    quiet(); enemy(448,576,64,0,0); game_step(&g,0,0,0);
    assert(g.lives==2 && g.hits==1 && g.count==0);
    enemy(448,576,64,0,0); game_step(&g,0,0,0);
    assert(g.lives==2 && g.hits==1);
    /* Player motion is also part of the relative sweep. */
    quiet(); enemy(491,576,0,0,0); game_step(&g,GAME_RIGHT,0,0); assert(g.hits==1);
    quiet(); uint32_t graze=enemy(498,576,0,0,0);
    for (unsigned i=0;i<10;i++) game_step(&g,0,0,0);
    assert(g.grazes==1 && g.lives==3 && game_resolve(&g,graze)->grazed);
    assert(game_sweep(-32*GAME_Q,7*GAME_Q,32*GAME_Q,7*GAME_Q,7*GAME_Q,24*GAME_Q)==3);
    assert(game_sweep(-32*GAME_Q,7*GAME_Q+1,32*GAME_Q,7*GAME_Q+1,7*GAME_Q,24*GAME_Q)==2);
    assert(!game_sweep(1000000,1000000,1010000,1010000,7*GAME_Q,24*GAME_Q));

    quiet(); uint32_t returning=enemy(-31,100,-1,0,GAME_RETURN);
    for (unsigned i=0;i<65;i++) game_step(&g,0,0,0);
    assert(game_resolve(&g,returning) && game_resolve(&g,returning)->x>-31*GAME_Q);
    assert(game_assets_init(assets,pixels,0x100000,sizeof(pixels),1)>0);
    uint32_t before=game_hash(&g);
    assert(game_export(&g,assets,instances,GAME_INSTANCE_CAPACITY,1, 0)>0);
    assert(game_hash(&g)==before); /* render culling cannot retire a bullet */
    for (unsigned i=65;i<200;i++) game_step(&g,0,0,0);
    assert(!game_resolve(&g,returning));

    quiet(); int32_t x=g.player_x;
    game_step(&g,GAME_LEFT|GAME_RIGHT,0,0); assert(g.player_x==x);
    game_step(&g,GAME_RIGHT|GAME_SLOW,0,0); assert(g.player_x==x+2*GAME_Q);
    game_step(&g,GAME_PAUSE,0,0); uint32_t tick=g.logic_tick;
    for (unsigned i=0;i<8;i++) game_step(&g,GAME_PAUSE|GAME_SKILL,0,0);
    assert(g.paused && g.logic_tick==tick && g.skills==3);
    game_step(&g,GAME_SKILL,0,0); game_step(&g,GAME_SKILL|GAME_PAUSE,0,0);
    assert(!g.paused && g.skills==3); /* paused skill edge is consumed */
    game_step(&g,0,0,0); enemy(100,100,0,0,0);
    game_step(&g,GAME_SKILL,0,0); assert(g.skills==2 && g.count==0);
    game_step(&g,GAME_SKILL,0,0); assert(g.skills==2);
    g.lives=1; g.invincible=0; enemy(g.player_x/GAME_Q-32,g.player_y/GAME_Q,64,0,0);
    game_step(&g,0,0,0); assert(g.status==GAME_OVER && !g.lives);
    tick=g.logic_tick; game_step(&g,GAME_RIGHT,0,0); assert(g.logic_tick==tick);
    game_step(&g,GAME_RESTART,0,0); assert(g.lives==3 && g.logic_tick==0 && g.count==0);
    game_step(&g,GAME_RESTART,0,0); assert(g.logic_tick==1); /* no repeated reset */

    quiet(); g.boss_wait=0; g.boss_hp=1;
    assert(game_spawn(&g,480*GAME_Q,140*GAME_Q,0,-32*GAME_Q,10,GAME_SHOT,0,0)!=GAME_INVALID_HANDLE);
    game_step(&g,0,0,0); assert(g.kills==1 && !g.boss_hp && g.boss_wait==180);
    game_init(&g,123); game_step(&g,GAME_SHOOT,0,0);
    unsigned mask=0, shots=0;
    for (unsigned i=0;i<g.count;i++) {
        game_bullet_t *b=&g.bullets[g.active[i]];
        if (b->kind==GAME_ENEMY) mask|=1u<<b->pattern; else shots++;
    }
    assert(mask==15 && shots==1); invariant();

    /* Permanent invulnerability retains swept collision and grazing, survives
     * a restart, and never hides the player during a temporary skill effect. */
    quiet(); g.god_mode=1; g.bullet_density=400;
    for (unsigned i=0;i<500;i++) {
        enemy(g.player_x/GAME_Q-32,g.player_y/GAME_Q,64,0,0);
        game_step(&g,0,0,0);
    }
    assert(g.lives==3 && g.hits==0 && g.status==GAME_PLAYING); invariant();
    game_step(&g,GAME_RESTART,0,0);
    assert(g.god_mode && g.bullet_density==400 && g.lives==3 && g.count==0);
    game_step(&g,0,0,0);
    assert(g.count==100); /* Four original 25-bullet opening waves. */
    game_step(&g,GAME_SKILL,0,0);
    assert(g.skills==2 && !g.count && g.god_mode);
    int exported=game_export(&g,assets,instances,GAME_INSTANCE_CAPACITY,1, 0), players=0;
    for(int i=0;i<exported;i++) players+=instances[i].asset==GAME_ASSET_PLAYER;
    assert(players==1);
    for (unsigned density=100;density<=GAME_MAX_DENSITY;density*=2) {
        game_init(&g,123); g.god_mode=1; g.bullet_density=(uint16_t)density;
        for (unsigned i=0;i<1200;i++) { game_step(&g,0,0,0); invariant(); }
        assert(g.lives==3 && g.status==GAME_PLAYING);
    }
    game_timer_t timer;
    game_timer_init(&timer,UINT32_MAX-499999u,1000000);
    assert(game_timer_due(&timer,500000u,0)==60 && timer.late_steps==59);
    assert(!game_timer_due(&timer,1500000u,1));
    assert(game_timer_due(&timer,1516667u,0)==1);
    puts("GAME_CORE_PASS pool/reuse/full sweep/graze/invulnerability return/lifetime input/pause/restart shot/boss emitters clock");
    return 0;
}
