/* V42 Ancient Shu three divine birds: 120deg geometry, staggered actual
 * feather projectile attacks, damage, hunt upgrade and RGB565 view commands. */
#include <stdio.h>
#include <string.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include "../src/view/game_view.c"
#define CHECK(e) do { if(!(e)){ fprintf(stderr,"V42 FAIL %s:%d %s\n",__FILE__,__LINE__,#e);return 1;} } while(0)
typedef union { SP_ALIGNAS_16 unsigned char bytes[512*1024]; } test_mem;
static test_mem mem;
static sp_render_command commands[4096];
static sp_render_list render_list;
static bool sink(const sp_render_command*c,void*p){return sp_render_list_append((sp_render_list*)p,c)==SP_RENDER_OK;}
static int check_reserved_bird_capacity(void)
{
    static test_mem limited_mem;
    sp_game_config cfg;
    sp_game *g=NULL;
    sp_input input={0};
    uint32_t i;
    sp_game_config_default(&cfg);
    cfg.max_projectiles=1u;
    CHECK(sp_game_init(limited_mem.bytes,sizeof(limited_mem.bytes),&cfg,&g)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_count_group(g,SP_ENTITY_DRONE)==3u);
    for(i=1u;i<=3u;++i){
        CHECK(g->entities[i].view.kind==SP_ENTITY_DRONE);
        CHECK(g->entities[i].view.width==10u&&g->entities[i].view.height==10u);
    }
    /* One actual update may fill the bolt pool; companion entities survive. */
    memset(&input,0,sizeof(input));
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_count_group(g,SP_ENTITY_DRONE)==3u);
    CHECK(sp_count_group(g,SP_ENTITY_BOLT)<=1u);
    return 0;
}
static int check_shockwave_upgrade_card(void)
{
    static test_mem upgrade_mem;
    sp_game_config cfg;
    sp_game *g=NULL;
    sp_input input={0};
    sp_entity_slot *xp;
    sp_upgrade_option options[SP_GAME_UPGRADE_CHOICES];
    sp_game_debug_upgrade_stats before,after;
    size_t count=0u,choice=SP_GAME_UPGRADE_CHOICES,i;
    unsigned waves=0u;
    sp_game_config_default(&cfg);
    CHECK(sp_game_init(upgrade_mem.bytes,sizeof(upgrade_mem.bytes),&cfg,&g)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_game_debug_get_upgrade_stats(g,&before)==SP_GAME_OK);
    /* A real collectible enters the ordinary level-up/card-selection path. */
    xp=sp_allocate_entity(g,SP_ENTITY_XP_ORB);CHECK(xp!=NULL);
    xp->view.x=g->entities[0].view.x;xp->view.y=g->entities[0].view.y;
    xp->damage=(uint16_t)g->experience_to_next;
    memset(&input,0,sizeof(input));
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    CHECK(sp_game_get_phase(g)==SP_GAME_PHASE_UPGRADE);
    CHECK(sp_game_get_upgrade_options(g,options,SP_GAME_UPGRADE_CHOICES,&count)==SP_GAME_OK);
    for(i=0;i<count;++i)if(options[i].id==SP_UPGRADE_SHOCKWAVE)choice=i;
    CHECK(choice<count);
    CHECK(sp_game_select_upgrade(g,choice)==SP_GAME_OK);
    CHECK(sp_game_get_phase(g)==SP_GAME_PHASE_RUNNING);
    CHECK(sp_game_debug_get_upgrade_stats(g,&after)==SP_GAME_OK);
    CHECK(after.shockwave_damage==before.shockwave_damage+1u);
    CHECK(after.shockwave_interval<before.shockwave_interval);
    CHECK(after.levels[SP_UPGRADE_SHOCKWAVE-1u]==before.levels[SP_UPGRADE_SHOCKWAVE-1u]+1u);
    input.pressed=SP_INPUT_BURST;
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    for(i=1u;i<SP_GAME_MAX_ENTITIES;++i)if(g->entities[i].alive&&g->entities[i].view.kind==SP_ENTITY_SHOCKWAVE){
        CHECK(g->entities[i].damage==after.shockwave_damage);++waves;
    }
    CHECK(waves==1u);
    return 0;
}
int main(void)
{
    sp_game *g=NULL;
    sp_game_config cfg;
    sp_input input={0};
    sp_entity_view captured_feather={0};
    sp_entity_slot *enemy=NULL;
    uint16_t n=0;
    uint32_t j,step;
    uint8_t saw=0u;
    uint32_t fire_tick[3]={0,0,0};
    CHECK(check_reserved_bird_capacity()==0);
    CHECK(check_shockwave_upgrade_card()==0);
    sp_game_config_default(&cfg);
    cfg.max_projectiles=12u; /* three birds are reserved independently */
    CHECK(sp_game_init(mem.bytes,sizeof(mem.bytes),&cfg,&g)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    for(j=0;j<3u;++j){
        sp_entity_slot *b=&g->entities[j+1u];
        CHECK(b->alive&&b->view.kind==SP_ENTITY_DRONE&&b->view.reserved==j);
        CHECK(b->cooldown == 1u + j*12u);
        CHECK(b->view.width==10u&&b->view.height==10u);
    }
    CHECK(g->entities[1].view.x==g->entities[0].view.x+sp_fixed_from_int(42));
    CHECK(g->entities[2].view.x==g->entities[0].view.x-sp_fixed_from_int(21));
    CHECK(g->entities[3].view.x==g->entities[2].view.x);
    CHECK(g->entities[2].view.y==g->entities[0].view.y+sp_fixed_from_int(36));
    CHECK(g->entities[3].view.y==g->entities[0].view.y-sp_fixed_from_int(36));
    CHECK(sp_game_debug_spawn_enemies(g,SP_ENTITY_CHASER,1u,&n)==SP_GAME_OK && n==1u);
    for(j=4u;j<SP_GAME_MAX_ENTITIES;++j){
        if(g->entities[j].alive&&g->entities[j].view.kind==SP_ENTITY_CHASER){enemy=&g->entities[j];break;}
    }
    CHECK(enemy!=NULL);
    enemy->view.hp=enemy->view.max_hp=600u;
    enemy->view.x=g->entities[0].view.x+sp_fixed_from_int(60);
    enemy->view.y=g->entities[0].view.y+sp_fixed_from_int(3);
    /* Suppress only the player's auto-fire: observed damage must be feathers. */
    g->fire_cooldown=1000u;
    for(step=0;step<34u;++step){
        memset(&input,0,sizeof(input));
        CHECK(sp_game_update(g,&input)==SP_GAME_OK);
        for(j=1u;j<SP_GAME_MAX_ENTITIES;++j){
            const sp_entity_slot *shot=&g->entities[j];
            if(shot->alive&&shot->view.kind==SP_ENTITY_BOLT){
                CHECK(shot->view.sprite_id==SP_SPRITE_DIVINE_FEATHER);
                CHECK(shot->view.width==8u&&shot->view.height==8u);
                CHECK(shot->bolt_mode==SP_BOLT_NORMAL);
                if(captured_feather.kind!=SP_ENTITY_BOLT)captured_feather=shot->view;
            }
        }
        for(j=0;j<3u;++j){
            sp_entity_slot *b=&g->entities[j+1u];
            CHECK(b->alive&&b->view.kind==SP_ENTITY_DRONE);
            if(b->view.animation_frame==6u && fire_tick[j]==0u){
                saw |= (uint8_t)(1u<<j);
                fire_tick[j]=(uint32_t)g->tick;
            }
        }
    }
    CHECK(saw==7u);
    CHECK(fire_tick[0]<fire_tick[1] && fire_tick[1]<fire_tick[2]);
    CHECK(fire_tick[1]-fire_tick[0]==12u && fire_tick[2]-fire_tick[1]==12u);
    CHECK(enemy->view.hp<600u); /* damage comes from actual feather collision */
    CHECK(captured_feather.sprite_id==SP_SPRITE_DIVINE_FEATHER);
    /* Draw one genuine bird feather with its dedicated keyed atlas. */
    {
        sp_view_config vc={0};
        sp_view_emit_context ctx={0};
        sp_entity_view feather=captured_feather;
        unsigned art=0;
        size_t i;
        vc.framebuffer_width=640u;vc.framebuffer_height=480u;
        vc.world_width=640u;vc.world_height=416u;vc.hud_height=64u;
        vc.assets.bolt_asset=8u;vc.assets.divine_feather_asset=9u;
        vc.assets.color_key=0xf81fu;
        CHECK(sp_render_list_init(&render_list,commands,4096u)==SP_RENDER_OK);
        ctx.config=&vc;ctx.status=SP_VIEW_OK;ctx.sink=sink;ctx.user=&render_list;
        ctx.run_animation=true;ctx.layer=5u;ctx.tick=40u;
        CHECK(sp_emit_entity(&feather,&ctx));
        for(i=0;i<render_list.count;++i){
            const sp_render_command*c=&render_list.commands[i];
            if(c->src_asset_id==9u && c->op==SP_RENDER_KEY){
                art++;
                CHECK(c->flags==0u);
                CHECK(c->width==24u && c->height==24u);
                CHECK(c->src_x>=0 && c->src_x<144 && c->src_y>=0 && c->src_y<192);
            }
        }
        CHECK(art==1u);
    }
    printf("V42: 3 birds, 120deg orbit, staggered actual feathers %u/%u/%u, damage and KEY sprite OK\n",
        fire_tick[0],fire_tick[1],fire_tick[2]);
    return 0;
}
