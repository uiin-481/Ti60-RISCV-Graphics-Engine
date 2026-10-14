/* Host executes the same authority code as RISC-V; it does not rasterize. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "game_replay.h"
#include "game_scene.h"

static game_t state;
static engine_asset_t assets[GAME_ASSET_COUNT];
static engine_instance_t instances[GAME_INSTANCE_CAPACITY];
static unsigned char textures[GAME_TEXTURE_CAPACITY];
static void check(int ok) { if (!ok) { fputs("game replay I/O or state failure\n",stderr); exit(1); } }
static void word(FILE *f,uint32_t v) { for(unsigned j=0;j<4;j++) check(fputc((int)(v>>(j*8))&255,f)!=EOF); }
static uint32_t read_word(FILE *f) {
    uint32_t v=0; for(unsigned j=0;j<4;j++) { int c=fgetc(f); check(c!=EOF); v|=(uint32_t)c<<(j*8); } return v;
}
static void snapshot(const char *dir,unsigned tick,unsigned scale) {
    char path[1024]; snprintf(path,sizeof(path),"%s/frame_%u.scene",dir,tick);
    int size=game_assets_init(assets,textures,0x100000,sizeof(textures),scale);
    int n=game_export(&state,assets,instances,GAME_INSTANCE_CAPACITY,scale, 0);
    check(size>0 && n>0);
    FILE *f=fopen(path,"wb"); check(f!=0);
    check(fwrite("GSC1",1,4,f)==4);
    word(f,scale); word(f,GAME_ASSET_COUNT); word(f,(uint32_t)n); word(f,(uint32_t)size);
    word(f,game_hash(&state)); word(f,state.logic_tick);
    check(fwrite(assets,sizeof(*assets),(unsigned)GAME_ASSET_COUNT,f)==GAME_ASSET_COUNT);
    check(fwrite(instances,sizeof(*instances),(unsigned)n,f)==(unsigned)n);
    check(fwrite(textures,1,(unsigned)size,f)==(unsigned)size); check(fclose(f)==0);
}
int main(int argc,char **argv) {
    if(argc!=4 || (strcmp(argv[1],"record") && strcmp(argv[1],"replay") && strcmp(argv[1],"events"))) {
        fputs("usage: game_replay_host record|replay|events recording.gmr_or_gme output_directory\n",stderr); return 2;
    }
    unsigned endian=1; check(*(unsigned char *)&endian==1);
    int record=!strcmp(argv[1],"record");
    int events=!strcmp(argv[1],"events");
    FILE *f=fopen(argv[2],record ? "wb" : "rb"); check(f!=0);
    uint32_t seed=GAME_REPLAY_SEED, ticks=GAME_REPLAY_TICKS;
    if(record) { word(f,0x31524d47u); word(f,seed); word(f,ticks); }
    else {
        check(read_word(f)==(events ? 0x31454d47u : 0x31524d47u));
        seed=read_word(f); ticks=read_word(f); check(ticks>0 && ticks<=360000u);
        if(events) check(read_word(f)==GAME_HZ);
    }
    char path[1024]; snprintf(path,sizeof(path),"%s/state.csv",argv[3]);
    FILE *log=fopen(path,"w"); check(log!=0);
    fputs("input_tick,logic_tick,hash,active,hits,grazes,dropped,lives,score\n",log);
    game_init(&state,seed);
    for(uint32_t t=0;t<ticks;t++) {
        uint32_t input,pressed=0;
        if(record) {
            input=game_demo_input(t); check(fputc(input&255u,f)!=EOF); check(fputc(input>>8,f)!=EOF);
        } else if(events) {
            input=read_word(f); pressed=read_word(f); uint32_t released=read_word(f);
            check(((pressed|released)&~511u)==0);
        } else {
            int a=fgetc(f),b=fgetc(f); check(a!=EOF && b!=EOF); input=(unsigned)a|((unsigned)b<<8);
        }
        check((input&~511u)==0);
        if(events) game_step_events(&state,input,pressed,0,0);
        else game_step(&state,input,0,0);
        fprintf(log,"%u,%u,%08x,%u,%u,%u,%u,%u,%u\n",state.input_tick,state.logic_tick,game_hash(&state),
                state.count,state.hits,state.grazes,state.dropped,state.lives,state.score);
        if(t<4) snapshot(argv[3],t+1,4);
        if(t==359) snapshot(argv[3],t+1,1);
    }
    if(!record) check(fgetc(f)==EOF);
    check(fclose(f)==0); check(fclose(log)==0);
    printf("GAME_REPLAY_PASS ticks=%u logic=%u hash=%08x active=%u hits=%u grazes=%u dropped=%u\n",
           ticks,state.logic_tick,game_hash(&state),state.count,state.hits,state.grazes,state.dropped);
    return 0;
}
