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
static uint32_t test_time, polls, submitted, reclaimed, presented, predictions;
static unsigned peak_pending;
static unsigned controls,control_stage,paused_polls,paused_tick,stress_test;
static unsigned serial_controls, serial_bytes, serial_read;
static uint8_t serial_fifo[128];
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
unsigned uart_readOccupancy(uint32_t base) { (void)base;return serial_bytes-serial_read; }
char uart_read(uint32_t base) { (void)base;assert(serial_read<serial_bytes);return (char)serial_fifo[serial_read++]; }
static void serial_send(uint16_t value) {
    assert(serial_bytes==serial_read);
    serial_fifo[0]=0xaa;serial_fifo[1]=0x55;
    serial_fifo[2]=(uint8_t)value;serial_fifo[3]=(uint8_t)(value>>8);
    serial_fifo[4]=gamepad_serial_crc(serial_fifo,4);serial_read=0;serial_bytes=5;
}
int platform_init(platform_t p) { (void)p; return 0; }
void platform_input(platform_t p, platform_input_t *out) {
    if(presented==40) longjmp(finished,1);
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
    if(serial_controls) {
        out->held|=GAME_RIGHT|GAME_SLOW;
        if(!polls || out->pressed) serial_send((uint16_t)(out->held|out->pressed));
        out->held=0;out->pressed=0;out->released=0;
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
typedef struct { engine_scene_t scene;uint32_t hash,token,id,due; } pending_frame_t;
static pending_frame_t pending_frames[2];
static uint32_t scene_hash(const engine_scene_t *s) {
    const uintptr_t pointers[4]={s->assets,s->instances,s->tile_headers,s->tile_refs};
    const uint32_t sizes[4]={s->asset_count*sizeof(engine_asset_t),s->instance_count*sizeof(engine_instance_t),
        s->tiled ? TILES*sizeof(engine_tile_t) : 0,s->tiled ? s->ref_count*sizeof(uint32_t) : 0};
    uint32_t hash=2166136261u;
    for(unsigned k=0;k<4;k++) for(unsigned i=0;i<sizes[k];i++) hash=(hash^((const uint8_t *)pointers[k])[i])*16777619u;
    return hash;
}
int frame_init(frame_t f) { (void)f;return 0; }
int frame_submit(frame_t f,const engine_scene_t *s,uint32_t id,frame_slot_t *slot) {
    (void)f;assert(!slot->in_flight && submitted-reclaimed<2);
    assert(s->target.width==WIDTH && s->target.height==HEIGHT && s->target.stride==STRIDE);
    for(unsigned i=reclaimed;i<submitted;i++) assert(scene_hash(&pending_frames[i&1u].scene)==pending_frames[i&1u].hash);
    const uint32_t *input=(const uint32_t *)INPUT_LOG;
    while(oracle_records<input[3]) {
        const uint32_t *record=input+16+4*oracle_records++;
        game_step_events(&oracle,record[1],record[2],0,0);
    }
    if(!stress_test) assert(game_hash(&oracle)==game_hash(&game));
    /* A replay of already-decoded input cannot detect a decoder dropping
     * held SHOOT. Check the intended input independently of that oracle. */
    if(serial_controls && game.input_tick) {
        assert((game.previous_input&(GAME_RIGHT|GAME_SLOW|GAME_SHOOT))==(GAME_RIGHT|GAME_SLOW|GAME_SHOOT));
        assert(game.player_x==(GAME_WIDTH/2+2*(int32_t)game.logic_tick)*GAME_Q);
        assert(game.player_y==GAME_HEIGHT*4/5*GAME_Q);
    }
    const engine_instance_t *v=(const engine_instance_t *)(uintptr_t)s->instances;
    if(stress_test) {
        assert(s->instance_count>STRESS_COUNT+1u && s->instance_count<=RUNTIME_INSTANCE_CAPACITY && STRESS_COUNT==2048u);
        assert(s->asset_count==GAME_ASSET_COUNT+GAME_HUD_LABELS);
        assert(hud.objects==2048u && hud.frames==presented);
        assert(s->tile_headers>=s->instances+s->instance_count*sizeof(*v));
        assert(s->tile_refs>=s->tile_headers+TILES*sizeof(engine_tile_t));
        assert(s->ref_count<=REFS);
        for(unsigned i=0;i<STRESS_COUNT;i++) {
            const engine_asset_t *a=(const engine_asset_t *)(uintptr_t)s->assets;
            assert(v[i].draw_order==i && v[i].object_handle==i);
            assert(v[i].x>=0 && (unsigned)v[i].x+a[v[i].asset].width<=WIDTH);
            assert(v[i].y>=0 && (unsigned)v[i].y+a[v[i].asset].height<=HEIGHT);
        }
    }
    for(unsigned i=0;i<s->instance_count;i++) if(v[i].asset==GAME_ASSET_SHOT) {
        /* This input trace fires from the stationary center. Visual sampling
         * may move shots vertically, but must keep them inside the canvas. */
        const engine_asset_t *a=(const engine_asset_t *)(uintptr_t)s->assets;
        assert(v[i].x>=0 && (unsigned)v[i].x+a[v[i].asset].width<=WIDTH);
        if(interpolation && previous_logic==game.logic_tick && previous_shot==v[i].object_handle && previous_y!=v[i].y)
            ++extra_samples;
        previous_shot=v[i].object_handle; previous_y=v[i].y;
        break;
    }
    previous_logic=game.logic_tick;
    pending_frame_t *p=&pending_frames[submitted&1u];
    p->scene=*s;p->hash=scene_hash(s);p->id=id;p->token=submitted+1;p->due=test_time+4000;
    slot->in_flight=1;slot->token=++submitted;
    if(submitted-reclaimed>peak_pending) peak_pending=submitted-reclaimed;
    return 0;
}
int frame_reclaim(frame_t f,frame_slot_t *slot,frame_result_t *result) {
    (void)f;assert(slot->in_flight);
    if(reclaimed==40) return 0;
    pending_frame_t *p=&pending_frames[reclaimed&1u];
    assert(p->token==slot->token && scene_hash(&p->scene)==p->hash);
    if((int32_t)(test_time-p->due)<0) return 0;
    *result=(frame_result_t){0};result->token=p->token;result->frame_id=p->id;
    result->render_ticks=2000;result->clock_hz=74250000;result->presented_time=(uint64_t)(presented+1)*1237500;
    result->accepted_time=result->presented_time-2000;
    if((p->id>>30)==FRAME_PREDICTED) ++predictions;
    if((p->id>>30)==FRAME_INTERPOLATED) ++interpolated;
    slot->in_flight=0;++reclaimed;++presented;return 1;
}
int display_configure(display_t d,uint32_t a,uint32_t b,uint32_t c,uint32_t s,uint32_t id) {
    (void)d;(void)a;(void)b;(void)c;(void)s;(void)id; return 0;
}
int display_config_poll(display_t d) { (void)d; return 1; }
int main(int argc,char **argv) {
    frame_record_t record, copy;
    memset(&record,0xa5,sizeof(record));
    clear_record(&record);
    for(unsigned i=0;i<sizeof(record);i++) assert(((unsigned char *)&record)[i]==0);
    record.accepted_time=UINT64_C(0x123456789abcdef0);
    record.presented_time=UINT64_C(0xfedcba9876543210);
    record.perf[31]=0xabcd0123; record.bullet_density=1000;
    store_record(&copy,&record); assert(memcmp(&record,&copy,sizeof(record))==0);
    serial_controls=argc>1 && strcmp(argv[1],"serial")==0;
    controls=serial_controls || (argc>1 && strcmp(argv[1],"controls")==0);
    interpolation=argc>1 && strcmp(argv[1],"interpolate")==0;
    stress_test=argc>1 && strcmp(argv[1],"stress")==0;
    assert(VirtualAlloc((void *)0xf9000000,0x10000,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE)==(void *)0xf9000000);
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
    assert(ended==1 && (stress_test ? predictions==0 : controls ? control_stage==5 : interpolation ? (interpolated>10 && extra_samples>5) : predictions>0));
    assert(reclaimed==40 && budget.samples==40 && game.logic_tick>=10);
    if(controls || stress_test) assert(history.valid==0);
    printf("RUNTIME_PASS frames=%u predictions=%u peak_pending=%u logic=%u controls=%u interpolated=%u extra_samples=%u authority=unchanged\n",
           presented,predictions,peak_pending,game.logic_tick,control_stage,interpolated,extra_samples);
    VirtualFree(memory,0,MEM_RELEASE); return 0;
}
