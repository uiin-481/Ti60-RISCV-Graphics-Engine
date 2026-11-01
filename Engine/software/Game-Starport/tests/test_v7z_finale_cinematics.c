/* 古蜀限时终局：无杂兵、四层晦蚀入场与转身、确定性和胜利结算。 */
#include "sp/game.h"
#include "sp/game_view.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>
#define CHECK(a) do { if(!(a)){fprintf(stderr,"V7Z FAIL %d: %s\n",__LINE__,#a);return 1;} }while(0)
static SP_ALIGNAS_16 unsigned char m1[512u*1024u],m2[512u*1024u];
typedef struct probe { unsigned ordinary,boss,bullets;sp_entity_view unit; } probe;
static bool visit(const sp_entity_view *e,void *arg){
    probe*p=(probe*)arg;
    if(e->kind>=SP_ENTITY_CHASER && e->kind<=SP_ENTITY_ARMORED)++p->ordinary;
    if(e->kind==SP_ENTITY_STEALTH)++p->ordinary;
    if(e->kind==SP_ENTITY_BOSS){++p->boss;p->unit=*e;}
    if(e->kind==SP_ENTITY_BOSS_BULLET)++p->bullets;
    return true;
}
static int sample(sp_game*g,probe*p){memset(p,0,sizeof(*p));CHECK(sp_game_visit_entities(g,visit,p)==SP_GAME_OK);return 0;}
typedef struct drawprobe{unsigned patches,alpha;unsigned seen;} drawprobe;
static bool draw_visit(const sp_render_command*c,void*a){
    drawprobe*p=a;
    if(c->src_asset_id>=77u&&c->src_asset_id<=80u&&(c->op==SP_RENDER_KEY||c->op==SP_RENDER_ALPHA)){
        ++p->patches;p->seen|=1u<<(c->src_asset_id-77u);p->alpha+=c->op==SP_RENDER_ALPHA;
        if(c->width==0u||c->height==0u)return false;
    }
    return true;
}
static int view_cinematic(sp_game*g,uint32_t row){
    sp_game_snapshot sn;sp_view_config v;drawprobe dp;
    (void)row;memset(&v,0,sizeof(v));memset(&dp,0,sizeof(dp));
    v.framebuffer_width=960;v.framebuffer_height=540;
    v.world_width=960;v.world_height=476;v.hud_height=64;
    v.assets.boss_r4_body_asset=77;v.assets.boss_asset=77;v.assets.boss_r4_mist_asset=78;
    v.assets.boss_r4_arcs_asset=79;v.assets.boss_r4_glow_asset=80;
    v.assets.color_key=0xf81fu;
    CHECK(sp_game_get_snapshot(g,&sn)==SP_GAME_OK);
    CHECK(sp_game_view_emit(g,&sn,&v,draw_visit,&dp)==SP_VIEW_OK);
    if(sn.boss_entry_elapsed==0u && (sn.boss_pattern_tick==0u)) {CHECK(dp.patches==0u);}
    else {CHECK(dp.patches>=4u && dp.patches<=6u);CHECK(dp.seen==15u);CHECK(dp.alpha>0u);}
    return 0;
}
int main(void){
    sp_game_config cfg;sp_game *a,*b;sp_input in={0};sp_game_snapshot sa,sb;
    probe p;unsigned t,turns=0,frames=0;
    sp_game_config_default(&cfg);
    cfg.run_ticks=24u;cfg.world_width=1024;cfg.world_height=768;
    CHECK(sp_game_init(m1,sizeof(m1),&cfg,&a)==SP_GAME_OK);
    CHECK(sp_game_init(m2,sizeof(m2),&cfg,&b)==SP_GAME_OK);
    in.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(a,&in)==SP_GAME_OK && sp_game_update(b,&in)==SP_GAME_OK);
    in.pressed=0;
    for(t=0;t<24u;++t){
        CHECK(sp_game_update(a,&in)==SP_GAME_OK && sp_game_update(b,&in)==SP_GAME_OK);
        CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
        CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK);
        CHECK(sa.state_hash==sb.state_hash);
    }
    CHECK(sa.remaining_ticks==0u && sa.phase==SP_GAME_PHASE_RUNNING);
    CHECK(sa.boss_mode==1u && sa.boss_hp==1600u);
    CHECK(sample(a,&p)==0 && p.boss==1u && p.ordinary==0u && p.bullets==0u);
    CHECK((p.unit.reserved>>8)==7u && p.unit.animation_frame<8u);
    CHECK(view_cinematic(a,2u)==0);
    for(t=0;t<95u;++t){
        CHECK(sp_game_update(a,&in)==SP_GAME_OK && sp_game_update(b,&in)==SP_GAME_OK);
        CHECK(sample(a,&p)==0 && p.ordinary==0u && p.bullets==0u);
    }
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.phase==SP_GAME_PHASE_RUNNING && sa.remaining_ticks==0u);
    /* Boss can now shoot, and ordinary mobs must stay gone indefinitely. */
    for(t=0;t<130u;++t){
        CHECK(sp_game_update(a,&in)==SP_GAME_OK && sp_game_update(b,&in)==SP_GAME_OK);
        CHECK(sample(a,&p)==0 && p.ordinary==0u && p.boss==1u);
    }
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(b,&sb)==SP_GAME_OK && sa.state_hash==sb.state_hash);
    /* A game with the player against the north wall must show at least
       one 8-frame front->rear intermediate turn before firing north. */
    CHECK(sp_game_debug_set_ghost(a,true)==SP_GAME_OK);
    for(t=0;t<290u;++t){
        in.held=SP_INPUT_MOVE_UP;
        CHECK(sp_game_update(a,&in)==SP_GAME_OK);
        CHECK(sample(a,&p)==0);
        if((p.unit.reserved>>8)==6u){
            ++turns;
            CHECK(p.unit.animation_frame<8u);
            if(p.unit.animation_frame>0u)++frames;
            CHECK(view_cinematic(a,(p.unit.reserved&0x40u)?1u:0u)==0);
        }
        CHECK(p.ordinary==0u);
    }
    CHECK(turns>=8u && frames>0u);
    CHECK(sp_game_debug_boss_kill(a)==SP_GAME_OK);
    in.held=0u;
    for(t=0;t<48u;++t)CHECK(sp_game_update(a,&in)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK);
    CHECK(sa.boss_victory==1u && sa.phase==SP_GAME_PHASE_SETTLEMENT);
    puts("V7Z timed finale, no adds, eight-frame intro/turn, RGB565 view, determinism, victory: PASS");
    return 0;
}
