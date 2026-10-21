#include "sp/game.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>
#define CK(x) do{if(!(x)){fprintf(stderr,"V8E dash logic:%d %s\n",__LINE__,#x);return 1;}}while(0)
static SP_ALIGNAS_16 unsigned char mem[512*1024];
static int case_dash(sp_input_bits direction,uint8_t visual_dir,int sign_x,int sign_y) {
    sp_game *g;sp_game_config config;sp_game_snapshot s;
    sp_input i={0};int dx,dy,j;
    sp_game_config_default(&config);
    config.world_width=1024u;config.world_height=768u;
    CK(sp_game_init(mem,sizeof(mem),&config,&g)==SP_GAME_OK);
    i.pressed=SP_INPUT_CONFIRM;CK(sp_game_update(g,&i)==SP_GAME_OK);
    i=(sp_input){0};i.pressed=SP_INPUT_FOCUS;i.held=direction;
    CK(sp_game_update(g,&i)==SP_GAME_OK);
    CK(sp_game_get_snapshot(g,&s)==SP_GAME_OK);
    CK(s.dash_fx_ticks==12u);CK(s.dash_fx_dir==visual_dir);
    dx=(int)((s.dash_fx_to_x-s.dash_fx_from_x)/SP_GAME_FIXED_ONE);
    dy=(int)((s.dash_fx_to_y-s.dash_fx_from_y)/SP_GAME_FIXED_ONE);
    CK((sign_x>0&&dx>=56)||(sign_x<0&&dx<=-56)||(sign_x==0&&dx==0));
    CK((sign_y>0&&dy>=56)||(sign_y<0&&dy<=-56)||(sign_y==0&&dy==0));
    /* Holding/pressing Shift again during cooldown cannot refresh FX. */
    CK(sp_game_update(g,&i)==SP_GAME_OK);
    CK(sp_game_get_snapshot(g,&s)==SP_GAME_OK);CK(s.dash_fx_ticks==11u);
    for(j=0;j<11;j++){i=(sp_input){0};CK(sp_game_update(g,&i)==SP_GAME_OK);}
    CK(sp_game_get_snapshot(g,&s)==SP_GAME_OK);CK(s.dash_fx_ticks==0u);
    return 0;
}
int main(void){
    CK(case_dash(SP_INPUT_MOVE_RIGHT,3u,1,0)==0);
    CK(case_dash(SP_INPUT_MOVE_LEFT,2u,-1,0)==0);
    CK(case_dash(SP_INPUT_MOVE_UP,1u,0,-1)==0);
    CK(case_dash(SP_INPUT_MOVE_DOWN,0u,0,1)==0);
    puts("V8E dash: input pressed edge, world direction, 56px teleport, 12tick FX and cooldown PASS");
    return 0;
}
