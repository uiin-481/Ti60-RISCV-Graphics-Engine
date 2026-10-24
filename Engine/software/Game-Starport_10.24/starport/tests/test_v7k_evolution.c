/* V7K weapon evolution: mutually exclusive branches, deterministic upgrades,
 * hunter drone, bounded late-game effects and reliable UI-facing state. */
#include <stdio.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"V7K evolution test line %d: %s\n",__LINE__,#x); return 1; } } while (0)
typedef union { SP_ALIGNAS_16 unsigned char bytes[512 * 1024]; } storage;
static storage a_mem, b_mem;

static int start(storage *mem, sp_game **game)
{
    sp_game_config cfg;
    sp_input input = {0};
    sp_game_config_default(&cfg);
    CHECK(sp_game_init(mem->bytes, sizeof(mem->bytes), &cfg, game) == SP_GAME_OK);
    input.pressed = SP_INPUT_CONFIRM;
    CHECK(sp_game_update(*game, &input) == SP_GAME_OK);
    return 0;
}
static int choose(sp_game *game, uint16_t id)
{
    size_t i;
    sp_upgrade_option options[SP_GAME_UPGRADE_CHOICES];
    size_t count=0;
    CHECK(sp_game_get_upgrade_options(game,options,SP_GAME_UPGRADE_CHOICES,&count)==SP_GAME_OK);
    for(i=0;i<count;++i)
        if(options[i].id==id) return sp_game_select_upgrade(game,i)==SP_GAME_OK ? 0 : 1;
    fprintf(stderr,"Missing expected choice: %u\n",(unsigned)id);
    return 1;
}
static int test_piercing(void)
{
    sp_game *game;
    sp_game_snapshot snap;
    sp_entity_slot *enemy;
    uint32_t i;
    CHECK(start(&a_mem,&game)==0);
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_PIERCE));
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_BLAST));
    game->player_level=3u;
    sp_prepare_upgrade_options(game);
    CHECK(game->upgrade_count==3u);
    CHECK(game->upgrade_options[0].id==SP_UPGRADE_PIERCE);
    CHECK(game->upgrade_options[1].id==SP_UPGRADE_BLAST);
    CHECK(choose(game,SP_UPGRADE_PIERCE)==0);
    CHECK(game->bolt_mode==SP_BOLT_PIERCE && game->evolution_stage==1u);
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_BLAST));
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_RAIL_SPIKE));
    game->player_level=4u;
    sp_prepare_upgrade_options(game);
    CHECK(choose(game,SP_UPGRADE_HUNT_DRONE)==0);
    CHECK(game->drone_mode==SP_DRONE_HUNT);
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_HUNT_DRONE));
    game->player_level=6u;
    sp_prepare_upgrade_options(game);
    CHECK(choose(game,SP_UPGRADE_RAIL_SPIKE)==0);
    CHECK(game->evolution_branch==1u && game->evolution_stage==2u);
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_ARMOR_BREAKER));
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_RAIL_LANCE));
    game->player_level=10u;
    sp_prepare_upgrade_options(game);
    CHECK(choose(game,SP_UPGRADE_RAIL_LANCE)==0);
    CHECK(game->evolution_stage==3u);
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_RAIL_LANCE));
    CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    CHECK(snap.evolution_stage==3u && snap.evolution_branch==1u);
    /* The fourth full volley receives the extra Rail Lance damage. */
    enemy=sp_allocate_entity(game,SP_ENTITY_ARMORED);
    CHECK(enemy!=NULL);
    enemy->view.x=game->entities[SP_PLAYER_SLOT].view.x + sp_fixed_from_int(25);
    enemy->view.y=game->entities[SP_PLAYER_SLOT].view.y;
    enemy->view.hp=100;
    for(i=0u;i<4u;++i) sp_fire_bolt(game);
    CHECK(game->volley_number==4u);
    {
        int charged=0, regular=0;
        for(i=1u;i<SP_GAME_MAX_ENTITIES;++i) {
            const sp_entity_slot *bolt=&game->entities[i];
            if(bolt->alive && bolt->view.kind==SP_ENTITY_BOLT){
                if(bolt->damage==game->bolt_damage+2u+game->bolt_damage/2u+4u) {
                    CHECK(bolt->piercing_capacity==6u);
                    ++charged;
                }
                if(bolt->damage==game->bolt_damage+2u+game->bolt_damage/2u) {
                    CHECK(bolt->piercing_capacity==5u);
                    ++regular;
                }
            }
        }
        CHECK(charged>=1 && regular>=3);
    }
    return 0;
}
static int test_blast(void)
{
    sp_game *game;
    sp_entity_slot *target;
    sp_game_snapshot snap;
    uint32_t i;
    uint8_t found=0;
    CHECK(start(&b_mem,&game)==0);
    game->player_level=3u;
    sp_prepare_upgrade_options(game);
    CHECK(choose(game,SP_UPGRADE_BLAST)==0);
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_PIERCE));
    game->player_level=6u;
    sp_prepare_upgrade_options(game);
    CHECK(choose(game,SP_UPGRADE_PLASMA_FIELD)==0);
    CHECK(game->evolution_stage==2u && game->evolution_branch==4u);
    CHECK(!sp_upgrade_available(game,SP_UPGRADE_CLUSTER_BURST));
    game->player_level=10u;
    sp_prepare_upgrade_options(game);
    CHECK(choose(game,SP_UPGRADE_NOVA_CHAIN)==0);
    CHECK(sp_game_get_snapshot(game,&snap)==SP_GAME_OK);
    CHECK(snap.bolt_mode==SP_BOLT_BLAST && snap.evolution_stage==3u);
    target=sp_allocate_entity(game,SP_ENTITY_CHASER);
    CHECK(target!=NULL);
    target->view.x=sp_fixed_from_int(300);
    target->view.y=sp_fixed_from_int(220);
    target->view.hp=100;
    sp_spawn_plasma(game,target,4u);
    for(i=0u;i<SP_GAME_MAX_ENTITIES;++i)
        if(game->entities[i].alive && game->entities[i].view.sprite_id==SP_SPRITE_PLASMA_FIELD) found=1;
    CHECK(found);
    for(i=0u;i<50u;++i) sp_spawn_plasma(game,target,4u);
    {
        unsigned active=0;
        for(i=1u;i<SP_GAME_MAX_ENTITIES;++i)
            if(game->entities[i].alive && game->entities[i].view.kind==SP_ENTITY_EXPLOSION &&
               game->entities[i].view.sprite_id==SP_SPRITE_PLASMA_FIELD) ++active;
        CHECK(active==12u);
    }
    return 0;
}
static int test_armor_breaker_and_cluster(void)
{
    sp_game *g;
    CHECK(start(&a_mem,&g)==0);
    g->player_level=3u; sp_prepare_upgrade_options(g);
    CHECK(choose(g,SP_UPGRADE_PIERCE)==0);
    g->player_level=6u; sp_prepare_upgrade_options(g);
    CHECK(choose(g,SP_UPGRADE_ARMOR_BREAKER)==0);
    CHECK(g->evolution_branch==2u && !sp_upgrade_available(g,SP_UPGRADE_RAIL_SPIKE));
    CHECK(start(&b_mem,&g)==0);
    g->player_level=3u; sp_prepare_upgrade_options(g);
    CHECK(choose(g,SP_UPGRADE_BLAST)==0);
    g->player_level=6u; sp_prepare_upgrade_options(g);
    CHECK(choose(g,SP_UPGRADE_CLUSTER_BURST)==0);
    CHECK(g->evolution_branch==3u && !sp_upgrade_available(g,SP_UPGRADE_PLASMA_FIELD));
    return 0;
}
int main(void)
{
    CHECK(test_piercing()==0);
    CHECK(test_blast()==0);
    CHECK(test_armor_breaker_and_cluster()==0);
    puts("V7K routes/branches/ultimates/drone/plasma caps: OK");
    return 0;
}
