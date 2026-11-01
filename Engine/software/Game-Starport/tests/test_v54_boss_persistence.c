/* V54 uses the production update path. White-box fixture setup disables
 * player offense to hold a requested Boss phase; lifetime cases remove the
 * Boss after emitting a bullet so only that projectile is being observed. */
#include <stdio.h>
#include <string.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"V54 persistence line %d: %s\n",__LINE__,#x); return 1; } } while (0)
#define Q(x) ((sp_fixed)((x)*SP_GAME_FIXED_ONE))
_Static_assert(SP_BOSS_BULLET_LIFETIME==300u,"board lifetime budget");
_Static_assert(SP_BOSS_BULLET_CAPACITY==768u,"board pool budget");
static SP_ALIGNAS_16 unsigned char persistence_memory[512u*1024u];
static SP_ALIGNAS_16 unsigned char persistence_saved[512u*1024u];

static sp_entity_slot *find_boss(sp_game *game)
{
    unsigned i;
    for(i=1u;i<SP_GAME_MAX_ENTITIES;++i)
        if(game->entities[i].alive && !game->entities[i].pending_destroy &&
           game->entities[i].view.kind==SP_ENTITY_BOSS) return &game->entities[i];
    return NULL;
}

static int fixture(sp_game **game)
{
    sp_game_config config; sp_input input={0}; unsigned i;
    sp_game_config_default(&config);
    config.infinite_map=1u; config.world_width=1024u; config.world_height=768u;
    config.gameplay_seed=54054u; config.visual_seed=540u;
    CHECK(sp_game_init(persistence_memory,sizeof(persistence_memory),&config,game)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(*game,&input)==SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(*game,true)==SP_GAME_OK);
    CHECK(sp_game_debug_boss_spawn(*game)==SP_GAME_OK);
    (*game)->fire_cooldown=UINT16_MAX;
    for(i=1u;i<SP_GAME_MAX_ENTITIES;++i)
        if((*game)->entities[i].alive &&
           ((*game)->entities[i].view.kind==SP_ENTITY_DRONE ||
            (*game)->entities[i].view.kind==SP_ENTITY_BOLT)) sp_mark_destroy(*game,&(*game)->entities[i]);
    sp_flush_destroyed(*game);
    CHECK(find_boss(*game)!=NULL);
    return 0;
}

static int step(sp_game *game, sp_game_snapshot *snapshot)
{
    sp_input input={0};
    CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,snapshot)==SP_GAME_OK);
    CHECK(snapshot->phase==SP_GAME_PHASE_RUNNING);
    CHECK(snapshot->boss_bullet_count<=SP_BOSS_BULLET_CAPACITY);
    return 0;
}

static sp_entity_slot *isolated_bullet(sp_game *game, int dx, int dy,
                                      sp_fixed speed, uint8_t motion)
{
    sp_entity_slot *boss=find_boss(game), *bullet;
    if(!boss) return NULL;
    bullet=sp_boss_fire_pattern(game,boss,0u,speed,1u,motion,1);
    if(!bullet) return NULL;
    bullet->view.x=game->entities[SP_PLAYER_SLOT].view.x+Q(dx);
    bullet->view.y=game->entities[SP_PLAYER_SLOT].view.y+Q(dy);
    sp_mark_destroy(game,boss); sp_flush_destroyed(game);
    return bullet;
}

static int minimum_lifetime_and_visible_expiry(void)
{
    sp_game *game; sp_game_snapshot snapshot; sp_entity_slot *bullet; unsigned tick;
    CHECK(fixture(&game)==0);
    bullet=isolated_bullet(game,100,100,Q(5)/2,SP_BOSS_BULLET_LINEAR); CHECK(bullet);
    for(tick=1u;tick<600u;++tick) {
        CHECK(step(game,&snapshot)==0); CHECK(bullet->alive);
        CHECK(bullet->boss_bullet_age==tick);
        CHECK(bullet->lifetime==600u-tick);
        CHECK((int64_t)bullet->view.x-game->entities[SP_PLAYER_SLOT].view.x==Q(100)+(int64_t)tick*Q(5)/2);
        if(tick==400u) CHECK((int64_t)bullet->view.x-game->entities[SP_PLAYER_SLOT].view.x>Q(900));
    }
    CHECK(step(game,&snapshot)==0); CHECK(!bullet->alive);
    CHECK(snapshot.boss_bullet_count==0u);

    CHECK(fixture(&game)==0);
    bullet=isolated_bullet(game,100,100,0,SP_BOSS_BULLET_LINEAR); CHECK(bullet);
    for(tick=1u;tick<=1200u;++tick) { CHECK(step(game,&snapshot)==0); CHECK(bullet->alive); }
    CHECK(bullet->lifetime==0u && bullet->boss_bullet_age==1200u);
    CHECK(!(bullet->view.flags&SP_ENTITY_BULLET_ARMING));
    /* Once an expired bullet actually flies outside the protected region,
     * the next production update collects it. */
    bullet->view.x=game->entities[SP_PLAYER_SLOT].view.x+Q(SP_BOSS_BULLET_KEEP_X+1);
    CHECK(step(game,&snapshot)==0); CHECK(!bullet->alive);
    puts("V54 lifetime: moving bullet survives tick599 and >900px; far bullet retires at600; nearby expired bullet survives1200 updates.");
    return 0;
}

static int distance_boundaries(void)
{
    static const struct {int dx,dy;uint16_t life;int alive;} cases[]={
        {720,0,1,1},{721,0,1,0},{-720,0,1,1},{-721,0,1,0},
        {0,560,1,1},{0,561,1,0},{0,-560,1,1},{0,-561,1,0},
        {720,560,1,1},{-720,-560,1,1},
        {901,100,600,1},{1799,100,600,1},{1800,100,600,1},{1801,100,600,0},
        {-1800,100,600,1},{-1801,100,600,0},
        {100,1800,600,1},{100,1801,600,0},{100,-1800,600,1},{100,-1801,600,0}
    };
    unsigned c;
    for(c=0u;c<sizeof(cases)/sizeof(cases[0]);++c) {
        sp_game *game;sp_game_snapshot snapshot;sp_entity_slot *bullet;
        CHECK(fixture(&game)==0);
        bullet=isolated_bullet(game,cases[c].dx,cases[c].dy,0,SP_BOSS_BULLET_LINEAR); CHECK(bullet);
        bullet->lifetime=cases[c].life;
        CHECK(step(game,&snapshot)==0); CHECK(!!bullet->alive==cases[c].alive);
    }
    {
        sp_game *game;sp_game_snapshot snapshot;sp_entity_slot *bullet,*normal;
        CHECK(fixture(&game)==0);
        bullet=isolated_bullet(game,901,100,0,SP_BOSS_BULLET_LINEAR);CHECK(bullet);
        normal=sp_allocate_entity(game,SP_ENTITY_BOLT);CHECK(normal);
        normal->view.x=bullet->view.x;normal->view.y=bullet->view.y;
        normal->lifetime=600u;
        CHECK(step(game,&snapshot)==0);CHECK(bullet->alive && !normal->alive);
    }
    puts("V54 distances:20 signed boundary cases pass; Boss hard cull1800px, expired near-field720x560px, normal projectile cull still900px.");
    return 0;
}

static int pause_rebase_and_age_saturation(void)
{
    sp_game *game;sp_game_snapshot snapshot;sp_entity_slot *bullet;sp_input input={0};
    int64_t start_world_x,start_world_y,previous_origin_x,previous_origin_y;
    unsigned tick,rebases=0u,motion;
    CHECK(fixture(&game)==0);
    bullet=isolated_bullet(game,100,140,Q(5)/2,SP_BOSS_BULLET_LINEAR);CHECK(bullet);
    start_world_x=(int64_t)bullet->view.x+game->map_origin_x*SP_GAME_FIXED_ONE;
    start_world_y=(int64_t)bullet->view.y+game->map_origin_y*SP_GAME_FIXED_ONE;
    previous_origin_x=game->map_origin_x;previous_origin_y=game->map_origin_y;
    for(tick=1u;tick<=480u;++tick) {
        input.held=SP_INPUT_MOVE_RIGHT;input.pressed=0;
        CHECK(sp_game_update(game,&input)==SP_GAME_OK);CHECK(bullet->alive);
        CHECK((int64_t)bullet->view.x+game->map_origin_x*SP_GAME_FIXED_ONE==start_world_x+(int64_t)tick*Q(5)/2);
        CHECK((int64_t)bullet->view.y+game->map_origin_y*SP_GAME_FIXED_ONE==start_world_y);
        CHECK(bullet->boss_bullet_age==tick&&bullet->lifetime==600u-tick);
        if(game->map_origin_x!=previous_origin_x||game->map_origin_y!=previous_origin_y)++rebases;
        previous_origin_x=game->map_origin_x;previous_origin_y=game->map_origin_y;
        if(tick==240u) {
            unsigned paused;
            input.held=0u;input.pressed=SP_INPUT_PAUSE;
            CHECK(sp_game_update(game,&input)==SP_GAME_OK);
            memcpy(persistence_saved,persistence_memory,sp_game_storage_size());input.pressed=0u;
            for(paused=0u;paused<120u;++paused) {
                CHECK(sp_game_update(game,&input)==SP_GAME_OK);
                CHECK(memcmp(persistence_saved,persistence_memory,sp_game_storage_size())==0);
            }
            input.pressed=SP_INPUT_PAUSE;CHECK(sp_game_update(game,&input)==SP_GAME_OK);
            CHECK(bullet->boss_bullet_age==240u&&bullet->lifetime==360u);
        }
    }
    CHECK(rebases>=3u);
    printf("V54 rebase/pause:480 real moving updates, %u origin rebases,120 paused calls; exact world trajectory and lifetime retained.\n",rebases);
    for(motion=0u;motion<=2u;++motion) {
        uint16_t heading;
        CHECK(fixture(&game)==0);
        bullet=isolated_bullet(game,100,100,Q(2),(uint8_t)motion);CHECK(bullet);
        bullet->boss_bullet_age=UINT16_MAX-1u;bullet->lifetime=0u;heading=bullet->boss_bullet_heading;
        for(tick=0u;tick<20u;++tick) {
            CHECK(step(game,&snapshot)==0);CHECK(bullet->alive);
            CHECK(bullet->boss_bullet_age==UINT16_MAX);
            CHECK(bullet->boss_bullet_heading==heading);
            CHECK(!(bullet->view.flags&SP_ENTITY_BULLET_ARMING)&&bullet->view.alpha==255u);
            CHECK(bullet->view.vx==Q(2)&&bullet->view.vy==0);
        }
    }
    puts("V54 age:all3 motion types saturate at65535; no birth protection, curvature or slow-drift restart.");
    return 0;
}

static unsigned births(const sp_game *game)
{
    unsigned i,n=0u;
    for(i=1u;i<SP_GAME_MAX_ENTITIES;++i)
        if(game->entities[i].alive && !game->entities[i].pending_destroy &&
           game->entities[i].view.kind==SP_ENTITY_BOSS_BULLET && game->entities[i].boss_bullet_age==1u)++n;
    return n;
}

static unsigned expected_births(unsigned stage,unsigned variant,unsigned cycle)
{
    unsigned t,primary,curtain;
    if(cycle<24u||cycle>=176u)return 0u;
    t=cycle-24u;
    curtain=t%16u==0u?12u:0u;
    if(stage==1u) primary=variant ? (t%12u==0u?3u:0u) : (t%12u==0u?((t/12u)&1u?6u:7u):0u);
    else if(stage==2u) primary=variant ? (t%6u==0u?8u:0u) : (t%4u==0u?4u:0u);
    else primary=variant ? (t%12u==0u?12u:0u) : (t%12u==0u?24u:0u);
    return primary+curtain;
}

static int sustained_patterns_and_capacity(void)
{
    unsigned phase;
    for(phase=1u;phase<=3u;++phase) {
        sp_game *game;sp_game_snapshot snapshot;sp_entity_slot *boss;
        unsigned t,peak=0u,entity_peak=0u,total_births=0u,carryover=0u;
        CHECK(fixture(&game)==0);CHECK(sp_game_debug_boss_phase(game,(uint8_t)phase)==SP_GAME_OK);
        for(t=0u;t<300u;++t) {
            CHECK(step(game,&snapshot)==0);boss=find_boss(game);CHECK(boss);
            if(!boss->boss_entry_ticks&&!snapshot.boss_transition_ticks && snapshot.boss_pattern_tick==0u &&
               snapshot.boss_attack_warning && snapshot.boss_attack!=SP_BOSS_ATTACK_NONE)break;
        }
        CHECK(t<300u);
        /* 24 complete phrases /12 A+B pairs. No phase-clock rewinds, no manual
         * bullet clearing or Boss repositioning during this simulation. */
        for(t=0u;t<9600u;++t) {
            unsigned cycle=t%400u,variant=(t/400u)&1u,n=births(game);
            CHECK(snapshot.boss_phase==phase&&snapshot.boss_pattern_tick==cycle&&snapshot.boss_pattern_variant==variant);
            CHECK(n==expected_births(phase,variant,cycle));
            total_births+=n;
            if(snapshot.boss_bullet_count>peak)peak=snapshot.boss_bullet_count;
            if(snapshot.active_entities>entity_peak)entity_peak=snapshot.active_entities;
            CHECK(snapshot.boss_bullet_count<SP_BOSS_BULLET_CAPACITY);
            CHECK(snapshot.active_entities<SP_GAME_MAX_ENTITIES);
            if(t>=400u&&cycle<24u&&snapshot.boss_bullet_count>0u)++carryover;
            CHECK(step(game,&snapshot)==0);
        }
        CHECK(carryover>0u);
        printf("V55 phase%u longrun:9600 pattern updates, %u births, peak%u/%u bullets, peak%u/%u entities, %u warning ticks with retained old waves, no missed volleys.\n",
               phase,total_births,peak,SP_BOSS_BULLET_CAPACITY,entity_peak,SP_GAME_MAX_ENTITIES,carryover);
        /* Phase changes retain old waves; only the new attack clock pauses. */
        CHECK(sp_game_debug_boss_phase(game,(uint8_t)(phase==3u?1u:phase+1u))==SP_GAME_OK);
        CHECK(step(game,&snapshot)==0);CHECK(snapshot.boss_bullet_count>0u);
        CHECK(snapshot.boss_transition_ticks==71u && births(game)==0u);
    }
    {
        sp_game *game;sp_game_snapshot snapshot;sp_entity_slot *boss,*first=NULL,*replacement;unsigned i;
        CHECK(fixture(&game)==0);boss=find_boss(game);CHECK(boss);
        for(i=0u;i<SP_BOSS_BULLET_CAPACITY;++i) {
            sp_entity_slot *bullet=sp_boss_fire_pattern(game,boss,0u,0,0u,SP_BOSS_BULLET_LINEAR,0);CHECK(bullet);
            bullet->view.x=game->entities[SP_PLAYER_SLOT].view.x+Q(100);
            bullet->view.y=game->entities[SP_PLAYER_SLOT].view.y+Q(100);
            if(!first)first=bullet;
        }
        CHECK(sp_boss_fire_pattern(game,boss,0u,0,0u,SP_BOSS_BULLET_LINEAR,0)==NULL);
        CHECK(step(game,&snapshot)==0);CHECK(snapshot.boss_bullet_count==SP_BOSS_BULLET_CAPACITY);
        first->view.x=game->entities[SP_PLAYER_SLOT].view.x+Q(1801);
        CHECK(step(game,&snapshot)==0);CHECK(snapshot.boss_bullet_count==SP_BOSS_BULLET_CAPACITY-1u);
        replacement=sp_boss_fire_pattern(game,boss,0u,0,0u,SP_BOSS_BULLET_LINEAR,0);CHECK(replacement);
        CHECK(sp_game_get_snapshot(game,&snapshot)==SP_GAME_OK&&snapshot.boss_bullet_count==SP_BOSS_BULLET_CAPACITY);
        CHECK(sp_game_debug_boss_kill(game)==SP_GAME_OK);
        CHECK(step(game,&snapshot)==0);CHECK(snapshot.boss_bullet_count==0u);
    }
    printf("V56 pool:%u admitted,%uth rejected, one distant slot reclaimed/reused; phase changes retain waves and Boss defeat clears them.\n",
           SP_BOSS_BULLET_CAPACITY,SP_BOSS_BULLET_CAPACITY+1u);
    return 0;
}

int main(void)
{
    CHECK(minimum_lifetime_and_visible_expiry()==0);
    CHECK(distance_boundaries()==0);
    CHECK(pause_rebase_and_age_saturation()==0);
    CHECK(sustained_patterns_and_capacity()==0);
    puts("V54 Boss persistence and capacity:PASS (real core; fixed-phase ghost fixture, no GUI playtest).");
    return 0;
}
