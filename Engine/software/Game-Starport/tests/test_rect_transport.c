#include "enemy_geometry_checks.h"
#include "sp/runtime.h"
#include "sp/aligned_storage.h"
#include "starport_commands.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define CHECK(x) do {if(!(x)){fprintf(stderr,"TRANSPORT_FAIL line=%d\n",__LINE__);exit(1);}}while(0)
static SP_ALIGNAS_16 unsigned char storage[512*1024];
static unsigned char pack[SP_ASSET_PACK_CAPACITY],pixels[SP_ASSET_TEXTURE_CAPACITY];
static unsigned char expected[SP_SCREEN_W*SP_SCREEN_H*2],actual[sizeof(expected)];
static sp_texture textures[SP_ASSET_COUNT],board[SP_ASSET_COUNT];
static sp_render_command commands[SP_COMMAND_CAPACITY],decoded[SP_COMMAND_CAPACITY];
static engine_rect_command_t wire[SP_COMMAND_CAPACITY];
static sp_runtime runtime;
static starport_sprite_bounds sprite_bounds;
static sp_render_list list;
static unsigned frames;
static unsigned sprite_cases;

static void compare(void)
{
    sp_asset_registry registry={textures,SP_ASSET_COUNT};
    sp_surface a={expected,SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2,sizeof(expected)};
    sp_surface b={actual,SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2,sizeof(actual)};
    CHECK(starport_encode_rects(&list,board,&sprite_bounds,wire,SP_COMMAND_CAPACITY)==0);
    for(size_t i=0;i<list.count;i++) {
        const engine_rect_command_t *r=&wire[i];
        CHECK(r->reserved==0);
        decoded[i]=(sp_render_command){.op=(sp_render_op)r->op,.flags=r->flags,
            .src_x=r->source_x,.src_y=r->source_y,.dst_x=r->destination_x,.dst_y=r->destination_y,
            .width=r->width,.height=r->height,.fill_color=(uint16_t)r->color,.color_key=(uint16_t)r->key,.alpha=(uint8_t)r->alpha};
        if(r->op!=SP_RENDER_FILL) {
            unsigned asset=0;
            while(asset<SP_ASSET_COUNT && (uintptr_t)board[asset].pixels!=r->source) asset++;
            CHECK(asset<SP_ASSET_COUNT);
            CHECK(r->source_stride==board[asset].pitch_bytes && r->source_width==board[asset].width && r->source_height==board[asset].height);
            decoded[i].src_asset_id=asset;
        }
    }
    sp_render_list other={decoded,SP_COMMAND_CAPACITY,list.count,SP_RENDER_OK};
    memset(expected,0x5a,sizeof(expected));memset(actual,0x5a,sizeof(actual));
    CHECK(sp_sw_execute(&a,&registry,&list)==SP_RENDER_OK);
    CHECK(sp_sw_execute(&b,&registry,&other)==SP_RENDER_OK);
    CHECK(memcmp(expected,actual,sizeof(expected))==0);frames++;
}

static void compare_sprite_frames(void)
{
    /* Every prepared animation cell is compared with its original command.
     * Tiles occupy distinct screen regions; edge tiles also exercise clipping. */
    for(unsigned asset=0;asset<SP_ASSET_COUNT;++asset) {
        unsigned side=sprite_bounds.side[asset];
        if(!side) continue;
        unsigned columns=SP_SCREEN_W/(side+2u),rows=SP_SCREEN_H/(side+2u);
        unsigned capacity=columns*rows;
        CHECK(capacity>0);
        for(unsigned blend=0;blend<2;++blend) {
            list.count=0;list.status=SP_RENDER_OK;
            for(unsigned y=0;y<textures[asset].height;y+=side)
                for(unsigned x=0;x<textures[asset].width;x+=side) {
                    unsigned cell=(unsigned)list.count;
                    commands[list.count++]=(sp_render_command){
                        .op=blend ? SP_RENDER_ALPHA : SP_RENDER_KEY,
                        .flags=blend ? SP_RENDER_FLAG_KEY_ENABLE : 0,
                        .src_asset_id=asset,.src_x=(int32_t)x,.src_y=(int32_t)y,
                        .dst_x=(int32_t)((cell%columns)*(side+2u))-3,
                        .dst_y=(int32_t)((cell/columns)*(side+2u))-2,
                        .width=side,.height=side,.color_key=SP_COLOR_KEY,.alpha=93};
                    ++sprite_cases;
                    if(list.count==capacity) {compare();list.count=0;}
                }
            if(list.count) compare();
        }
    }
    /* Pink pixels must remain visible when a different transparency key is used. */
    list.count=1;list.status=SP_RENDER_OK;
    commands[0]=(sp_render_command){.op=SP_RENDER_KEY,.src_asset_id=ASSET_CHASER,
        .width=32,.height=32,.color_key=0x1234};
    compare();
}

int main(int argc,char **argv)
{
    CHECK(argc==2);FILE *file=fopen(argv[1],"rb");CHECK(file);
    size_t bytes=fread(pack,1,sizeof(pack),file);fclose(file);
    CHECK(sp_assets_load(pack,bytes,pixels,sizeof(pixels),textures)==0);
    CHECK(starport_prepare_sprite_bounds(textures,&sprite_bounds)==0);
    for(unsigned i=0;i<SP_ASSET_COUNT;i++) {
        board[i]=textures[i];board[i].pixels=(unsigned char *)(uintptr_t)(0x06000000u+(textures[i].pixels-pixels));
    }
    CHECK(sp_runtime_init(&runtime,storage,sizeof(storage))==0);
    CHECK(sp_render_list_init(&list,commands,SP_COMMAND_CAPACITY)==SP_RENDER_OK);
    runtime.view.debug.enabled=true;runtime.view.debug.fps_x10=487;
    CHECK(sp_runtime_render(&runtime,&list)==0);compare();
    for(unsigned tick=0;tick<600;tick++) {
        sp_input input={1u<<((tick/100)%4),tick==0 ? SP_INPUT_CONFIRM : tick%60==0 ? SP_INPUT_BURST : 0,0};
        if(sp_game_get_phase(runtime.game)==SP_GAME_PHASE_UPGRADE) input.pressed|=SP_INPUT_CONFIRM;
        sp_runtime_input(&runtime,input);CHECK(sp_runtime_step(&runtime)==0);
        if(tick==0) {uint16_t spawned;CHECK(sp_game_debug_set_ghost(runtime.game,true)==SP_GAME_OK);
            CHECK(test_spawn_batch(runtime.game,SP_ENTITY_CHASER,32,&spawned));}
        if(tick%60==0) {CHECK(sp_runtime_render(&runtime,&list)==0);compare();}
    }
    /* 显式覆盖有符号裁剪、透明混合与顺序重叠。 */
    list.count=4;list.status=SP_RENDER_OK;
    commands[0]=(sp_render_command){.op=SP_RENDER_FILL,.dst_x=-3,.dst_y=-2,.width=40,.height=25,.fill_color=0x3456};
    commands[1]=(sp_render_command){.op=SP_RENDER_COPY,.src_asset_id=ASSET_PLAYER,.src_x=3,.src_y=2,.dst_x=-7,.dst_y=1,.width=32,.height=30};
    commands[2]=(sp_render_command){.op=SP_RENDER_KEY,.src_asset_id=ASSET_PLAYER,.src_x=-3,.src_y=8,.dst_x=4,.dst_y=2,.width=32,.height=30,.color_key=SP_COLOR_KEY};
    commands[3]=(sp_render_command){.op=SP_RENDER_ALPHA,.flags=1,.src_asset_id=ASSET_PLAYER,.src_x=8,.src_y=9,.dst_x=6,.dst_y=7,.width=32,.height=30,.color_key=SP_COLOR_KEY,.alpha=93};
    compare();
    /* A texture validated in one frame must be checked again in the next. */
    {
        uint32_t pitch=board[ASSET_PLAYER].pitch_bytes;
        board[ASSET_PLAYER].pitch_bytes=1u;
        CHECK(starport_encode_rects(&list,board,&sprite_bounds,wire,SP_COMMAND_CAPACITY)!=0);
        board[ASSET_PLAYER].pitch_bytes=pitch;
        CHECK(starport_encode_rects(&list,board,&sprite_bounds,wire,SP_COMMAND_CAPACITY)==0);
    }
    commands[3].src_asset_id=SP_ASSET_COUNT;CHECK(starport_encode_rects(&list,board,&sprite_bounds,wire,SP_COMMAND_CAPACITY)!=0);
    CHECK(starport_encode_rects(&list,board,&sprite_bounds,wire,1)!=0);
    compare_sprite_frames();
    printf("RECT_TRANSPORT_PASS frames=%u sprite_cases=%u pixels=%u no_mismatches\n",frames,sprite_cases,frames*SP_SCREEN_W*SP_SCREEN_H);
    return 0;
}
