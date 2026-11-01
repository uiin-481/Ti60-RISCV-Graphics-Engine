/* Exercise old projectiles through real production phase changes, including
 * damage, near misses, pause, world rebasing and mixed-phase pool pressure. */
#define main sp_v54_persistence_main
#include "test_v54_boss_persistence.c"
#undef main

static int ready(sp_game **game, unsigned phase)
{
    sp_game_snapshot s;
    unsigned i;
    CHECK(fixture(game)==0);
    CHECK(sp_game_debug_boss_phase(*game,(uint8_t)phase)==SP_GAME_OK);
    for(i=0u;i<300u;++i) {
        CHECK(step(*game,&s)==0);
        if(!find_boss(*game)->boss_entry_ticks && !s.boss_transition_ticks &&
           s.boss_attack_warning && s.boss_pattern_tick==0u) return 0;
    }
    CHECK(0); return 1;
}

static int identical_old_trajectories(void)
{
    unsigned motion;
    for(motion=0u;motion<=2u;++motion) {
        sp_game *a,*b;
        sp_entity_slot *shot,*control;
        sp_input input={0};
        unsigned index,i,rebases=0u;
        uint16_t generation;
        int64_t origin;
        CHECK(ready(&a,motion+1u)==0);
        shot=sp_boss_fire_pattern(a,find_boss(a),0u,Q(5)/2,1u,(uint8_t)motion,1);
        CHECK(shot);
        shot->view.x=a->entities[SP_PLAYER_SLOT].view.x+Q(100);
        shot->view.y=a->entities[SP_PLAYER_SLOT].view.y+Q(250);
        index=(unsigned)(shot-a->entities); generation=shot->generation;
        memcpy(persistence_saved,persistence_memory,sp_game_storage_size());
        b=(sp_game *)persistence_saved;control=&b->entities[index];
        CHECK(sp_game_debug_boss_phase(a,(uint8_t)(motion==2u?1u:motion+2u))==SP_GAME_OK);
        origin=a->map_origin_x;
        for(i=0u;i<140u;++i) {
            input.held=SP_INPUT_MOVE_RIGHT;input.pressed=0u;
            CHECK(sp_game_update(a,&input)==SP_GAME_OK);
            CHECK(sp_game_update(b,&input)==SP_GAME_OK);
            CHECK(shot->alive==control->alive);
            if(!shot->alive) {
                CHECK(shot->generation==control->generation);
                break; /* Both runs use the board's identical off-screen recycling. */
            }
            CHECK(shot->generation==generation);
            CHECK(shot->view.kind==SP_ENTITY_BOSS_BULLET);
            CHECK(shot->view.vx==control->view.vx && shot->view.vy==control->view.vy);
            CHECK((int64_t)shot->view.x+a->map_origin_x*SP_GAME_FIXED_ONE==
                  (int64_t)control->view.x+b->map_origin_x*SP_GAME_FIXED_ONE);
            CHECK((int64_t)shot->view.y+a->map_origin_y*SP_GAME_FIXED_ONE==
                  (int64_t)control->view.y+b->map_origin_y*SP_GAME_FIXED_ONE);
            CHECK(shot->boss_bullet_age==control->boss_bullet_age);
            CHECK(shot->boss_bullet_heading==control->boss_bullet_heading);
            CHECK(shot->boss_bullet_speed==control->boss_bullet_speed);
            CHECK(shot->boss_bullet_curve==control->boss_bullet_curve);
            CHECK(shot->lifetime==control->lifetime && shot->behavior_state==control->behavior_state);
            CHECK(shot->view.flags==control->view.flags);
            if(a->map_origin_x!=origin)++rebases;
            origin=a->map_origin_x;
            if(i==20u) {
                sp_entity_slot frozen;
                uint64_t tick;
                unsigned p;
                input=(sp_input){0};input.pressed=SP_INPUT_PAUSE;
                CHECK(sp_game_update(a,&input)==SP_GAME_OK);
                CHECK(sp_game_update(b,&input)==SP_GAME_OK);
                frozen=*shot;tick=a->tick;input.pressed=0u;
                for(p=0u;p<40u;++p) {
                    CHECK(sp_game_update(a,&input)==SP_GAME_OK);
                    CHECK(sp_game_update(b,&input)==SP_GAME_OK);
                    CHECK(a->tick==tick && memcmp(shot,&frozen,sizeof(frozen))==0);
                }
                input.pressed=SP_INPUT_PAUSE;
                CHECK(sp_game_update(a,&input)==SP_GAME_OK);
                CHECK(sp_game_update(b,&input)==SP_GAME_OK);
                CHECK(a->tick==tick);
            }
        }
        CHECK(rebases>0u);
    }
    puts("V56: all three old motion types match a no-transition control, through pause and world rebasing.");
    return 0;
}

static int live_damage_and_near_miss(void)
{
    sp_game *game;sp_game_snapshot s;sp_entity_slot *shot,*boss,*player;
    uint16_t hp;uint32_t score;unsigned i;
    CHECK(ready(&game,1u)==0);
    CHECK(sp_game_debug_set_ghost(game,false)==SP_GAME_OK);
    player=&game->entities[SP_PLAYER_SLOT];boss=find_boss(game);
    shot=sp_boss_fire_pattern(game,boss,0u,0,0u,SP_BOSS_BULLET_LINEAR,0);CHECK(shot);
    shot->view.x=player->view.x+Q(10);shot->view.y=player->view.y;
    shot->boss_bullet_age=12u;score=game->score;
    CHECK(step(game,&s)==0);CHECK(s.score==score);
    /* Natural health threshold, through the same update as ordinary damage. */
    boss->view.hp=(uint16_t)((uint32_t)boss->view.max_hp*65u/100u);
    for(i=0u;i<30u;++i) {
        CHECK(step(game,&s)==0);
        CHECK(shot->alive);
        CHECK(s.score==score);
        CHECK(s.boss_phase==2u&&s.boss_transition_ticks>0u);
    }
    /* A retained mature bullet is dangerous during the introduction. */
    shot->view.x=player->view.x;hp=game->player_hp;
    CHECK(step(game,&s)==0);CHECK(s.player_hp<hp&&!shot->alive);
    CHECK(s.score==score);

    /* A young old-phase bullet keeps its original birth protection clock. */
    CHECK(ready(&game,1u)==0);
    CHECK(sp_game_debug_set_ghost(game,false)==SP_GAME_OK);
    player=&game->entities[SP_PLAYER_SLOT];boss=find_boss(game);
    shot=sp_boss_fire_pattern(game,boss,0u,0,0u,SP_BOSS_BULLET_LINEAR,0);CHECK(shot);
    shot->view.x=player->view.x;shot->view.y=player->view.y;shot->boss_bullet_age=4u;
    hp=game->player_hp;
    CHECK(sp_game_debug_boss_phase(game,2u)==SP_GAME_OK);
    for(i=5u;i<=12u;++i) {
        CHECK(step(game,&s)==0);CHECK(shot->alive&&shot->boss_bullet_age==i);
        CHECK(s.player_hp==hp);
    }
    CHECK(step(game,&s)==0);CHECK(s.player_hp<hp&&!shot->alive);
    CHECK(s.boss_transition_ticks>0u);
    puts("V56: retained bullets still hit; near misses do not score; birth protection never restarts.");
    return 0;
}

static int mixed_phase_capacity(void)
{
    sp_game *game;sp_game_snapshot s;
    unsigned t,peak=0u,total=0u,changes=0u,overlap=0u;
    CHECK(ready(&game,1u)==0);
    for(t=0u;t<12000u;++t) {
        if(t!=0u&&t%650u==0u) {
            CHECK(sp_game_debug_boss_phase(game,(uint8_t)(s.boss_phase%3u+1u))==SP_GAME_OK);
            ++changes;
        }
        CHECK(step(game,&s)==0);
        CHECK(births(game)==(find_boss(game)->view.sprite_id==4u?0u:
            expected_births(s.boss_phase,s.boss_pattern_variant,s.boss_pattern_tick)));
        total+=births(game);
        if(s.boss_transition_ticks&&s.boss_bullet_count)++overlap;
        if(s.boss_bullet_count>peak)peak=s.boss_bullet_count;
        CHECK(s.boss_bullet_count<SP_BOSS_BULLET_CAPACITY);
    }
    CHECK(changes>=18u&&overlap>0u);
    CHECK(sp_game_debug_boss_kill(game)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&s)==SP_GAME_OK&&s.boss_bullet_count==0u);
    printf("V56: 12000 updates, %u phase changes, %u births, %u overlapping intro ticks, peak %u/768, no missed volleys.\n",
           changes,total,overlap,peak);
    return 0;
}

int main(void)
{
    CHECK(identical_old_trajectories()==0);
    CHECK(live_damage_and_near_miss()==0);
    CHECK(mixed_phase_capacity()==0);
    return 0;
}
