#include "enemy_geometry_checks.h"
/* Exercise the production pack, view, software renderer and fixed-tick runtime.
 * Internal state access is limited to arranging endgame/upgrade screenshots. */
#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include "../src/core/game.c"
#include <stdio.h>
#include <stdlib.h>

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"PORT FAIL %d: %s\n",__LINE__,#x); exit(1); } } while (0)
static SP_ALIGNAS_16 uint8_t storage[512*1024];
static uint8_t pack[SP_ASSET_PACK_CAPACITY], pixels[SP_ASSET_TEXTURE_CAPACITY];
static uint8_t framebuffer[SP_SCREEN_W*SP_SCREEN_H*2];
static sp_texture textures[SP_ASSET_COUNT];
static sp_render_command buffer[SP_COMMAND_CAPACITY];
static sp_runtime runtime;
static sp_render_list list;
static const char *output;

static void frame(const char *name)
{
    sp_surface surface={framebuffer,SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2,sizeof(framebuffer)};
    sp_asset_registry assets={textures,SP_ASSET_COUNT};
    CHECK(sp_runtime_render(&runtime,&list)==0);
    CHECK(list.count>0 && list.count<SP_COMMAND_CAPACITY);
    CHECK(sp_sw_execute(&surface,&assets,&list)==SP_RENDER_OK);
    printf("FRAME %s phase=%u tick=%llu commands=%u enemies=%u projectiles=%u hash=%08x\n",
           name,(unsigned)runtime.snapshot.phase,(unsigned long long)runtime.snapshot.tick,
           (unsigned)list.count,runtime.snapshot.active_enemies,runtime.snapshot.active_projectiles,
           runtime.snapshot.state_hash);
    if (output) {
        char path[1024]; FILE *file;
        snprintf(path,sizeof(path),"%s/%s.rgb565",output,name);
        file=fopen(path,"wb"); CHECK(file);
        CHECK(fwrite(framebuffer,1,sizeof(framebuffer),file)==sizeof(framebuffer)); fclose(file);
    }
}

static void step(uint32_t held, uint32_t pressed)
{
    sp_runtime_input(&runtime,(sp_input){held,pressed,0});
    CHECK(sp_runtime_step(&runtime)==0);
}

int main(int argc,char **argv)
{
    FILE *file; size_t size; unsigned tick; uint16_t spawned;
    CHECK(argc>=2);
    output=argc>2 ? argv[2] : NULL;
    file=fopen(argv[1],"rb"); CHECK(file);
    size=fread(pack,1,sizeof(pack),file); fclose(file);
    CHECK(sp_assets_load(pack,size,pixels,sizeof(pixels),textures)==0);
    CHECK(textures[ASSET_TITLE_BACKGROUND].width==960 && textures[ASSET_TITLE_BACKGROUND].height==540);
    CHECK(textures[ASSET_BURST_WAVE].width==2560);
    CHECK(sp_assets_load(pack,size-1,pixels,sizeof(pixels),textures)!=0);
    pack[size-1]^=1;
    CHECK(sp_assets_load(pack,size,pixels,sizeof(pixels),textures)!=0);
    pack[size-1]^=1;
    CHECK(sp_runtime_init(&runtime,storage,sizeof(storage))==0);
    CHECK(runtime.config.world_width==1024 && runtime.config.world_height==768);
    CHECK(runtime.config.max_enemies==SP_RUNTIME_MAX_ENEMIES);
    CHECK(sp_render_list_init(&list,buffer,SP_COMMAND_CAPACITY)==SP_RENDER_OK);
    for (tick=0;tick<24;++tick) step(0,0);
    frame("title");
    step(0,SP_INPUT_CONFIRM);
    CHECK(sp_game_debug_set_ghost(runtime.game,true)==SP_GAME_OK);
    CHECK(test_spawn_batch(runtime.game,SP_ENTITY_CHASER,50,&spawned));
    CHECK(test_spawn_batch(runtime.game,SP_ENTITY_ARMORED,8,&spawned));
    CHECK(test_spawn_batch(runtime.game,SP_ENTITY_STEALTH,8,&spawned));
    for (tick=0;tick<180;++tick) {
        step((tick<80)?SP_INPUT_MOVE_RIGHT:SP_INPUT_MOVE_LEFT,tick==50?SP_INPUT_FOCUS:0);
        if (sp_game_get_phase(runtime.game)==SP_GAME_PHASE_UPGRADE) CHECK(sp_game_select_upgrade(runtime.game,0)==SP_GAME_OK);
        CHECK(sp_runtime_render(&runtime,&list)==0);
    }
    frame("battle");
    step(SP_INPUT_MOVE_RIGHT,SP_INPUT_BURST|SP_INPUT_FOCUS); frame("burst_dash");
    runtime.hitstop.frozen_ticks=0;
    step(0,SP_INPUT_PAUSE); frame("pause");
    CHECK(runtime.snapshot.phase==SP_GAME_PHASE_PAUSED);
    step(0,SP_INPUT_PAUSE);
    runtime.game->experience=runtime.game->experience_to_next;
    step(0,0); frame("upgrade");
    CHECK(runtime.snapshot.phase==SP_GAME_PHASE_UPGRADE);
    step(0,SP_INPUT_MOVE_RIGHT); step(0,SP_INPUT_CONFIRM);
    CHECK(sp_game_get_phase(runtime.game)==SP_GAME_PHASE_RUNNING);
    runtime.game->remaining_ticks=1;
    CHECK(sp_game_debug_set_ghost(runtime.game,false)==SP_GAME_OK);
    runtime.hitstop.frozen_ticks=0;
    step(0,0); frame("boss_entry");
    CHECK(runtime.snapshot.boss_hp>0 && runtime.snapshot.remaining_ticks==0);
    CHECK(sp_game_debug_set_ghost(runtime.game,true)==SP_GAME_OK);
    for (tick=0;tick<240;++tick) { step(0,0); CHECK(sp_runtime_render(&runtime,&list)==0); }
    frame("boss_phase1");
    CHECK(sp_game_debug_boss_phase(runtime.game,2)==SP_GAME_OK);
    for (tick=0;tick<240;++tick) { step(SP_INPUT_MOVE_DOWN,0); CHECK(sp_runtime_render(&runtime,&list)==0); }
    frame("boss_phase2");
    CHECK(sp_game_debug_boss_phase(runtime.game,3)==SP_GAME_OK);
    for (tick=0;tick<240;++tick) { step(SP_INPUT_MOVE_UP,0); CHECK(sp_runtime_render(&runtime,&list)==0); }
    frame("boss_phase3");
    CHECK(sp_game_debug_boss_kill(runtime.game)==SP_GAME_OK);
    for (tick=0;tick<180;++tick) step(0,0);
    frame("victory");
    CHECK(runtime.snapshot.phase==SP_GAME_PHASE_SETTLEMENT && runtime.snapshot.boss_victory);
    step(0,SP_INPUT_RESTART); frame("restart");
    CHECK(runtime.snapshot.phase==SP_GAME_PHASE_TITLE);
    step(0,SP_INPUT_CONFIRM);
    {
        /* 一次生成超过上限会报容量不足；单次数量本身不能超过核心容量。 */
        sp_game_status status=SP_GAME_OK;
        unsigned total=0;
        while (total<=SP_RUNTIME_MAX_ENEMIES && status==SP_GAME_OK) {
            status=sp_game_debug_spawn_enemies(runtime.game,SP_ENTITY_STEALTH,64,&spawned);
            total+=spawned;
            if (status==SP_GAME_CAPACITY && spawned==0) break;
        }
        CHECK(status==SP_GAME_CAPACITY);
        spawned=(uint16_t)total;
    }
    CHECK(spawned>0 && spawned<=SP_RUNTIME_MAX_ENEMIES && test_enemy_spacing(runtime.game));
    for (tick=0;tick<10;++tick) step(0,0);
    CHECK(sp_game_get_snapshot(runtime.game,&runtime.snapshot)==SP_GAME_OK);
    CHECK(runtime.snapshot.active_enemies<=SP_RUNTIME_MAX_ENEMIES);
    /* Full five-minute simulation time, with test invulnerability only. */
    CHECK(sp_runtime_init(&runtime,storage,sizeof(storage))==0);
    step(0,SP_INPUT_CONFIRM);
    runtime.game->player_invincible=60000;
    unsigned active_ticks=0;
    for (tick=0;tick<36000 && active_ticks<18000;++tick) {
        unsigned frozen=runtime.hitstop.frozen_ticks;
        if (sp_game_get_phase(runtime.game)==SP_GAME_PHASE_UPGRADE)
            CHECK(sp_game_select_upgrade(runtime.game,tick%3)==SP_GAME_OK);
        step(1u<<((tick/240)%4),tick%600==0?SP_INPUT_BURST:0);
        if (!frozen) ++active_ticks;
        CHECK(runtime.game->remaining_ticks==18000-active_ticks);
    }
    CHECK(sp_game_get_snapshot(runtime.game,&runtime.snapshot)==SP_GAME_OK);
    CHECK(active_ticks==18000 && runtime.snapshot.boss_hp>0 && runtime.snapshot.active_enemies==0);
    puts("STARPORT_PORT_PASS pack corruption, all phases, shared runtime and real RGB565 frames");
    return 0;
}
