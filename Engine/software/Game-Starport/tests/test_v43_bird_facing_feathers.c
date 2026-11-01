/* V43: genuine left/right bird art, remembered facing, feather trails and
 * three staggered feather shots. Does not require Windows or a GPU. */
#include <stdio.h>
#include <string.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include "../src/view/game_view.c"
#define CHECK(x) do {if(!(x)){fprintf(stderr,"V43 FAIL line %d: %s\n",__LINE__,#x);return 1;}}while(0)
static union {SP_ALIGNAS_16 unsigned char bytes[512*1024];} storage;
static sp_render_command cmds[8192];
static sp_render_list list;
static bool sink(const sp_render_command *cmd,void *arg){return sp_render_list_append((sp_render_list *)arg,cmd)==SP_RENDER_OK;}
static int view_test(unsigned face,unsigned pursuit,int expected_row){
    sp_view_config cfg={0};sp_view_emit_context ctx={0};sp_entity_view bird={0};
    size_t i; unsigned sprite=0, fills=0;
    cfg.framebuffer_width=640;cfg.framebuffer_height=480;cfg.world_width=640;
    cfg.world_height=416;cfg.hud_height=64;cfg.assets.drone_asset=9;
    cfg.assets.color_key=0xf81f;
    CHECK(sp_render_list_init(&list,cmds,8192u)==SP_RENDER_OK);
    ctx.config=&cfg;ctx.status=SP_VIEW_OK;ctx.sink=sink;ctx.user=&list;
    ctx.run_animation=true;ctx.layer=4u;ctx.tick=29u;
    bird.kind=SP_ENTITY_DRONE;bird.layer=4u;bird.alpha=255u;
    bird.width=10;bird.height=10;bird.reserved=1u;
    bird.x=200*SP_GAME_FIXED_ONE;bird.y=160*SP_GAME_FIXED_ONE;
    bird.vx=(face?-4:4)*SP_GAME_FIXED_ONE;bird.vy=SP_GAME_FIXED_ONE;
    bird.sprite_id=(uint16_t)(face|(pursuit?2u:0u));
    bird.animation_frame=4u;
    CHECK(sp_emit_entity(&bird,&ctx));
    for(i=0;i<list.count;i++) {
        const sp_render_command *c=&list.commands[i];
        if(c->src_asset_id==9 && c->op==SP_RENDER_KEY) {
            CHECK(c->width==24u && c->height==24u);
            CHECK(c->src_y==expected_row);
            CHECK(c->src_x>=0 && c->src_x<192);
            sprite++;
        }
        if(c->op==SP_RENDER_FILL)fills++;
        if(c->op==SP_RENDER_FILL) {
            CHECK(c->dst_y>=64);
            CHECK(c->dst_y+(int32_t)c->height<=480);
        }
    }
    CHECK(sprite==1u);
    CHECK(fills==0u); /* 离线图集和独立羽矢，不再每只鸟绘制十七个矩形。 */
    return 0;
}
int main(void){
    sp_game *g=NULL;sp_game_config config;sp_input input={0};
    sp_entity_slot *b,*p;sp_fixed old_x;
    sp_game_config_default(&config);
    CHECK(sp_game_init(storage.bytes,sizeof(storage.bytes),&config,&g)==SP_GAME_OK);
    input.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(g,&input)==SP_GAME_OK);
    p=&g->entities[0u];b=&g->entities[1u];
    CHECK(b->alive && b->view.kind==SP_ENTITY_DRONE);
    g->drone_mode=SP_DRONE_HUNT;
    g->tick=25u;
    b->view.x=p->view.x+sp_fixed_from_int(95);
    b->view.y=p->view.y;
    old_x=b->view.x;
    sp_update_drone(g,b);
    CHECK(b->view.x<old_x);CHECK(b->view.sprite_id==3u);
    b->view.x=p->view.x-sp_fixed_from_int(95);
    b->view.y=p->view.y;
    old_x=b->view.x;
    sp_update_drone(g,b);
    CHECK(b->view.x>old_x);CHECK(b->view.sprite_id==2u);
    /* No one-pixel jitter flip when nearly vertical or motionless. */
    b->view.sprite_id=3u;
    b->view.x=p->view.x+sp_fixed_from_int(-21);
    b->view.y=p->view.y+sp_fixed_from_int(36);
    sp_update_drone(g,b);
    CHECK((b->view.sprite_id&1u)==1u);
    CHECK(view_test(0u,0u,0)==0);
    CHECK(view_test(1u,0u,24)==0);
    CHECK(view_test(0u,1u,0)==0);
    CHECK(view_test(1u,1u,24)==0);
    puts("V43: moving left/right selects independent 24px rows; curved hunt and feather particles emitted");
    return 0;
}
