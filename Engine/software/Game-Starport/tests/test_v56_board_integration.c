/* Exercise the real shared runtime, including controller semantics and RGB565
 * output. Private access creates genuine defeat/upgrade states without waiting
 * five minutes; all transitions and draws use production code. */
#include "../src/core/game.c"
#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include "starport_commands.h"
#include <stdio.h>
#include <stdlib.h>

#define CHECK(c) do {if(!(c)){fprintf(stderr,"integration %d: %s\n",__LINE__,#c);return 1;}}while(0)
static SP_ALIGNAS_16 uint8_t storage[512u*1024u];
static uint8_t packed[SP_ASSET_PACK_CAPACITY],texture_bytes[SP_ASSET_TEXTURE_CAPACITY];
static uint8_t frame[SP_SCREEN_W*SP_SCREEN_H*2u],frozen[sizeof(frame)];
static sp_texture textures[SP_ASSET_COUNT],gpu_textures[SP_TEXTURE_COUNT];
static starport_sprite_bounds bounds;
static engine_rect_command_t wire[SP_COMMAND_CAPACITY];
static sp_render_command command_buffer[SP_COMMAND_CAPACITY];
static sp_runtime r;
static sp_render_list list;
static const char *folder;
static unsigned peak_commands;

static int step(uint32_t pressed,uint32_t held)
{
    sp_input input={0};input.pressed=pressed;input.held=held;
    sp_runtime_input(&r,input);
    CHECK(sp_runtime_step(&r)==0);
    return 0;
}

static int start(void)
{
    CHECK(sp_runtime_init(&r,storage,sizeof(storage))==0);
    CHECK(step(SP_INPUT_CONFIRM,0)==0);
    CHECK(sp_game_debug_set_ghost(r.game,true)==SP_GAME_OK);
    for(unsigned i=0;i<32u;++i)CHECK(step(0,0)==0);
    return 0;
}

static int draw(const char *name)
{
    sp_surface surface={frame,SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2u,sizeof(frame)};
    sp_asset_registry assets={textures,SP_ASSET_COUNT};
    CHECK(sp_runtime_render(&r,&list)==0);
    CHECK(sp_sw_execute(&surface,&assets,&list)==SP_RENDER_OK);
    CHECK(starport_encode_rects(&list,gpu_textures,&bounds,wire,SP_COMMAND_CAPACITY)==0);
    if(list.count>peak_commands)peak_commands=(unsigned)list.count;
    for(size_t i=0;i<list.count;++i) {
        CHECK(list.commands[i].op>=SP_RENDER_FILL && list.commands[i].op<=SP_RENDER_ALPHA);
        CHECK(list.commands[i].flags<=SP_RENDER_FLAG_KEY_ENABLE);
    }
    if(folder && name) {
        char path[1024];FILE *f;
        snprintf(path,sizeof(path),"%s/%s.rgb565",folder,name);
        f=fopen(path,"wb");CHECK(f);
        CHECK(fwrite(frame,1,sizeof(frame),f)==sizeof(frame));fclose(f);
    }
    return 0;
}

static int controls(void)
{
    uint8_t unlocked;uint8_t mode;
    CHECK(start()==0);mode=r.snapshot.drone_mode;
    CHECK(step(SP_INPUT_CANCEL,0)==0 && r.snapshot.drone_mode==mode);
    CHECK(sp_game_debug_evolve(r.game,SP_UPGRADE_HUNT_DRONE,false,&unlocked)==SP_GAME_OK && unlocked);
    CHECK(step(SP_INPUT_CANCEL,0)==0);
    CHECK(r.snapshot.drone_hunt_unlocked && r.snapshot.drone_mode==SP_DRONE_ORBIT);
    CHECK(r.snapshot.drone_switch_ticks==18u);
    for(unsigned i=0;i<30u;++i)CHECK(step(0,SP_INPUT_CANCEL)==0);
    CHECK(r.snapshot.drone_mode==SP_DRONE_ORBIT);
    CHECK(step(SP_INPUT_CANCEL,0)==0 && r.snapshot.drone_mode==SP_DRONE_HUNT);
    CHECK(step(SP_INPUT_PAUSE,0)==0 && r.snapshot.phase==SP_GAME_PHASE_PAUSED);
    CHECK(step(SP_INPUT_CANCEL,0)==0 && r.snapshot.phase==SP_GAME_PHASE_RUNNING);
    CHECK(r.snapshot.drone_mode==SP_DRONE_HUNT);
    CHECK(step(SP_INPUT_HOME|SP_INPUT_CONFIRM,0)==0 && r.snapshot.phase==SP_GAME_PHASE_TITLE);
    CHECK(!r.snapshot.drone_hunt_unlocked && !r.snapshot.boss_assembly_active);
    CHECK(r.view.title_exit_fade==0u && r.view.title_animation_tick==1u);
    CHECK(draw("title_preserved")==0);
    CHECK(step(SP_INPUT_CONFIRM,0)==0 && r.snapshot.phase==SP_GAME_PHASE_RUNNING);
    r.game->phase=SP_GAME_PHASE_UPGRADE;
    CHECK(step(SP_INPUT_CANCEL,0)==0 && r.snapshot.phase==SP_GAME_PHASE_UPGRADE);
    CHECK(step(SP_INPUT_HOME,0)==0 && r.snapshot.phase==SP_GAME_PHASE_TITLE);
    CHECK(step(SP_INPUT_CONFIRM,0)==0);
    CHECK(step(SP_INPUT_PAUSE,0)==0);
    CHECK(step(SP_INPUT_HOME,0)==0 && r.snapshot.phase==SP_GAME_PHASE_TITLE);
    puts("CONTROLS_PASS B=upgrade_gated_edge_toggle B_paused=continue Xbox=title_from_run_upgrade_pause");
    return 0;
}

static int menus_and_boss(void)
{
    CHECK(start()==0);
    /* Frozen pause is checked with the complete native render, not command counts. */
    r.game->score=1234567890u;r.view.debug.sprites=12345u;
    CHECK(step(SP_INPUT_PAUSE,0)==0);
    CHECK(draw("pause")==0);memcpy(frozen,frame,sizeof(frame));
    uint64_t tick=r.snapshot.tick;
    for(unsigned i=0;i<12u;++i)CHECK(step(0,0)==0);
    CHECK(r.snapshot.tick==tick && draw(NULL)==0 && !memcmp(frozen,frame,sizeof(frame)));
    CHECK(step(SP_INPUT_CANCEL,0)==0);
    unsigned spawned=0;
    for(unsigned i=0;i<80u;++i) {
        int32_t x=sp_fixed_to_int(r.game->entities[0].view.x)-400+(int32_t)(i%10u)*80;
        int32_t y=sp_fixed_to_int(r.game->entities[0].view.y)-190+(int32_t)(i/10u)*48;
        if(sp_spawn_enemy_at(r.game,(sp_entity_kind)(SP_ENTITY_CHASER+i%3u),i,x,y))++spawned;
    }
    CHECK(spawned>16u && sp_game_debug_boss_spawn(r.game)==SP_GAME_OK);
    r.game->fire_cooldown=UINT16_MAX;
    for(unsigned i=0;i<=SP_BOSS_ASSEMBLY_TICKS;++i) {
        CHECK(step(0,0)==0);
        if(i%12u==0u) {
            char name[64];snprintf(name,sizeof(name),"assembly_%03u",i);
            CHECK(draw(name)==0);
        }
    }
    CHECK(!r.snapshot.boss_assembly_active);
    CHECK(sp_game_debug_boss_phase(r.game,2)==SP_GAME_OK);
    for(unsigned i=0;i<190u;++i)CHECK(step(0,0)==0);
    CHECK(draw("boss_phase_2")==0 && r.snapshot.boss_bullet_count>0u);
    CHECK(step(SP_INPUT_PAUSE,0)==0 && draw("boss_pause")==0);
    CHECK(step(SP_INPUT_CANCEL,0)==0);
    CHECK(sp_game_debug_boss_kill(r.game)==SP_GAME_OK);
    for(unsigned i=0;i<70u;++i)CHECK(step(0,0)==0);
    CHECK(r.snapshot.phase==SP_GAME_PHASE_SETTLEMENT && r.snapshot.boss_victory);
    CHECK(draw("victory")==0);
    CHECK(step(SP_INPUT_HOME,0)==0 && r.snapshot.phase==SP_GAME_PHASE_TITLE);
    CHECK(start()==0);
    CHECK(sp_game_debug_set_ghost(r.game,false)==SP_GAME_OK);
    r.game->player_invincible=0;
    sp_hurt_player(r.game,&r.game->entities[0],1000,0);
    for(unsigned i=0;i<70u;++i)CHECK(step(0,0)==0);
    CHECK(r.snapshot.phase==SP_GAME_PHASE_SETTLEMENT && !r.snapshot.player_hp);
    CHECK(draw("defeat")==0);
    CHECK(step(SP_INPUT_HOME,0)==0 && r.snapshot.phase==SP_GAME_PHASE_TITLE);
    printf("NATIVE_RENDER_PASS 960x540 peak_commands=%u frozen_pause=identical source_mobs=%u real_victory_defeat=pass\n",peak_commands,spawned);
    return 0;
}

int main(int argc,char **argv)
{
    FILE *f;size_t bytes;
    CHECK(argc>=2);folder=argc>2?argv[2]:NULL;
    f=fopen(argv[1],"rb");CHECK(f);bytes=fread(packed,1,sizeof(packed),f);fclose(f);
    CHECK(sp_assets_load(packed,bytes,texture_bytes,sizeof(texture_bytes),textures)==0);
    CHECK(starport_prepare_sprite_bounds(textures,&bounds)==0);
    for(unsigned i=0;i<SP_ASSET_COUNT;++i) {
        gpu_textures[i]=textures[i];
        gpu_textures[i].pixels=(const uint8_t *)(uintptr_t)(0x06000000u+(textures[i].pixels-texture_bytes));
    }
    CHECK(sp_render_list_init(&list,command_buffer,SP_COMMAND_CAPACITY)==SP_RENDER_OK);
    CHECK(controls()==0);CHECK(menus_and_boss()==0);
    return 0;
}
