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
  st->view.x=player->view.x+sp_fixed_from_int(160);
  st->view.y=player->view.y;
  sp_grid_rebuild_enemies(g);
  CHECK(st->view.sprite_id==0&&sp_nearest_enemy(g,player)==st);
  CHECK(sp_nearest_enemy_gridded(g,player)==st);
  oldx=st->view.x; oldy=st->view.y;
  st->behavior_timer=1;sp_update_enemies(g);
  CHECK(st->view.sprite_id==1&&st->behavior_timer==SP_STEALTH_WARNING_TICKS);
  CHECK(st->view.x==oldx&&st->view.y==oldy);
  for(i=0;i<SP_STEALTH_WARNING_TICKS;i++) {
    CHECK(sp_nearest_enemy(g,player)==st);
    CHECK(sp_nearest_enemy_gridded(g,player)==st);
    CHECK(sp_grid_find_target(g,st,0)==st);
    CHECK(st->view.alpha==UINT8_MAX);
    sp_update_enemies(g);
    if(i+1u<SP_STEALTH_WARNING_TICKS) {
      CHECK(st->view.sprite_id==1);
      CHECK(st->view.x==oldx&&st->view.y==oldy);
      CHECK(count_fx(g,SP_SPRITE_STEALTH_CLOAK_IN)==0u);
    }
  }
  CHECK(st->view.sprite_id==0&&st->behavior_timer==SP_STEALTH_BLINK_INTERVAL_TICKS);
  CHECK(sp_nearest_enemy(g,player)==st);
  CHECK(st->view.x!=oldx || st->view.y!=oldy);
  { sp_fixed dx = st->view.x - oldx; if (dx < 0) dx = -dx;
    sp_fixed dy = st->view.y - oldy; if (dy < 0) dy = -dy;
    CHECK(dx > sp_fixed_from_int(10) || dy > sp_fixed_from_int(10)); }
  CHECK(count_fx(g,SP_SPRITE_STEALTH_CLOAK_IN)==1u);
  CHECK(count_fx(g,SP_SPRITE_STEALTH_CLOAK_OUT)==1u);
  /* A wounded hunter remains targetable and keeps the same blink cycle. */
  st->view.hp=6;sp_damage_enemy(g,st,1);
  CHECK(st->view.sprite_id==0&&st->view.hp==5);
  for(i=0;i<SP_STEALTH_BLINK_INTERVAL_TICKS-1u;i++) {
    sp_update_enemies(g);
    CHECK(st->view.sprite_id==0);
    CHECK(sp_nearest_enemy(g,player)==st);
    CHECK(count_fx(g,SP_SPRITE_STEALTH_CLOAK_IN)==1u);
  }
  sp_update_enemies(g);
  CHECK(st->view.sprite_id==1&&st->behavior_timer==SP_STEALTH_WARNING_TICKS);
  player->view.x=st->view.x+sp_fixed_from_int(160);
  player->view.y=st->view.y;
  for(i=0;i<SP_STEALTH_WARNING_TICKS;i++) sp_update_enemies(g);
  CHECK(st->view.sprite_id==0&&st->view.hp==5);
  CHECK(count_fx(g,SP_SPRITE_STEALTH_CLOAK_IN)==2u);
  CHECK(count_fx(g,SP_SPRITE_STEALTH_CLOAK_OUT)==2u);
  puts("blink hunter: always targetable, full warning, blink interval, wounded cycle OK");
  return 0;
}
