#include "bsp.h"
#include "clint.h"
#include "spi.h"
#include "vexriscv.h"
#include "frame.h"
#include "video_link.h"
#include "controller.h"
#include "starport_board.h"
#include "starport_commands.h"
#include "sp/runtime.h"
#include "sp/demo_console.h"
#include "sp/aligned_storage.h"
_Static_assert(SP_RUNTIME_MAX_ENEMIES==GAMEPAD_SERIAL_MAX_POPULATION,"Starport population contract");

static SP_ALIGNAS_16 uint8_t game_storage[512*1024];
static sp_runtime runtime;
static sp_texture textures[SP_ASSET_COUNT];
static starport_sprite_bounds sprite_bounds;
static sp_render_list commands;
static unsigned assets_ready;
/* The JTAG loader explicitly selects its preloaded DDR pack. Flash boot uses
 * the initialized FLASH value; neither path silently substitutes old assets. */
volatile unsigned starport_asset_source=STARPORT_FLASH_SOURCE;
static volatile uint32_t *const status=(volatile uint32_t *)STARPORT_STATUS_ADDRESS;
static uint32_t now(void) { return clint_getTimeLow(SYSTEM_CLINT_CTRL); }
static void publish(void) {
    __asm__ volatile("fence iorw,iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile("fence iorw,iorw" ::: "memory");
}
static void fail(unsigned code) {
    status[15]=code; bsp_printf("STARPORT_ERROR %x\r\n",code);
    for (;;) __asm__ volatile("nop");
}
static void flash_command(uint8_t command) {
    spi_select(SYSTEM_SPI_0_IO_CTRL,0);
    spi_write(SYSTEM_SPI_0_IO_CTRL,command);
    spi_diselect(SYSTEM_SPI_0_IO_CTRL,0);
    spi_waitXferBusy(SYSTEM_SPI_0_IO_CTRL);
}
static void flash_read(uint32_t address, uint8_t *destination, uint32_t count) {
    const uint32_t spi=SYSTEM_SPI_0_IO_CTRL;
    spi_select(spi,0); spi_write(spi,0x0b);
    spi_write(spi,(uint8_t)(address>>16)); spi_write(spi,(uint8_t)(address>>8));
    spi_write(spi,(uint8_t)address); spi_write(spi,0);
    while (count--) *destination++=spi_read(spi);
    spi_diselect(spi,0); spi_waitXferBusy(spi);
}
static void load_assets(void) {
    uint8_t *pack=(uint8_t *)STARPORT_PACK_ADDRESS;
    uint32_t bytes;
    if (starport_asset_source==STARPORT_FLASH_SOURCE) {
        const uint32_t spi=SYSTEM_SPI_0_IO_CTRL;
        Spi_Config config={0,0,0,9,5,2,7};
        spi_applyConfig(spi,&config); spi_waitXferBusy(spi);
        flash_command(0xab); flash_command(0xe9);
        flash_read(STARPORT_FLASH_ADDRESS,pack,32);
        bytes=(uint32_t)pack[12]|(uint32_t)pack[13]<<8|(uint32_t)pack[14]<<16|(uint32_t)pack[15]<<24;
        if (bytes<32 || bytes>SP_ASSET_PACK_CAPACITY) fail(0x21);
        flash_read(STARPORT_FLASH_ADDRESS+32,pack+32,bytes-32);
    } else if (starport_asset_source==STARPORT_JTAG_SOURCE) {
        bytes=(uint32_t)pack[12]|(uint32_t)pack[13]<<8|(uint32_t)pack[14]<<16|(uint32_t)pack[15]<<24;
    } else { fail(0x20); return; }
    int decoded=sp_assets_load(pack,bytes,(void *)STARPORT_TEXTURE_ADDRESS,SP_ASSET_TEXTURE_CAPACITY,textures);
    if (decoded) fail(0x30u+(unsigned)(-decoded));
    if (starport_prepare_sprite_bounds(textures,&sprite_bounds)) fail(0x36);
    publish(); assets_ready=1;
    status[16]=bytes; status[17]=starport_asset_source;
}
static void sample_input(platform_t platform) {
    platform_input_t raw;
    platform_input(platform,&raw);
    /* Physical switches use the original board wiring: L/R/U/D in bits 0..3.
     * The serial protocol carries Starport actions directly. */
    sp_input input={0};
    input.held=((raw.held&1u)<<2)|((raw.held&2u)<<2)|((raw.held&4u)>>2)|((raw.held&8u)>>2);
    input.pressed=((raw.pressed&1u)<<2)|((raw.pressed&2u)<<2)|((raw.pressed&4u)>>2)|((raw.pressed&8u)>>2);
    input.released=((raw.released&1u)<<2)|((raw.released&2u)<<2)|((raw.released&4u)>>2)|((raw.released&8u)>>2);
    input.pressed|=(raw.pressed&16u) ? SP_INPUT_CONFIRM : 0u;
    input.pressed|=(raw.pressed&32u) ? SP_INPUT_BURST : 0u;
    controller_poll();
    platform_input_t serial={0};
    gamepad_serial_input(&controller.game,&serial);
    input.held|=serial.held; input.pressed|=serial.pressed; input.released|=serial.released;
    sp_runtime_input(&runtime,input);
}
typedef struct {
    frame_slot_t slot;
    uint32_t tick,phase,enemies,hp,state_hash,boss_hp,commands;
    uint32_t logic_ticks,logic_steps,view_ticks,submit_ticks,buffer_ticks;
} game_frame_t;

static uint32_t to_us(uint32_t ticks,uint32_t hz) {
    return (uint32_t)((uint64_t)ticks*1000000u/hz);
}

void game_run(void) {
    engine_t engine={IO_APB_SLAVE_0_INPUT};
    display_t display={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    platform_t platform={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};
    frame_t frame={IO_APB_SLAVE_0_INPUT+FRAME_APB_OFFSET};
    game_frame_t frames[2]={0};
    uint32_t submitted=0,retired=0,pending=0;
    uint32_t hz=*(volatile uint32_t *)(platform.base+PLATFORM_REG_CLOCK_HZ);
    uint32_t pixel_hz=*(volatile uint32_t *)(display.base+DISPLAY_REG_CLOCK_HZ),fps_frames=0;
    uint64_t fps_begin=0,next_tick;
    uint32_t logic_ticks=0,logic_steps=0,logic_generation=0,render_generation=~0u;
    uint32_t buffer_begin=0;unsigned waiting_buffer=0,capture_active=0;
    uint32_t profile_samples=0;
    for(unsigned i=0;i<320;i++) status[i]=0;
    status[0]=0x53505431u;
    if(!hz || platform_init(platform)) fail(1);
    if(!assets_ready) load_assets();
    if(sp_runtime_init(&runtime,game_storage,sizeof(game_storage)) ||
       sp_render_list_init(&commands,(sp_render_command *)STARPORT_COMMAND_ADDRESS,SP_COMMAND_CAPACITY)!=SP_RENDER_OK) fail(2);
    if(!(*(volatile uint32_t *)(engine.base+ENGINE_REG_CAPS)&ENGINE_CAP_RECT_LIST) ||
       display_set_height(display,SP_SCREEN_H) ||
       engine_set_source_window(engine,STARPORT_TEXTURE_ADDRESS,STARPORT_TEXTURE_ADDRESS+SP_ASSET_TEXTURE_CAPACITY) ||
       engine_cache_configure(engine,1,1,1) || engine_cache_policy(engine,0,0,64) ||
       platform_schedule(platform,3,4,2,256) || frame_init(frame)) fail(3);
    runtime.view.debug.enabled=true;
    video_link_configure(display.base,VIDEO_LINK_GAME,0,0,0,0,controller_next_epoch());
    bsp_printf("STARPORT_READY 960x540 RECT_LIST=1 A=START B=BACK X=BURST Y=DASH MENU=PAUSE VIEW=RESTART\r\n");
    next_tick=clint_getTime(SYSTEM_CLINT_CTRL);
    for(;;) {
        sample_input(platform);
        if(pending) {
            game_frame_t *record=&frames[retired&1u];
            frame_result_t result;
            int ready=frame_reclaim(frame,&record->slot,&result);
            if(ready<0 || (ready && result.error)) fail(4);
            if(ready) {
                unsigned profile_sample=0;
                if(result.frame_id!=(CONTROLLER_FRAME_GAME|(retired+1u))) fail(14);
                status[72]=0; /* Publish counters with the same retired frame. */
                ++retired;--pending;
                controller_presented(CONTROLLER_GAME);
                status[2]=retired;status[3]=record->tick;status[4]=record->phase;status[5]=record->enemies;
                status[6]=record->logic_ticks;status[7]=record->logic_steps;status[8]=record->view_ticks;
                status[9]=record->commands;status[10]=result.render_ticks;
                status[11]=result.underflow_frames;status[12]=result.read_errors;
                status[13]=(uint32_t)result.presented_time;status[14]=result.repeat_frames;
                status[18]=record->hp;status[19]=record->state_hash;status[20]=record->boss_hp;
                status[23]=result.address;status[26]=record->submit_ticks;
                status[27]=result.present_wait_ticks;status[28]=record->buffer_ticks;
                status[29]=STARPORT_COMMAND_ADDRESS;
                status[30]=STARPORT_WIRE_ADDRESS+((retired-1u)&1u)*STARPORT_WIRE_SLOT_BYTES;
                if(!fps_begin) fps_begin=result.presented_time;
                else {
                    ++fps_frames;
                    uint64_t span=result.presented_time-fps_begin;
                    if(span>=pixel_hz/2u) {
                        status[25]=(uint32_t)((uint64_t)fps_frames*pixel_hz*10u/span);
                        profile_sample=1;
                        runtime.view.debug=(sp_view_debug_stats){
                            .enabled=runtime.view.debug.enabled,.fps_x10=status[25],
                            .logic_us=to_us(record->logic_ticks,hz),.view_us=to_us(record->view_ticks,hz),
                            .draw_us=to_us(result.render_ticks,hz),.logic_steps=record->logic_steps,
                            .submit_us=to_us(record->submit_ticks,hz),.present_us=to_us(result.present_wait_ticks,hz),
                            .buffer_us=to_us(record->buffer_ticks,hz),
                            .enemies=record->enemies,.commands=record->commands,.presented_frames=retired,
                            .repeat_frames=result.repeat_frames,.underflow_frames=result.underflow_frames,.read_errors=result.read_errors
                        };
                        fps_begin=result.presented_time;fps_frames=0;
                    }
                }
                for(unsigned i=0;i<32;i++) status[40+i]=result.perf[i];
                status[72]=retired;
                if(profile_sample) {
                    /* Keep three completed half-second samples for one debug
                     * read after sampling; halting the CPU cannot taint them. */
                    volatile uint32_t *sample=status+80u+(profile_samples%3u)*80u;
                    for(unsigned i=0;i<73;i++) sample[i]=status[i];
                    sample[73]=++profile_samples;
                    status[73]=profile_samples;
                }
            }
        }
        status[31]=pending;
        /* 切换模式先排空旧帧，之后才让另一个应用接管引擎与显示配置。 */
        if(controller.requested_mode!=CONTROLLER_GAME) {
            status[35]=0;
            if(!pending) {bsp_printf("HAP 0\r\n");return;}
            continue;
        }
        /* 主机请求精确读帧：排空旧帧，再提交一次快照，保持命令与显示归属一致。 */
        unsigned capturing=status[35];
        if(capturing) {
            capture_active=1;
            if(capturing==2 && !pending) status[35]=3;
            if(capturing!=1 || pending) continue;
        } else if(capture_active) {
            next_tick=clint_getTime(SYSTEM_CLINT_CTRL);capture_active=0;
        }
        if(!capturing && controller.command_pending) {
            char reply[360];
            int accepted=sp_demo_console_execute(runtime.game,controller.command,reply,sizeof(reply));
            bsp_printf("SP %d %s %s\r\n",(int)controller.command_id,accepted ? "OK" : "ERR",reply);
            controller.command_pending=0;
        }
        if(!capturing && controller.game.population_pending &&
           (sp_game_get_phase(runtime.game)==SP_GAME_PHASE_RUNNING || sp_game_get_phase(runtime.game)==SP_GAME_PHASE_PAUSED)) {
            controller.game.population_pending=0;
            if(!controller.game.population) (void)sp_game_debug_demo(runtime.game,false);
            else {
                (void)sp_game_debug_demo_target(runtime.game,controller.game.population);
                (void)sp_game_debug_demo(runtime.game,true);
            }
        }
        uint64_t time=clint_getTime(SYSTEM_CLINT_CTRL);
        if(!capturing && time>=next_tick) {
            uint32_t begin=now();unsigned steps=0,feedback=0;
            while(time>=next_tick && steps<8) {
                if(sp_runtime_step(&runtime)) fail(5);
                feedback|=runtime.feedback_events;
                next_tick+=(hz+SP_GAME_TICK_HZ-1u)/SP_GAME_TICK_HZ;++steps;
            }
            /* 补跑多个逻辑步时合并事件，UART 不重复排队过时震动。 */
            if(feedback) bsp_printf("HAP %d\r\n",(int)feedback);
            logic_ticks+=now()-begin;logic_steps+=steps;logic_generation+=steps;
            /* 保留原有调试停顿后的时间基准处理，不改变固定逻辑步长。 */
            if(time>next_tick+(uint64_t)hz/4u) next_tick=time;
        }
        if(!capturing && render_generation==logic_generation) continue;
        if(pending==2) {
            if(!waiting_buffer) {buffer_begin=now();waiting_buffer=1;}
            continue;
        }
        game_frame_t *record=&frames[submitted&1u];
        record->buffer_ticks=waiting_buffer ? now()-buffer_begin : 0;waiting_buffer=0;
        uint32_t begin=now();
        if(sp_runtime_render(&runtime,&commands)) fail(6);
        engine_rect_command_t *wire=(engine_rect_command_t *)(STARPORT_WIRE_ADDRESS+(submitted&1u)*STARPORT_WIRE_SLOT_BYTES);
        if(starport_encode_rects(&commands,textures,&sprite_bounds,wire,SP_COMMAND_CAPACITY)) fail(8);
        publish();
        record->view_ticks=now()-begin;record->commands=(uint32_t)commands.count;
        record->logic_ticks=logic_ticks;record->logic_steps=logic_steps;logic_ticks=0;logic_steps=0;
        record->tick=(uint32_t)runtime.snapshot.tick;record->phase=runtime.snapshot.phase;
        record->enemies=runtime.snapshot.active_enemies;record->hp=runtime.snapshot.player_hp;
        record->state_hash=runtime.snapshot.state_hash;record->boss_hp=runtime.snapshot.boss_hp;
        begin=now();
        if(frame_submit_rects(frame,(uint32_t)(uintptr_t)wire,(uint32_t)commands.count,
                              SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2,
                              CONTROLLER_FRAME_GAME|(submitted+1u),&record->slot)) fail(13);
        record->submit_ticks=now()-begin;
        ++submitted;++pending;status[1]=submitted;status[31]=pending;
        render_generation=logic_generation;
        if(capturing==1) status[35]=2;
    }
}
