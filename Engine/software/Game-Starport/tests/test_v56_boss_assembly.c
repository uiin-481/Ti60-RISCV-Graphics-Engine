/* Actual simulation checks: protected assembly, capture-before-reclaim,
 * pickups/upgrades, pause, origin rebasing and bounded visual springs. */
#define main sp_previous_pattern_fixture_main
#include "test_v53_boss_patterns.c"
#undef main
#include "sp/boss_assembly.h"

static sp_boss_essence_source captured[SP_GAME_MAX_ENEMIES];
static unsigned captured_count;

static bool capture_source(const sp_boss_essence_source *s,uint16_t ordinal,void *unused)
{
    (void)unused;
    if(ordinal>=SP_GAME_MAX_ENEMIES)return false;
    captured[ordinal]=*s;++captured_count;return true;
}

static int assembly_game(sp_game **game,void *memory,unsigned mobs)
{
    sp_game_config config;sp_input start={0};unsigned i;
    static const sp_entity_kind kinds[4]={SP_ENTITY_CHASER,SP_ENTITY_SPRINTER,SP_ENTITY_ARMORED,SP_ENTITY_STEALTH};
    sp_game_config_default(&config);config.infinite_map=1;config.world_width=1024;config.world_height=768;
    CHECK(sp_game_init(memory,512u*1024u,&config,game)==SP_GAME_OK);
    start.pressed=SP_INPUT_CONFIRM;CHECK(sp_game_update(*game,&start)==SP_GAME_OK);
    (*game)->fire_cooldown=UINT16_MAX;
    for(i=1;i<SP_GAME_MAX_ENTITIES;++i)
        if((*game)->entities[i].alive&&(*game)->entities[i].view.kind==SP_ENTITY_DRONE)
            sp_mark_destroy(*game,&(*game)->entities[i]);
    sp_flush_destroyed(*game);
    for(i=0;i<mobs;++i)
        CHECK(sp_spawn_enemy_at(*game,kinds[i%4u],i,16+(int)(i%32u)*32,16+(int)(i/32u)*32));
    return 0;
}

static int source_and_safety(void)
{
    sp_game *g;sp_entity_slot *b,*orb;sp_game_snapshot s;sp_input in={0};
    sp_entity_view expected[24];unsigned i,n=0;uint32_t rng,score,kills;
    CHECK(assembly_game(&g,memory_a,24u)==0);
    for(i=1;i<SP_GAME_MAX_ENTITIES;++i)
        if(g->entities[i].alive&&sp_is_enemy_kind(g->entities[i].view.kind))expected[n++]=g->entities[i].view;
    CHECK(n==24u);
    orb=sp_allocate_entity(g,SP_ENTITY_XP_ORB);CHECK(orb);
    orb->view.x=g->entities[0].view.x;orb->view.y=g->entities[0].view.y;orb->damage=1u;
    rng=g->gameplay_rng;score=g->score;kills=g->enemy_kill_events;
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);b=boss_slot(g);CHECK(b);
    CHECK(g->gameplay_rng==rng&&g->score==score&&g->enemy_kill_events==kills);
    CHECK(orb->alive&&!orb->pending_destroy);
    captured_count=0;CHECK(sp_game_visit_boss_essence_sources(g,capture_source,NULL)==SP_GAME_OK);
    CHECK(captured_count==24u);
    for(i=0;i<n;++i) {
        CHECK(captured[i].x==expected[i].x&&captured[i].y==expected[i].y);
        CHECK(captured[i].kind==expected[i].kind&&captured[i].reserved==expected[i].reserved);
        CHECK(captured[i].sprite_id==expected[i].sprite_id&&captured[i].source_index==expected[i].handle.index);
    }
    for(i=1;i<=SP_BOSS_ASSEMBLY_TICKS;++i) {
        sp_entity_slot *bullet;
        sp_damage_enemy(g,b,5000u);sp_hurt_player(g,b,100u,0);
        /* A real hostile collision during the protected interval also cannot hurt or score. */
        if(i==30u) {
            bullet=sp_allocate_entity(g,SP_ENTITY_BOSS_BULLET);CHECK(bullet);
            bullet->view.x=g->entities[0].view.x;bullet->view.y=g->entities[0].view.y;
            bullet->damage=100u;bullet->lifetime=100u;bullet->boss_bullet_age=100u;
        }
        CHECK(sp_game_update(g,&in)==SP_GAME_OK);CHECK(sp_game_get_snapshot(g,&s)==SP_GAME_OK);
        CHECK(s.boss_entry_elapsed==i&&s.boss_assembly_active&&s.boss_essence_count==24u);
        CHECK(s.player_hp==100u&&s.boss_hp==1600u&&s.boss_bullet_count==0u);
        CHECK(s.boss_attack==0u&&s.score==score&&s.active_enemies==0u);
        CHECK(s.experience==1u&&s.active_pickups==0u);
    }
    CHECK(g->enemy_kill_events==kills&&g->enemy_hit_events==0u);
    for(i=0;i<=24u;++i) {
        CHECK(update(g,&s)==0);
        CHECK(!s.boss_assembly_active&&!s.boss_essence_count);
        CHECK(s.boss_pattern_tick==i&&s.boss_attack_warning==(i<24u));
        CHECK(i<24u?s.boss_bullet_count==0u:s.boss_bullet_count>0u);
    }
    captured_count=0;CHECK(sp_game_visit_boss_essence_sources(g,capture_source,NULL)==SP_GAME_OK);
    CHECK(captured_count==0u);
    sp_hurt_player(g,b,7u,0);CHECK(g->player_hp==93u);
    sp_damage_enemy(g,b,10u);CHECK(b->view.hp==1590u);
    puts("V56_03: 24 exact source poses, no kill/drop/RNG reward, 180 safe ticks, pickup and full tell PASS");
    return 0;
}

static int full_pool(void)
{
    sp_game *g;sp_entity_slot *p;sp_game_snapshot before,after;unsigned n;
    CHECK(assembly_game(&g,memory_a,SP_GAME_MAX_ENEMIES)==0);
    while((p=sp_allocate_entity(g,SP_ENTITY_BOLT))!=NULL)p->lifetime=100u;
    while((p=sp_allocate_entity(g,SP_ENTITY_XP_ORB))!=NULL)p->damage=1u;
    while((p=sp_allocate_entity(g,SP_ENTITY_EXPLOSION))!=NULL)p->lifetime=100u;
    CHECK(sp_game_get_snapshot(g,&before)==SP_GAME_OK&&before.active_entities==SP_GAME_MAX_ENTITIES);
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(g,&after)==SP_GAME_OK);
    CHECK(after.boss_essence_count==SP_GAME_MAX_ENEMIES&&after.active_enemies==0u);
    CHECK(after.active_pickups==before.active_pickups&&after.score==before.score);
    captured_count=0;CHECK(sp_game_visit_boss_essence_sources(g,capture_source,NULL)==SP_GAME_OK);
    CHECK(captured_count==SP_GAME_MAX_ENEMIES);
    for(n=0;n<captured_count;++n) {
        CHECK(captured[n].x==Q(16+(int)(n%32u)*32));
        CHECK(captured[n].y==Q(16+(int)(n/32u)*32));
    }
    /* No reclaimable mob: failure must not start a phantom intro or discard items. */
    CHECK(assembly_game(&g,memory_a,0u)==0);
    while(sp_allocate_entity(g,SP_ENTITY_BOLT)){}
    while(sp_allocate_entity(g,SP_ENTITY_XP_ORB)){}
    while(sp_allocate_entity(g,SP_ENTITY_EXPLOSION)){}
    while(sp_allocate_entity(g,SP_ENTITY_BOSS_BULLET)){}
    CHECK(sp_game_get_snapshot(g,&before)==SP_GAME_OK&&before.active_entities==SP_GAME_MAX_ENTITIES);
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_CAPACITY);
    CHECK(sp_game_get_snapshot(g,&after)==SP_GAME_OK&&memcmp(&before,&after,sizeof(before))==0);
    puts("V56_03: all 768 origins survive full-pool reclamation; failed spawn preserves scene PASS");
    return 0;
}

static int freeze_and_rebase(void)
{
    sp_game *g;sp_game_snapshot a,b;sp_input input={0};sp_entity_slot *boss,*orb;
    sp_boss_essence_pose before,after;sp_boss_motion motion;unsigned i;int64_t origin;
    CHECK(assembly_game(&g,memory_a,8u)==0);
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);boss=boss_slot(g);CHECK(boss);
    for(i=0;i<48u;++i)CHECK(update(g,&a)==0);
    input.pressed=SP_INPUT_PAUSE;CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(g,&a)==SP_GAME_OK&&a.phase==SP_GAME_PHASE_PAUSED);
    input.pressed=0;for(i=0;i<80u;++i)CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(g,&b)==SP_GAME_OK&&memcmp(&a,&b,sizeof(a))==0);
    input.pressed=SP_INPUT_PAUSE;CHECK(sp_game_update(g,&input)==SP_GAME_OK);input.pressed=0;
    before=sp_boss_essence_sample(g->boss_essence_sources[0].x,g->boss_essence_sources[0].y,
        boss->view.x,boss->view.y,48u,0u);
    motion=g->boss_motion;origin=g->map_origin_x;
    g->entities[0].view.x=Q(650);sp_infinite_rebase(g);
    after=sp_boss_essence_sample(g->boss_essence_sources[0].x,g->boss_essence_sources[0].y,
        boss->view.x,boss->view.y,48u,0u);
    CHECK(g->map_origin_x==origin+256&&after.x==before.x-Q(256)&&after.y==before.y);
    CHECK(g->boss_motion.ring_x==motion.ring_x&&g->boss_motion.mist_x==motion.mist_x);
    CHECK(g->boss_motion.previous_x==motion.previous_x-Q(256));
    CHECK(sp_game_get_snapshot(g,&a)==SP_GAME_OK);
    input.held=SP_INPUT_MOVE_RIGHT;for(i=0;i<12u;++i)CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(g->entities[0].view.x>Q(394));input.held=0;
    /* Collecting a pre-existing orb can open the normal upgrade menu. */
    orb=sp_allocate_entity(g,SP_ENTITY_XP_ORB);CHECK(orb);
    orb->view.x=g->entities[0].view.x;orb->view.y=g->entities[0].view.y;
    orb->damage=(uint16_t)g->experience_to_next;
    CHECK(update(g,&a)==0&&a.phase==SP_GAME_PHASE_UPGRADE);
    for(i=0;i<20u;++i)CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(g,&b)==SP_GAME_OK&&memcmp(&a,&b,sizeof(a))==0);
    input.pressed=SP_INPUT_CONFIRM;CHECK(sp_game_update(g,&input)==SP_GAME_OK);input.pressed=0;
    CHECK(g->phase==SP_GAME_PHASE_RUNNING);
    CHECK(sp_game_debug_boss_mode(g,false)==SP_GAME_OK);
    captured_count=0;CHECK(sp_game_visit_boss_essence_sources(g,capture_source,NULL)==SP_GAME_OK);
    CHECK(!captured_count&&!g->boss_assembly_active);
    sp_flush_destroyed(g);
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);
    boss=boss_slot(g);CHECK(boss);sp_mark_destroy(g,boss);sp_flush_destroyed(g);
    CHECK(update(g,&b)==0&&!g->boss_assembly_active&&!g->boss_essence_count);
    puts("V56_03: movement, pause, upgrade pause, origin rebase, cancellation PASS");
    return 0;
}

static int springs_and_curves(void)
{
    sp_boss_motion m;unsigned i,n,overshoot=0u;sp_fixed x=0;
    sp_boss_motion_reset(&m,0,0);
    for(i=0;i<120u;++i){
        x+=Q(3);sp_boss_motion_step(&m,x,0);
        CHECK(m.ring_x<=0&&m.mist_x<=0&&llabs(m.ring_x)<=Q(16)&&llabs(m.mist_x)<=Q(28));
    }
    CHECK(m.mist_x<m.ring_x);
    for(i=0;i<200u;++i){sp_boss_motion_step(&m,x,0);if(m.ring_x>0)++overshoot;}
    CHECK(overshoot>0u&&m.ring_x==0&&m.ring_vx==0&&m.mist_x==0&&m.mist_vx==0);
    sp_boss_motion_step(&m,Q(-300),Q(700));
    CHECK(llabs(m.ring_x)<=Q(16)&&llabs(m.mist_y)<=Q(28));
    for(n=0;n<SP_GAME_MAX_ENEMIES;++n)for(i=0;i<=SP_BOSS_ASSEMBLY_TICKS;++i){
        sp_boss_essence_pose p=sp_boss_essence_sample(Q(-500),Q(700),Q(500),Q(220),i,(uint16_t)n);
        sp_boss_essence_pose r=sp_boss_essence_sample(Q(-756),Q(444),Q(244),Q(-36),i,(uint16_t)n);
        CHECK(p.x-Q(256)==r.x&&p.y-Q(256)==r.y);
        if(i==0u)CHECK(p.x==Q(-500)&&p.y==Q(700)&&p.alpha==0u);
        if(i>=SP_BOSS_ESSENCE_LAST_ARRIVAL)CHECK(p.arrived&&p.alpha==0u&&p.x==Q(500)&&p.y==Q(220));
    }
    puts("V56_03: bounded delayed layers, gentle overshoot/settle; 139008 source/time/rebase cases PASS");
    return 0;
}

static int deterministic_and_phase(void)
{
    sp_game *a,*b;sp_game_snapshot sa,sb;sp_input input={0};unsigned i;sp_fixed prior;
    CHECK(assembly_game(&a,memory_a,32u)==0&&assembly_game(&b,memory_b,32u)==0);
    a->tick=b->tick=UINT32_MAX-90u;
    CHECK(sp_game_debug_boss_spawn(a)==SP_GAME_OK&&sp_game_debug_boss_spawn(b)==SP_GAME_OK);
    for(i=0;i<550u;++i){
        input.held=i<100u?SP_INPUT_MOVE_RIGHT:0u;
        CHECK(sp_game_update(a,&input)==SP_GAME_OK&&sp_game_update(b,&input)==SP_GAME_OK);
        CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK&&sp_game_get_snapshot(b,&sb)==SP_GAME_OK);
        CHECK(memcmp(&sa,&sb,sizeof(sa))==0);
    }
    CHECK(fresh(&a,memory_a,1u)==0);
    for(i=0;i<100u&&llabs(a->boss_motion.ring_x)<Q(4);++i)CHECK(update(a,&sa)==0);
    prior=a->boss_motion.ring_x;CHECK(llabs(prior)>=Q(4));
    CHECK(sp_game_debug_boss_phase(a,2u)==SP_GAME_OK);CHECK(update(a,&sa)==0);
    CHECK(sa.boss_transition_ticks==71u&&sa.boss_ring_offset_x!=0);
    CHECK(llabs((int64_t)sa.boss_ring_offset_x-prior)<=Q(6));
    CHECK(sa.boss_core_x==boss_slot(a)->view.x&&sa.boss_core_y==boss_slot(a)->view.y);
    puts("V56_03: deterministic across tick wrap, phase change keeps layer momentum and actual core anchor PASS");
    return 0;
}

int main(void)
{
    CHECK(source_and_safety()==0);CHECK(full_pool()==0);CHECK(freeze_and_rebase()==0);
    CHECK(springs_and_curves()==0);CHECK(deterministic_and_phase()==0);
    printf("V56_03 storage: source record %zu, source capacity %zu, springs %zu, total game %zu bytes\n",
        sizeof(sp_boss_essence_source),sizeof(((sp_game*)0)->boss_essence_sources),
        sizeof(sp_boss_motion),sp_game_storage_size());
    return 0;
}
