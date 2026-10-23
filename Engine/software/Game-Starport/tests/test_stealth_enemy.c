#include <stdio.h>
#include <string.h>
#include "../src/core/game.c"
#include "sp/aligned_storage.h"
#define CHECK(x) do { if(!(x)) {fprintf(stderr,"FAIL:%d %s\n",__LINE__,#x);return 1;} }while(0)
typedef union { SP_ALIGNAS_16 unsigned char bytes[512*1024]; } storage;
static storage store;
static unsigned count_fx(const sp_game *g, uint16_t sprite_id) {
  unsigned n=0; uint32_t i;
  for(i=1;i<SP_GAME_MAX_ENTITIES;i++)
    if(g->entities[i].alive && !g->entities[i].pending_destroy &&
       g->entities[i].view.kind==SP_ENTITY_EXPLOSION && g->entities[i].view.sprite_id==sprite_id) ++n;
  return n;
}
int main(void) {
  sp_game *g=NULL; sp_game_config cfg; sp_input start={0}; uint16_t added=0;
  sp_entity_slot *st=NULL; sp_entity_slot *player; sp_entity_slot *drone=NULL;
  uint32_t i; sp_fixed oldx, oldy;
  sp_game_config_default(&cfg);cfg.world_width=1024;cfg.world_height=768;
  CHECK(sp_game_init(store.bytes,sizeof(store.bytes),&cfg,&g)==SP_GAME_OK);
  start.pressed=SP_INPUT_CONFIRM;CHECK(sp_game_update(g,&start)==SP_GAME_OK);
  CHECK(sp_game_debug_spawn_enemies(g,SP_ENTITY_STEALTH,1,&added)==SP_GAME_OK&&added==1);
  for(i=1;i<SP_GAME_MAX_ENTITIES;i++) {
    if(g->entities[i].alive && g->entities[i].view.kind==SP_ENTITY_STEALTH) st=&g->entities[i];
    if(g->entities[i].alive && g->entities[i].view.kind==SP_ENTITY_DRONE) drone=&g->entities[i];
  }
  CHECK(st&&drone);
  player=&g->entities[SP_PLAYER_SLOT];
  st->view.x=player->view.x+sp_fixed_from_int(46);
  st->view.y=player->view.y;
  sp_grid_rebuild_enemies(g);
  CHECK(st->view.sprite_id==0&&sp_nearest_enemy(g,player,true)==st);
  st->behavior_timer=1;sp_update_enemies(g);
  CHECK(st->view.sprite_id==1&&sp_nearest_enemy(g,player,true)==st);
  st->behavior_timer=1;sp_update_enemies(g);
  CHECK(st->view.sprite_id==2&&sp_nearest_enemy(g,player,true)==NULL);
  CHECK(count_fx(g, SP_SPRITE_STEALTH_CLOAK_IN) >= 1u);
  oldx=st->view.x; oldy=st->view.y;
  st->behavior_timer=1;sp_update_enemies(g);
  CHECK(st->view.sprite_id==2&&sp_nearest_enemy(g,player,true)==NULL);
  CHECK(st->view.x!=oldx || st->view.y!=oldy);
  { sp_fixed dx = st->view.x - oldx; if (dx < 0) dx = -dx;
    sp_fixed dy = st->view.y - oldy; if (dy < 0) dy = -dy;
    CHECK(dx > sp_fixed_from_int(10) || dy > sp_fixed_from_int(10)); }
  CHECK(count_fx(g, SP_SPRITE_STEALTH_CLOAK_OUT) >= 1u);
  CHECK(sp_nearest_enemy(g,player,false)==st);
  sp_grid_rebuild_enemies(g);
  CHECK(sp_grid_find_target(g,st,INT64_C(1024),false)==st);
  CHECK(sp_grid_find_target(g,st,INT64_C(1024),true)==NULL);
  st->view.hp=6;sp_damage_enemy(g,st,1);
  CHECK(st->view.sprite_id==3&&st->view.hp==5);
  CHECK(count_fx(g, SP_SPRITE_STEALTH_CLOAK_OUT) >= 2u);
  CHECK(sp_nearest_enemy(g,player,true)==st);
  st->behavior_timer=0;sp_update_enemies(g);
  CHECK(st->view.sprite_id==3);
  puts("stealth: warning -> cloak FX -> blink -> persistent cloak -> low HP reveal OK");
  return 0;
}
