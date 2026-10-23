#define _POSIX_C_SOURCE 200809L
#include <assert.h>
#include <inttypes.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#ifdef _WIN32
#include <windows.h>
#else
#include <time.h>
#endif
#include "survivor.h"

/* Both binaries use this harness and one reference-normalized input. Hash
 * every game byte, including revision/padding, and every emitted draw byte. */
_Static_assert(sizeof(sv_game_t)==164880 && offsetof(sv_game_t,enemy)==80,
               "Captured snapshot ABI changed");
_Static_assert(sizeof(sv_enemy_t)==40 && sizeof(sv_shot_t)==20,"Snapshot element ABI");
static sv_game_t game,fixture;
static uint32_t workspace[SV_WORKSPACE_BYTES/4u];
static engine_instance_t instances[SV_INSTANCES];
static const sv_metrics_t metrics={0};

static double clock_us(void) {
#ifdef _WIN32
    LARGE_INTEGER count,frequency;
    QueryPerformanceCounter(&count);QueryPerformanceFrequency(&frequency);
    return (double)count.QuadPart*1000000.0/(double)frequency.QuadPart;
#else
    struct timespec time;assert(clock_gettime(CLOCK_MONOTONIC,&time)==0);
    return (double)time.tv_sec*1000000.0+(double)time.tv_nsec/1000.0;
#endif
}
static uint64_t hash(const void *memory,size_t bytes) {
    const unsigned char *p=memory;uint64_t result=UINT64_C(14695981039346656037);
    for(size_t i=0;i<bytes;i++) result=(result^p[i])*UINT64_C(1099511628211);
    return result;
}
static void read_fixture(const char *path) {
    FILE *f=fopen(path,"rb");if(!f) { perror(path);exit(2); }
    assert(fread(&fixture,1,sizeof(fixture),f)==sizeof(fixture));
    assert(fgetc(f)==EOF);assert(fclose(f)==0);
}
static void validate(void) {
    unsigned count=0,shots=0;
    assert(game.target_enemies<=SV_ENEMIES);
    for(unsigned i=0;i<SV_ENEMIES;i++) if(game.enemy[i].alive) {
        const sv_enemy_t *e=&game.enemy[i];count++;
        assert(i<game.target_enemies && e->hp>0);
        assert(e->x>=-12*SV_Q && e->x<=1292*SV_Q);
        assert(e->y>=-12*SV_Q && e->y<=732*SV_Q);
    }
    for(unsigned i=0;i<SV_SHOTS;i++) if(game.shot[i].life) shots++;
    assert(count==game.enemies && shots==game.shots);
}
static void trace(const char *label,unsigned step) {
    validate();int count=sv_scene(&game,&metrics,instances,SV_INSTANCES);assert(count>=0);
    printf("%s %u %016" PRIx64 " %016" PRIx64 " %u %d\n",label,step,
           hash(&game,sizeof(game)),hash(instances,(size_t)count*sizeof(*instances)),game.enemies,count);
}
static double step(uint32_t held,uint32_t pressed,uint32_t duration) {
    /* Production reuses the entire temporary workspace for scene binning.
     * Persistent steering state must survive this without reading stale RAM. */
    memset(workspace,0xa5,sizeof(workspace));
    double begin=clock_us();sv_step(&game,held,pressed,duration);return clock_us()-begin;
}
static void reset(void) {
    sv_init(&game,20261017u);memcpy(&game,&fixture,sizeof(game));validate();
}
static void fixed_run(uint32_t duration) {
    char label[32];snprintf(label,sizeof(label),"FIXED_%u",duration);reset();
    double first=0,total=0,maximum=0;
    for(unsigned t=0;t<120;t++) {
        double elapsed=step(0,0,duration);
        if(!t) first=elapsed;else { total+=elapsed;if(elapsed>maximum) maximum=elapsed; }
        assert(game.enemies==1952);trace(label,t);
    }
    fprintf(stderr,"HOST_TIMING {\"case\":\"%s\",\"first_call_us\":%.3f,"
            "\"subsequent_mean_us\":%.3f,\"subsequent_max_us\":%.3f,"
            "\"subsequent_calls\":119,\"scope\":\"host CPU only; not FPGA performance\"}\n",
            label,first,total/119.0,maximum);
}
static void place(unsigned i,int32_t x,int32_t y) {
    assert(i<game.target_enemies && game.enemy[i].alive);
    assert(x>=-12*SV_Q && x<=1292*SV_Q && y>=-12*SV_Q && y<=732*SV_Q);
    game.enemy[i].x=game.enemy[i].old_x=x;game.enemy[i].y=game.enemy[i].old_y=y;
}
static void invalidation_run(void) {
    reset();
    const uint32_t durations[]={SV_Q,63,4*SV_Q};
    for(unsigned t=0;t<72;t++) {
        uint32_t held=0,pressed=0;
        if(t==8) {
            /* A subpixel move stays in the same 16px grid cell. */
            int32_t x=game.enemy[7].x;
            int32_t delta=((x+16*SV_Q)&4095)==4095 ? -1 : 1;
            place(7,x+delta,game.enemy[7].y);
        }
        if(t==12) game.enemy[0].hp=game.enemy[0].hp>3 ? 3 : 5;
        if(t==16) {
            /* Move a formerly distant member into a cached query's range.
             * This is a deliberate invalidation input, not a legal-play claim. */
            unsigned last=game.enemies-1u;
            int32_t x=game.enemy[0].x+22*SV_Q;
            if(x>1292*SV_Q) x=game.enemy[0].x-22*SV_Q;
            place(last,x,game.enemy[0].y);
        }
        if(t==20) { game.enemy[7].alive=0;game.enemies--; }
        if(t>=24 && t<28) held=SV_RIGHT;
        if(t==28) {
            /* Same address, tick and revision restored; cache identity cannot
             * rely on the pointer or a monotonically increasing tick alone. */
            memcpy(&game,&fixture,sizeof(game));
        }
        if(t>=32 && t<36) held=SV_FIRE|SV_DOWN;
        if(t==32) pressed=SV_MELEE|SV_WAVE;
        if(t==36) sv_set_population(&game,256);
        if(t==40) sv_set_population(&game,4096);
        if(t==44) sv_init(&game,20261018u);
        if(t==48) sv_set_population(&game,0);
        if(t==52) sv_set_population(&game,4096);
        if(t==56) memcpy(&game,&fixture,sizeof(game));
        if(t==60 || t==62) pressed=SV_PAUSE;
        if(t==66) pressed=SV_RESTART;
        validate();step(held,pressed,durations[t%3]);trace("INVALIDATE",t);
    }
}
int main(int argc,char **argv) {
    if(argc<3 || (strcmp(argv[1],"normalize") && strcmp(argv[1],"run"))) {
        fprintf(stderr,"usage: survivor_steering normalize input.bin output.bin | run fixture.bin\n");return 2;
    }
    sv_use_workspace(workspace);read_fixture(argv[2]);reset();
    if(!strcmp(argv[1],"normalize")) {
        if(argc!=4) return 2;
        step(0,0,SV_Q);validate();assert(game.enemies==1952);
        FILE *f=fopen(argv[3],"wb");if(!f) { perror(argv[3]);return 2; }
        assert(fwrite(&game,1,sizeof(game),f)==sizeof(game));assert(fclose(f)==0);
        fprintf(stderr,"NORMALIZED reference-only complete step; enemies=%u bytes=%zu\n",game.enemies,sizeof(game));
        return 0;
    }
    if(argc!=3) return 2;
    fixed_run(SV_Q);fixed_run(4*SV_Q);invalidation_run();
    return 0;
}
