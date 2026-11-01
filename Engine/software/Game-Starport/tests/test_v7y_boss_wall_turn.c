/* V7Y north-wall rear reroute: simulation, aimed bullets, view + telegraph. */
#include "sp/game.h"
#include "sp/game_view.h"
#include "sp/aligned_storage.h"
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#define CHECK(x) do{if(!(x)){fprintf(stderr,"V7Y FAIL line %d: %s\n",__LINE__,#x);return 1;}}while(0)
static SP_ALIGNAS_16 unsigned char mem[512u*1024u];
typedef struct probe {sp_entity_view boss;unsigned found, upward, downward; } probe;
static bool inspect(const sp_entity_view *e,void *ctx){
    probe *p=(probe*)ctx;
    if(e->kind==SP_ENTITY_BOSS){p->boss=*e;++p->found;}
    if(e->kind==SP_ENTITY_BOSS_BULLET && e->sprite_id==0u){
        if(e->vy<0)++p->upward;
        if(e->vy>0)++p->downward;
    }
    return true;
}
static int sample(sp_game *g,probe *p){memset(p,0,sizeof(*p));CHECK(sp_game_visit_entities(g,inspect,p)==SP_GAME_OK);return 0;}
typedef struct render_probe{unsigned rear_sprite,front_sprite,up_beam;int32_t upper_y;} render_probe;
static bool capture(const sp_render_command *cmd,void *ctx){
    render_probe *p=(render_probe*)ctx;
    if(cmd->src_asset_id==3u&&(cmd->op==SP_RENDER_KEY||cmd->op==SP_RENDER_ALPHA)){
        p->rear_sprite++;
    }
    if(cmd->op==SP_RENDER_FILL&&cmd->width==2u&&cmd->dst_y==64&&cmd->height>8u)
        p->up_beam++;
    return true;
}
int main(void){
    sp_game *g;sp_game_config cfg;sp_game_snapshot snap;sp_input in={0};
    sp_fixed px,py;probe p;sp_view_config view;render_probe r;
    uint32_t i;int saw_rear=0,saw_below=0,saw_warning=0,saw_upward=0,saw_return=0;
    sp_game_config_default(&cfg);cfg.world_width=1024u;cfg.world_height=768u;
    CHECK(sp_game_init(mem,sizeof(mem),&cfg,&g)==SP_GAME_OK);
    in.pressed=SP_INPUT_CONFIRM;CHECK(sp_game_update(g,&in)==SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(g,true)==SP_GAME_OK);
    /* Spawn in the middle (front), then push player north. The Boss must
       overtake the player from below rather than become pinned to the wall. */
    CHECK(sp_game_debug_boss_spawn(g)==SP_GAME_OK);
    CHECK(sample(g,&p)==0&&p.found==1u);
    CHECK((p.boss.reserved&0x80u)==0u);
    for(i=0u;i<240u;++i){
        in=(sp_input){0};in.held=SP_INPUT_MOVE_UP;
        CHECK(sp_game_update(g,&in)==SP_GAME_OK);
        CHECK(sp_game_get_player_position(g,&px,&py)==SP_GAME_OK);
        CHECK(sample(g,&p)==0);
        if((p.boss.reserved&0x80u)!=0u)saw_rear=1;
        if((p.boss.reserved&0x80u)!=0u && p.boss.y>py+(24 * SP_GAME_FIXED_ONE))saw_below=1;
    }
    CHECK(saw_rear&&saw_below);
    CHECK(p.boss.y>=(48 * SP_GAME_FIXED_ONE));
    CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
    /* Render rear-facing row in the actual native action atlas. */
    memset(&view,0,sizeof(view));view.framebuffer_width=640;view.framebuffer_height=480;
    view.world_width=640;view.world_height=416;view.hud_height=64;
    view.assets.boss_r4_body_asset=3;view.assets.boss_asset=3u;view.assets.boss_r4_mist_asset=4u;view.assets.boss_r4_arcs_asset=5u;view.assets.boss_r4_glow_asset=6u;view.assets.color_key=0xf81fu;
    memset(&r,0,sizeof(r));
    CHECK(sp_game_view_emit(g,&snap,&view,capture,&r)==SP_VIEW_OK);
    CHECK(r.rear_sprite>=1u&&r.rear_sprite<=2u);
    /* Wait for the laser warning in rear mode; drawn line must terminate at
       boss center and extend NORTH from y=64, not extend down to the player. */
    for(i=0u;i<500u;++i){
        in=(sp_input){0};
        CHECK(sp_game_update(g,&in)==SP_GAME_OK);
        CHECK(sample(g,&p)==0);
        if((p.boss.reserved&0x80u) && p.upward>0u)saw_upward=1;
        if((p.boss.reserved&0x80u) && p.boss.sprite_id==1u){
            CHECK(sp_game_get_snapshot(g,&snap)==SP_GAME_OK);
            memset(&r,0,sizeof(r));
            CHECK(sp_game_view_emit(g,&snap,&view,capture,&r)==SP_VIEW_OK);
            CHECK(r.rear_sprite>=1u&&r.up_beam>=1u);
            saw_warning=1;break;
        }
    }
    CHECK(saw_warning && saw_upward);
    /* After the player leaves the north danger zone, Boss must return to its
       original front-facing (south-shooting) patrol without camera locking. */
    for(i=0u;i<300u;++i){
        in=(sp_input){0};in.held=SP_INPUT_MOVE_DOWN;
        CHECK(sp_game_update(g,&in)==SP_GAME_OK);
        CHECK(sample(g,&p)==0);
        CHECK(sp_game_get_player_position(g,&px,&py)==SP_GAME_OK);
        if(py>=320*SP_GAME_FIXED_ONE && (p.boss.reserved&0x80u)==0u){saw_return=1;break;}
    }
    CHECK(saw_return);
    puts("V7Y north-wall reroute, 96px rear sprite, northward danmaku/laser, front return: PASS");
    return 0;
}
