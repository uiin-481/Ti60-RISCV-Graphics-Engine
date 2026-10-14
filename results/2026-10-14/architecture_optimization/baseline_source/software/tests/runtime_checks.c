/* Execute the real runtime/game code with scripted peripherals on Windows.
 * This checks scheduling and buffer ownership, not CPU/DDR electrical timing. */
#include <windows.h>
#include <assert.h>
#include <setjmp.h>
#include <stdio.h>
#include <stdarg.h>
#include <stdint.h>
#include <string.h>
static jmp_buf finished;
static uint32_t test_time, polls, submitted, reclaimed, presented, predictions, retries;
static uint32_t publish_attempts, publish_id;
static unsigned controls,control_stage,paused_polls,paused_tick,stress_test;
static unsigned interpolation,interpolated,extra_samples,previous_logic=UINT32_MAX;
static uint32_t previous_shot=UINT32_MAX,oracle_records;
static int previous_y;
/* Single-threaded host: only RISC-V assembly fences/nop are suppressed.
 * The function-like volatile macro leaves volatile object declarations intact. */
#define __asm__
#define volatile(...) ((void)0)
#include "../apps/game_runtime.c"
#undef volatile
#undef __asm__
static game_t oracle;
void bsp_init(void) {}
void bsp_printf(const char *format, ...) {
    if(strncmp(format,"GAME_RUNTIME_ERROR",18)==0) {
        va_list args; va_start(args,format); vprintf(format,args); va_end(args);
        longjmp(finished,2);
    }
}
uint32_t clint_getTimeLow(unsigned base) { (void)base; return ++test_time; }
void data_cache_invalidate_all(void) {}
int platform_init(platform_t p) { (void)p; return 0; }
void platform_input(platform_t p, platform_input_t *out) {
    (void)p; test_time+=1000; out->held=GAME_SHOOT; out->pressed=0; out->released=0;
    if(controls) switch(control_stage) {
        case 0: if(game.logic_tick>=3) { out->pressed=GAME_PAUSE; control_stage=1; } break;
        case 1: if(game.paused) { paused_tick=game.logic_tick; control_stage=2; } break;
        case 2:
            assert(game.paused && game.logic_tick==paused_tick);
            if(++paused_polls==250) { out->pressed=GAME_PAUSE; control_stage=3; }
            break;
        case 3: if(!game.paused && game.logic_tick>paused_tick) { out->pressed=GAME_RESTART; control_stage=4; } break;
        case 4: if(game.logic_tick==0) { assert(game.lives==3 && game.skills==3); control_stage=5; } break;
        default: break;
    }
    if(++polls>20000) longjmp(finished,3);
}
void platform_snapshot(platform_t p,platform_perf_t *out) { (void)p; *out=(platform_perf_t){0}; }
void platform_perf_clear(platform_t p) { (void)p; }
int platform_schedule(platform_t p,uint32_t c,uint32_t b,uint32_t d,uint32_t m) {
    (void)p;(void)c;(void)b;(void)d;(void)m; return 0;
}
int engine_set_window(engine_t e,uint32_t a,uint32_t b) { (void)e;(void)a;(void)b; return 0; }
int engine_set_source_window(engine_t e,uint32_t a,uint32_t b) { return engine_set_window(e,a,b); }
int engine_begin_frame(engine_t e) { (void)e; return 0; }
int engine_cache_configure(engine_t e,uint32_t a,uint32_t b,uint32_t c) { (void)e;(void)a;(void)b;(void)c; return 0; }
int engine_cache_policy(engine_t e,uint32_t a,uint32_t b,uint32_t c) { return engine_cache_configure(e,a,b,c); }
int engine_fill_submit(engine_t e,uint32_t d,uint32_t w,uint32_t h,uint32_t s,uint16_t c,uint32_t *t) {
    (void)e;(void)d;(void)w;(void)h;(void)s;(void)c; *t=0; return 0;
}
int engine_poll(engine_t e,uint32_t t,uint32_t *result) { (void)e;(void)t; *result=0; return 1; }
int engine_frame_submit(engine_t e,const engine_scene_t *s,engine_scene_slot_t *slot,uint32_t *token) {
    (void)e; assert(!slot->in_flight && submitted==presented);
    assert(s->target.address==BACK || s->target.address==FRONT);
    const uint32_t *input=(const uint32_t *)INPUT_LOG;
    while(oracle_records<input[3]) {
        const uint32_t *record=input+16+4*oracle_records++;
        game_step_events(&oracle,record[1],record[2],0,0);
    }
    if(!stress_test) assert(game_hash(&oracle)==game_hash(&game));
    const engine_instance_t *v=(const engine_instance_t *)(uintptr_t)s->instances;
    if(stress_test) {
        assert(s->instance_count>STRESS_COUNT+1u && s->instance_count<=RUNTIME_INSTANCE_CAPACITY && STRESS_COUNT==2048u);
        assert(s->asset_count==GAME_ASSET_COUNT+GAME_HUD_LABELS);
        assert(hud.objects==2048u && hud.frames==presented);
        assert(s->tile_headers>=s->instances+s->instance_count*sizeof(*v));
        assert(s->tile_refs>=s->tile_headers+TILES*sizeof(engine_tile_t));
        assert(s->ref_count<=REFS);
        for(unsigned i=0;i<STRESS_COUNT;i++) assert(v[i].draw_order==i && v[i].object_handle==i);
    }
    for(unsigned i=0;i<s->instance_count;i++) if(v[i].asset==GAME_ASSET_SHOT) {
        if(interpolation && previous_logic==game.logic_tick && previous_shot==v[i].object_handle && previous_y!=v[i].y)
            ++extra_samples;
        previous_shot=v[i].object_handle; previous_y=v[i].y;
        break;
    }
    previous_logic=game.logic_tick;
    slot->in_flight=1; slot->token=*token=++submitted; publish_attempts=0; return 0;
}
int engine_scene_reclaim(engine_t e,engine_scene_slot_t *slot,uint32_t *result) {
    (void)e; assert(slot->in_flight); slot->in_flight=0; ++reclaimed; *result=0; return 1;
}
int display_configure(display_t d,uint32_t a,uint32_t b,uint32_t s,uint32_t id) {
    (void)d;(void)a;(void)b;(void)s;(void)id; return 0;
}
int display_config_poll(display_t d) { (void)d; return 1; }
int display_acquire_back(display_t d,engine_t e,engine_surface_t *surface) {
    (void)d;(void)e; assert(submitted==presented);
    *surface=(engine_surface_t){presented&1 ? FRONT : BACK,WIDTH,HEIGHT,STRIDE}; return 0;
}
int display_publish(display_t d,engine_t e,uint32_t token,uint32_t id) {
    (void)d;(void)e; assert(token==submitted && reclaimed==submitted);
    if(!publish_attempts) publish_id=id;
    assert(publish_id==id);
    if(++publish_attempts<=2) { ++retries; return -1; }
    if((id>>30)==FRAME_PREDICTED) ++predictions;
    if((id>>30)==FRAME_INTERPOLATED) ++interpolated;
    return 0;
}
int display_poll(display_t d,uint32_t token,display_presentation_t *shown) {
    (void)d; assert(token==submitted); *shown=(display_presentation_t){0}; ++presented;
    if(presented==40) longjmp(finished,1);
    return 1;
}
int main(int argc,char **argv) {
    frame_record_t record, copy;
    memset(&record,0xa5,sizeof(record));
    clear_record(&record);
    for(unsigned i=0;i<sizeof(record);i++) assert(((unsigned char *)&record)[i]==0);
    record.accepted_time=UINT64_C(0x123456789abcdef0);
    record.presented_time=UINT64_C(0xfedcba9876543210);
    record.perf[31]=0xabcd0123; record.bullet_density=1000;
    store_record(&copy,&record); assert(memcmp(&record,&copy,sizeof(record))==0);
    controls=argc>1 && strcmp(argv[1],"controls")==0;
    interpolation=argc>1 && strcmp(argv[1],"interpolate")==0;
    stress_test=argc>1 && strcmp(argv[1],"stress")==0;
    void *memory=VirtualAlloc((void *)0x200000,0xc00000,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    if(memory!=(void *)0x200000) {
        fprintf(stderr,"RUNTIME_HOST_ADDRESS_UNAVAILABLE winerror=%lu\n",GetLastError());
        return 77;
    }
    *(uint32_t *)(IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET+PLATFORM_REG_CLOCK_HZ)=6000000;
    *(uint32_t *)(IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET+DISPLAY_REG_CLOCK_HZ)=74250000;
    game_init(&oracle,GAME_REPLAY_SEED);
    oracle.bullet_density=GAME_BULLET_DENSITY; oracle.god_mode=GAME_GOD_MODE;
    int ended=setjmp(finished);
    if(!ended) game_run(stress_test,controls || stress_test ? FRAME_NATIVE : interpolation ? FRAME_INTERPOLATED : FRAME_PREDICTED);
    assert(ended==1 && (stress_test ? predictions==0 : controls ? control_stage==5 : interpolation ? (interpolated>10 && extra_samples>5) : predictions>0) && retries==80);
    assert(reclaimed==40 && budget.samples==40 && game.logic_tick>=10);
    if(controls || stress_test) assert(history.valid==0);
    printf("RUNTIME_PASS frames=%u predictions=%u publication_retries=%u logic=%u controls=%u interpolated=%u extra_samples=%u authority=unchanged\n",
           presented,predictions,retries,game.logic_tick,control_stage,interpolated,extra_samples);
    VirtualFree(memory,0,MEM_RELEASE); return 0;
}
