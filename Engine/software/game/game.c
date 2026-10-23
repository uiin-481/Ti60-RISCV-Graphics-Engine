#include "game.h"

/* Quarter-wave sin table, angle = 0..255 turns; Q8. */
static const int16_t sine[65] = {
    0,6,13,19,25,31,38,44,50,56,62,68,74,80,86,92,
    98,104,109,115,121,126,132,137,142,147,152,157,162,167,172,177,
    181,185,190,194,198,202,206,209,213,216,220,223,226,229,231,234,
    237,239,241,243,245,247,248,250,251,252,253,254,255,255,256,256,256
};
static int32_t sin8(unsigned a) {
    a &= 255u;
    unsigned p=a&63u;
    int32_t s=sine[(a&64u) ? 64u-p : p];
    return (a&128u) ? -s : s;
}
static uint32_t random_next(game_t *g) {
    uint32_t x=g->rng;
    x^=x<<13; x^=x>>17; x^=x<<5;
    return g->rng=x;
}
void game_init(game_t *g, uint32_t seed) {
    /* Byte initialization also makes host dumps stable; game_hash hashes fields. */
    unsigned char *p=(unsigned char *)g;
    for (unsigned i=0;i<sizeof(*g);i++) p[i]=0;
    g->seed=seed; g->rng=seed ? seed : 1u;
    g->free_count=GAME_CAPACITY;
    for (unsigned i=0;i<GAME_CAPACITY;i++) g->free_slots[i]=GAME_CAPACITY-1-i;
    g->player_x=GAME_WIDTH/2*GAME_Q; g->player_y=GAME_HEIGHT*4/5*GAME_Q;
    g->lives=3; g->skills=3; g->boss_hp=40;
    g->bullet_density=100;
}
uint32_t game_spawn(game_t *g, int32_t x, int32_t y, int32_t vx, int32_t vy,
                    uint16_t life, uint8_t kind, uint8_t pattern, uint8_t behavior) {
    /* Explicit supported domain bounds all future collision intermediates. */
    if (!life || kind>GAME_SHOT || pattern>GAME_SPIRAL || behavior>GAME_RETURN ||
        x < -256*GAME_Q || x > (GAME_WIDTH+256)*GAME_Q ||
        y < -256*GAME_Q || y > (GAME_HEIGHT+256)*GAME_Q ||
        vx < -GAME_MAX_SPEED || vx > GAME_MAX_SPEED || vy < -GAME_MAX_SPEED || vy > GAME_MAX_SPEED)
        return GAME_INVALID_HANDLE;
    if (!g->free_count) { g->dropped++; return GAME_INVALID_HANDLE; }
    unsigned slot=g->free_slots[--g->free_count];
    unsigned position=g->count++;
    game_bullet_t *b=&g->bullets[position];
    /* Reserve the all-ones generation so UINT32_MAX is never a live handle. */
    uint32_t generation=((g->slot_state[slot]>>GAME_SLOT_BITS)+1u)%GAME_GENERATION_LIMIT;
    b->x=x; b->y=y; b->vx=vx; b->vy=vy; b->life=life; b->age=0;
    b->kind=kind; b->pattern=pattern; b->behavior=behavior; b->grazed=0;
    uint32_t handle=(generation<<GAME_SLOT_BITS)|slot;
    g->slot_state[slot]=(generation<<GAME_SLOT_BITS)|position;
    g->active[position]=handle; g->spawned++;
    return handle;
}
const game_bullet_t *game_resolve(const game_t *g, uint32_t h) {
    unsigned position=g->slot_state[h&GAME_SLOT_MASK]&GAME_SLOT_MASK;
    return position<g->count && g->active[position]==h
        ? &g->bullets[position] : 0;
}
static void remove_at(game_t *g, unsigned position) {
    unsigned slot=g->active[position]&GAME_SLOT_MASK;
    unsigned last=--g->count;
    if (position!=last) {
        unsigned moved=g->active[last];
        g->bullets[position]=g->bullets[last];
        g->active[position]=moved;
        g->slot_state[moved&GAME_SLOT_MASK]=(moved&~GAME_SLOT_MASK)|position;
    }
    /* The old slot no longer matches an active handle at its stored position. */
    g->free_slots[g->free_count++]=slot;
}
int game_remove(game_t *g, uint32_t h) {
    if (!game_resolve(g,h)) return 0;
    remove_at(g,g->slot_state[h&GAME_SLOT_MASK]&GAME_SLOT_MASK); return 1;
}
unsigned game_sweep_contact(int32_t x0, int32_t y0, int32_t x1, int32_t y1,
                    uint32_t hit, uint32_t graze) {
    /* The supported sweep moves <=70 px/axis with radius <=32 px.
     * After bounding rejection, |endpoints| <=102*256, |velocity| <=70*256.
     * Distances, dot and cross therefore fit signed 32 bits. Only the squared
     * cross and radius^2*length^2 need 64 bits; compute the shared geometry once. */
    int32_t vx=x1-x0, vy=y1-y0;
    int32_t dot=x0*vx+y0*vy, length2=vx*vx+vy*vy;
    uint32_t hh=hit*hit, gg=graze*graze;
    if(!length2 || dot>=0) {
        uint32_t distance=(uint32_t)(x0*x0+y0*y0);
        return (distance<=hh ? 1u : 0u) | (distance<=gg ? 2u : 0u);
    }
    if(-dot>=length2) {
        uint32_t distance=(uint32_t)(x1*x1+y1*y1);
        return (distance<=hh ? 1u : 0u) | (distance<=gg ? 2u : 0u);
    }
    int32_t cross=x0*vy-y0*vx;
    uint64_t distance=(uint64_t)((int64_t)cross*cross);
    return (distance<=(uint64_t)hh*(uint32_t)length2 ? 1u : 0u) |
           (distance<=(uint64_t)gg*(uint32_t)length2 ? 2u : 0u);
}
static void emit(game_t *g, unsigned pattern, unsigned angle, int32_t x, int32_t y, unsigned speed) {
    game_spawn(g,x*GAME_Q,y*GAME_Q,sin8(angle+64)*speed,sin8(angle)*speed,
               480,GAME_ENEMY,pattern,GAME_LINEAR);
}
static void emitters(game_t *g, uint32_t input) {
    uint32_t t=g->logic_tick;
    unsigned density=g->bullet_density;
    if (density<100) density=100;
    if (density>GAME_MAX_DENSITY) density=GAME_MAX_DENSITY;
    if (g->boss_wait) {
        if (!--g->boss_wait) g->boss_hp=40;
    } else {
        if (t%30u==0) for (unsigned j=0;j<density/100u;j++)
            emit(g,GAME_STRAIGHT,64,360+(int32_t)(random_next(g)%241u),96,4);
        if (t%60u==0) {
            unsigned count=7u*density/100u;
            for (unsigned j=0;j<count;j++) emit(g,GAME_FAN,40+j*48u/(count-1u),480,112,3);
        }
        if (t%90u==0) {
            unsigned phase=random_next(g)&255u;
            unsigned count=16u*density/100u;
            for (unsigned j=0;j<count;j++) emit(g,GAME_RING,phase+j*256u/count,480,160,2);
        }
        if (t%6u==0) {
            unsigned count=density/100u;
            for (unsigned j=0;j<count;j++) emit(g,GAME_SPIRAL,t*5u+j*256u/count,480,144,3);
        }
    }
    if (g->shot_cooldown) g->shot_cooldown--;
    if ((input&GAME_SHOOT) && !g->shot_cooldown) {
        game_spawn(g,g->player_x,g->player_y-16*GAME_Q,0,-12*GAME_Q,90,GAME_SHOT,0,GAME_LINEAR);
        g->shot_cooldown=6;
    }
}
static int32_t clamp(int32_t x, int32_t lo, int32_t hi) { return x<lo ? lo : x>hi ? hi : x; }
void game_step(game_t *g, uint32_t input, game_clock_fn clock, game_cost_t *cost) {
    game_step_events(g,input,input&~g->previous_input,clock,cost);
}
void game_step_events(game_t *g, uint32_t input, uint32_t edges, game_clock_fn clock, game_cost_t *cost) {
    uint32_t start=clock ? clock() : 0, spawn=0, collision=0;
    g->previous_input=input; g->input_tick++;
    if (edges&GAME_RESTART) {
        uint32_t seed=g->seed;
        uint16_t density=g->bullet_density;
        uint8_t god_mode=g->god_mode;
        game_init(g,seed); g->previous_input=input;
        g->bullet_density=density; g->god_mode=god_mode;
        goto finished;
    }
    if ((edges&GAME_PAUSE) && g->status==GAME_PLAYING) g->paused^=1;
    if (g->paused || g->status==GAME_OVER) goto finished;
    int32_t old_x=g->player_x, old_y=g->player_y;
    int dx=!!(input&GAME_RIGHT)-!!(input&GAME_LEFT), dy=!!(input&GAME_DOWN)-!!(input&GAME_UP);
    int32_t speed=(input&GAME_SLOW) ? 2*GAME_Q : 6*GAME_Q;
    if (dx && dy) speed=speed*181/256;
    g->player_x=clamp(old_x+dx*speed,16*GAME_Q,(GAME_WIDTH-16)*GAME_Q);
    g->player_y=clamp(old_y+dy*speed,16*GAME_Q,(GAME_HEIGHT-16)*GAME_Q);
    if (g->invincible) g->invincible--;
    if ((edges&GAME_SKILL) && g->skills) {
        g->skills--; g->invincible=120;
        for (unsigned i=0;i<g->count;) {
            if (g->bullets[i].kind==GAME_ENEMY) { remove_at(g,i); g->score+=10; }
            else i++;
        }
    }
    uint32_t measured=clock ? clock() : 0;
    emitters(g,input);
    if (clock) spawn=clock()-measured;
    measured=clock ? clock() : 0;
    /* Swept relative segments include player motion. A hit consumes that bullet,
     * grants invulnerability, and cannot decrement multiple lives in one tick. */
    for (unsigned i=0;i<g->count;) {
        game_bullet_t *b=&g->bullets[i];
        int32_t bx=b->x, by=b->y;
        uint16_t age=b->age, life=b->life;
        if (b->behavior==GAME_RETURN && age==30) { b->vx=-b->vx; b->vy=-b->vy; }
        b->x+=b->vx; b->y+=b->vy;
        int consumed=0;
        if (b->kind==GAME_ENEMY) {
            unsigned contact=game_sweep(bx-old_x,by-old_y,b->x-g->player_x,b->y-g->player_y,
                                         7*GAME_Q,24*GAME_Q);
            if ((contact&1u) && !g->invincible && !g->god_mode) {
                g->hits++; g->lives--; g->invincible=120; consumed=1;
                if (!g->lives) g->status=GAME_OVER;
            } else if ((contact&2u) && !(contact&1u) && !b->grazed) {
                b->grazed=1; g->grazes++; g->score+=10;
            }
        } else if (g->boss_hp && game_sweep(bx-480*GAME_Q,by-96*GAME_Q,
                                           b->x-480*GAME_Q,b->y-96*GAME_Q,31*GAME_Q,31*GAME_Q)) {
            consumed=1; g->score+=100;
            if (!--g->boss_hp) { g->kills++; g->score+=1000; g->boss_wait=180; }
        }
        int outside=b->x < -32*GAME_Q || b->x > (GAME_WIDTH+32)*GAME_Q ||
                    b->y < -32*GAME_Q || b->y > (GAME_HEIGHT+32)*GAME_Q;
        /* Return trajectories live until age/lifetime, or explicit domain exit.
         * They may be invisible beyond the ordinary 32 px retirement margin. */
        int domain=b->x < -256*GAME_Q || b->x > (GAME_WIDTH+256)*GAME_Q ||
                   b->y < -256*GAME_Q || b->y > (GAME_HEIGHT+256)*GAME_Q;
        int expired=!consumed && !--life;
        b->lifetime=(uint32_t)life | ((uint32_t)(uint16_t)(age+1u)<<16);
        if (consumed || expired || domain || (outside && b->behavior==GAME_LINEAR)) remove_at(g,i);
        else i++;
    }
    if (clock) collision=clock()-measured;
    g->logic_tick++;
finished:
    if (cost) { cost->spawn=spawn; cost->collision=collision; cost->total=clock ? clock()-start : 0; }
}
static uint32_t hash_word(uint32_t h, uint32_t x) {
    for (unsigned k=0;k<4;k++) { h=(h^(x&255u))*16777619u; x>>=8; }
    return h;
}
uint32_t game_hash(const game_t *g) {
    uint32_t h=2166136261u;
#define H(v) h=hash_word(h,(uint32_t)(v))
    H(g->seed); H(g->rng); H(g->input_tick); H(g->logic_tick); H(g->previous_input);
    H(g->score); H(g->grazes); H(g->spawned); H(g->dropped); H(g->hits); H(g->kills);
    H(g->player_x); H(g->player_y); H(g->count); H(g->free_count); H(g->invincible);
    H(g->shot_cooldown); H(g->boss_hp); H(g->boss_wait); H(g->lives); H(g->skills); H(g->paused); H(g->status);
    H(g->bullet_density); H(g->god_mode);
    for (unsigned i=0;i<GAME_CAPACITY;i++) {
        uint32_t state=g->slot_state[i];
        H(state>>GAME_SLOT_BITS); H(game_resolve(g,(state&~GAME_SLOT_MASK)|i)!=0);
    }
    for (unsigned i=0;i<g->free_count;i++) H(g->free_slots[i]);
    for (unsigned i=0;i<g->count;i++) {
        unsigned slot=g->active[i]&GAME_SLOT_MASK; const game_bullet_t *b=&g->bullets[i];
        H(slot); H(b->x); H(b->y); H(b->vx); H(b->vy); H(b->life); H(b->age);
        H(b->kind); H(b->pattern); H(b->behavior); H(b->grazed); H(i);
    }
#undef H
    return h;
}
void game_timer_init(game_timer_t *t, uint32_t now, uint32_t hz) {
    t->last=now; t->hz=hz; t->fraction=0; t->late_steps=0;
}
uint32_t game_timer_due(game_timer_t *t, uint32_t now, int paused) {
    uint32_t delta=now-t->last; t->last=now;
    if (paused) { t->fraction=0; return 0; }
    t->fraction+=(uint64_t)delta*GAME_HZ;
    uint32_t due=t->hz ? (uint32_t)(t->fraction/t->hz) : 0;
    if (t->hz) t->fraction%=t->hz;
    if (due>1) t->late_steps+=due-1;
    return due;
}
