#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include "game_replay.h"
int main(int argc,char **argv) {
    if(argc!=5) return 1;
    FILE *inputs=fopen(argv[1],"rb"),*trace=fopen(argv[2],"rb");
    if(!inputs || !trace) return 2;
    game_t g;game_init(&g,GAME_REPLAY_SEED);
    unsigned density=(unsigned)strtoul(argv[3],0,10),god=(unsigned)strtoul(argv[4],0,10);
    if(density<100 || density>GAME_MAX_DENSITY || god>1) return 1;
    g.bullet_density=(uint16_t)density; g.god_mode=(uint8_t)god;
    unsigned paused=0,resumed=0,restarted=0,moved=0,shot=0;
    for(unsigned i=0;i<18;i++) {
        uint32_t in[4],v[8];
        if(fread(in,4,4,inputs)!=4 || fread(v,4,8,trace)!=8 || in[0]!=i) return 3;
        unsigned was_paused=g.paused;int32_t old_x=g.player_x;
        game_step_events(&g,in[1],in[2],0,0);
        if(v[0]!=in[1] || v[1]!=in[2] || v[2]!=g.input_tick || v[3]!=g.logic_tick ||
           v[4]!=g.paused || v[5]!=(uint32_t)g.player_x || v[6]!=game_hash(&g) || v[7]!=g.spawned) {
            fprintf(stderr,"runtime authority mismatch input=%u\n",i);return 4;
        }
        paused+=g.paused;resumed+=was_paused && !g.paused;
        restarted+=!!(in[2]&GAME_RESTART);moved+=g.player_x!=old_x;
        shot+=!!(in[1]&GAME_SHOOT);
    }
    fclose(inputs);fclose(trace);
    if(!paused || !resumed || !restarted || !moved || !shot) return 5;
    printf("RUNTIME_ORACLE_PASS samples=18 paused=%u resumed=%u restarted=%u moved=%u shoot=%u\n",paused,resumed,restarted,moved,shot);
    return 0;
}
