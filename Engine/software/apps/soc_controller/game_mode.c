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

static SP_ALIGNAS_64 uint8_t game_storage[512*1024];
static sp_runtime runtime;
static sp_texture textures[SP_TEXTURE_COUNT];
static starport_sprite_bounds sprite_bounds;
static sp_render_list commands;
/* 画面准备追加命令时就地编码成线协议命令，免去整表从 DDR 读回再编码。 */
static struct {
    engine_rect_command_t *wire;
    uint32_t checked[STARPORT_TEXTURE_CHECK_WORDS];
    /* 非对局阶段顺带统计线协议哈希；表尾为可重复执行（非 Alpha）命令时记下其序号加 1。 */
    uint32_t hashing,hash,idempotent;
} encode_context;

static SP_HOT_RENDER int encode_on_append(const sp_render_command *command,size_t index,void *user)
{
    (void)user;
    if(index>=SP_COMMAND_CAPACITY || index>=ENGINE_LAYOUT_RECT_LIST_MAX) return -1;
    int result=starport_encode_rect(command,textures,&sprite_bounds,encode_context.checked,&encode_context.wire[index]);
    if(!result && encode_context.hashing) {
        const uint32_t *word=(const uint32_t *)&encode_context.wire[index];
        uint32_t hash=encode_context.hash;
        for(unsigned i=0;i<sizeof(engine_rect_command_t)/4u;i++) hash=(hash^word[i])*16777619u;
        encode_context.hash=hash;
        /* 只记录表尾：重画更早的命令会盖住其后叠加的内容。 */
        encode_context.idempotent=command->op!=SP_RENDER_ALPHA ? (uint32_t)index+1u : 0u;
    }
    return result;
}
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
}
/* 静态 HUD 层（面板、图标、固定标签、进度条边框）用软件参考渲染一次，放在已解码
 * 纹理之后、引擎源窗口之内；之后每帧 HUD 只复制这一层再叠加动态部分，少约 260
 * 条命令。每次进入游戏都重画，不依赖其他模式是否动过这块 DDR。 */
static void bake_hud_layer(void) {
    uintptr_t end=STARPORT_TEXTURE_ADDRESS;
    const uint32_t bytes=SP_SCREEN_W*SP_VIEW_HUD_STATIC_HEIGHT*2u;
    for(unsigned i=0;i<SP_ASSET_COUNT;i++) {
        uintptr_t texture_end=(uintptr_t)textures[i].pixels+textures[i].byte_size;
        if(texture_end>end) end=texture_end;
    }
    end=(end+127u)&~(uintptr_t)127u;
    if(end+bytes>STARPORT_TEXTURE_ADDRESS+SP_ASSET_TEXTURE_CAPACITY) fail(0x37);
    sp_surface layer={(uint8_t *)end,SP_SCREEN_W,SP_VIEW_HUD_STATIC_HEIGHT,SP_SCREEN_W*2u,bytes};
    sp_asset_registry registry={textures,SP_ASSET_COUNT};
    if(sp_game_view_build_hud_static(&runtime.view,&commands)!=SP_VIEW_OK ||
       sp_sw_execute(&layer,&registry,&commands)!=SP_RENDER_OK) fail(0x38);
    textures[SP_ASSET_HUD_STATIC]=(sp_texture){layer.pixels,SP_SCREEN_W,SP_VIEW_HUD_STATIC_HEIGHT,SP_SCREEN_W*2u,bytes};
    publish();
    runtime.view.assets.hud_static_asset=SP_ASSET_HUD_STATIC;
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
    /* Optional profiling queue: trigger bursts without halting the CPU inside
     * the measurement window. Zero count is the normal production state. */
    if(status[76] && sp_game_get_phase(runtime.game)==SP_GAME_PHASE_RUNNING &&
       (int32_t)((uint32_t)runtime.snapshot.tick-status[75])>=0) {
        input.pressed|=SP_INPUT_BURST;status[75]+=150u;--status[76];++status[77];
    }
    sp_runtime_input(&runtime,input);
}
typedef struct {
    frame_slot_t slot;
    uint32_t tick,phase,enemies,hp,state_hash,boss_hp,commands,sprites;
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
    uint64_t fps_begin=0,last_presented=0,fps_draw_ticks=0;
    uint32_t buffer_begin=0;unsigned waiting_buffer=0;
    uint32_t profile_samples=0;
    const uint32_t pixel_period=(pixel_hz+SP_GAME_TICK_HZ-1u)/SP_GAME_TICK_HZ;
    uint32_t total_steps=0,dropped_steps=0,frame_log_count=0;
    uint32_t static_hash=0,static_count=0,static_run=0;
    uint32_t previous_cpu_ticks=0,visual_relief_ticks=0;
    for(unsigned i=0;i<320;i++) status[i]=0;
    status[0]=0x53505431u;
    status[36]=pixel_hz;status[37]=hz; /* 帧记录的时钟换算 */
    if(!hz || !pixel_hz || platform_init(platform)) fail(1);
    if(!assets_ready) load_assets();
    /* Re-entering the game clears status[], while immutable assets stay loaded. */
    status[16]=((const uint32_t *)(uintptr_t)STARPORT_PACK_ADDRESS)[3];
    status[17]=starport_asset_source;
    if(sp_runtime_init(&runtime,game_storage,sizeof(game_storage)) ||
       sp_render_list_init(&commands,(sp_render_command *)STARPORT_COMMAND_ADDRESS,SP_COMMAND_CAPACITY)!=SP_RENDER_OK) fail(2);
    if(!(*(volatile uint32_t *)(engine.base+ENGINE_REG_CAPS)&ENGINE_CAP_RECT_LIST) ||
       display_set_height(display,SP_SCREEN_H) ||
       engine_set_source_window(engine,STARPORT_TEXTURE_ADDRESS,STARPORT_TEXTURE_ADDRESS+SP_ASSET_TEXTURE_CAPACITY) ||
       engine_cache_configure(engine,1,1,1) || engine_cache_policy(engine,0,0,64) ||
       platform_schedule(platform,3,4,2,256) || frame_init(frame)) fail(3);
    bake_hud_layer();
    runtime.view.debug.enabled=false;
    video_link_configure(display.base,VIDEO_LINK_GAME,0,0,0,0,controller_next_epoch());
    bsp_printf("STARPORT_READY 960x540 RECT_LIST=1 A=START B=BIRD X=BURST Y=DASH MENU=PAUSE VIEW=RESTART XBOX=TITLE\r\n");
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
                status[21]=record->sprites;status[23]=result.address;status[26]=record->submit_ticks;
                status[27]=result.present_wait_ticks;status[28]=record->buffer_ticks;
                status[29]=STARPORT_COMMAND_ADDRESS;
                status[30]=STARPORT_WIRE_ADDRESS+((retired-1u)&1u)*STARPORT_WIRE_SLOT_BYTES;
                if(last_presented) {
                    uint64_t span=result.presented_time-last_presented;
                    /* 按真实显示间隔统计错过的逻辑步；长调试停顿不计入游戏速度。 */
                    if(span<=pixel_hz/4u) {
                        uint32_t intervals=((uint32_t)span+pixel_period/2u)/pixel_period;
                        if(intervals>1u) dropped_steps+=intervals-1u;
                    }
                }
                last_presented=result.presented_time;status[33]=dropped_steps;
                if(!fps_begin) fps_begin=result.presented_time;
                else {
                    ++fps_frames;
                    /* GPU work and presented FPS share the completed sample window. */
                    fps_draw_ticks+=result.render_ticks;
                    uint64_t span=result.presented_time-fps_begin;
                    if(span>=pixel_hz/2u) {
                        status[25]=(uint32_t)((uint64_t)fps_frames*pixel_hz*10u/span);
                        profile_sample=1;
                        runtime.view.debug=(sp_view_debug_stats){
                            .enabled=runtime.view.debug.enabled,.fps_x10=status[25],
                            .logic_us=to_us(record->logic_ticks,hz),.view_us=to_us(record->view_ticks,hz),
                            .draw_us=to_us((uint32_t)(fps_draw_ticks/fps_frames),hz),.logic_steps=record->logic_steps,
                            .submit_us=to_us(record->submit_ticks,hz),.present_us=to_us(result.present_wait_ticks,hz),
                            .buffer_us=to_us(record->buffer_ticks,hz),
                            .enemies=record->enemies,.commands=record->commands,.sprites=record->sprites,.presented_frames=retired,
                            .repeat_frames=result.repeat_frames,.underflow_frames=result.underflow_frames,.read_errors=result.read_errors
                        };
                        fps_begin=result.presented_time;fps_frames=0;fps_draw_ticks=0;
                    }
                }
                for(unsigned i=0;i<32;i++) status[40+i]=result.perf[i];
                {
                    /* 帧记录：呈现时刻（像素时钟）、逻辑/画面准备/硬件绘制耗时、步数、命令数、敌人数。
                     * status[34] 为累计条数，主机按它取最近的 STARPORT_FRAME_LOG_ENTRIES 条。 */
                    volatile uint32_t *entry=(volatile uint32_t *)STARPORT_FRAME_LOG_ADDRESS+
                        (frame_log_count%STARPORT_FRAME_LOG_ENTRIES)*8u;
                    entry[0]=(uint32_t)result.presented_time;entry[1]=record->logic_ticks;
                    entry[2]=record->logic_steps|(record->sprites<<16); /* 高 16 位为本帧贴图命令数 */
                    entry[3]=record->view_ticks;entry[4]=result.render_ticks;
                    entry[5]=record->commands;entry[6]=record->enemies;entry[7]=record->tick;
                    status[34]=++frame_log_count;
                }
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
            if(capturing==2 && !pending) status[35]=3;
            if(capturing!=1 || pending) continue;
        }
        if(!capturing && controller.command_pending) {
            char reply[360];
            int accepted=sp_demo_console_execute(runtime.game,controller.command,reply,sizeof(reply));
            bsp_printf("SP %d %s %s\r\n",(int)controller.command_id,accepted ? "OK" : "ERR",reply);
            controller.command_pending=0;runtime.snapshot_current=0;
        }
        if(!capturing && controller.game.population_pending &&
           (sp_game_get_phase(runtime.game)==SP_GAME_PHASE_RUNNING || sp_game_get_phase(runtime.game)==SP_GAME_PHASE_PAUSED)) {
            controller.game.population_pending=0;runtime.snapshot_current=0;
            if(!controller.game.population) (void)sp_game_debug_demo(runtime.game,false);
            else {
                (void)sp_game_debug_demo_target(runtime.game,controller.game.population);
                (void)sp_game_debug_demo(runtime.game,true);
            }
        }
        if(pending==2) {
            if(!waiting_buffer) {buffer_begin=now();waiting_buffer=1;}
            continue;
        }
        /* 显示完成一帧后补充一帧，保持两个在途帧，每帧只推进一次逻辑。
         * 显示的 60 Hz 就是游戏时基；不再让独立 CPU 定时器与垂直刷新争相位，
         * 也不在两帧都占用时累积没有对应画面的逻辑步。 */
        uint32_t logic_ticks=0,logic_steps=0;
        if(!capturing) {
            uint32_t begin=now();
            if(sp_runtime_step(&runtime)) fail(5);
            if(runtime.feedback_events) bsp_printf("HAP %d\r\n",(int)runtime.feedback_events);
            logic_ticks=now()-begin;logic_steps=1;
            status[32]=++total_steps;
        }
        game_frame_t *record=&frames[submitted&1u];
        record->buffer_ticks=waiting_buffer ? now()-buffer_begin : 0;waiting_buffer=0;
        uint32_t begin=now();
        engine_rect_command_t *wire=(engine_rect_command_t *)(STARPORT_WIRE_ADDRESS+(submitted&1u)*STARPORT_WIRE_SLOT_BYTES);
        encode_context.wire=wire;
        for(unsigned i=0;i<STARPORT_TEXTURE_CHECK_WORDS;i++) encode_context.checked[i]=0;
        commands.on_append=encode_on_append;
        encode_context.hashing=runtime.snapshot.phase!=SP_GAME_PHASE_RUNNING;
        encode_context.hash=2166136261u;encode_context.idempotent=0;
        if(!capturing && sp_game_get_phase(runtime.game)==SP_GAME_PHASE_RUNNING) {
            if(previous_cpu_ticks>hz/1000u*13u) visual_relief_ticks=60u;
            else if(previous_cpu_ticks<hz/1000u*11u && visual_relief_ticks) --visual_relief_ticks;
            runtime.view.reduce_minor_fx=visual_relief_ticks!=0u;
            if(visual_relief_ticks) ++status[74];
        }
        if(sp_runtime_render(&runtime,&commands)) fail(6);
        if(!commands.count) fail(8);
        publish();
        /* 静止画面复用：三缓冲下本帧取得的空闲图面，最近一次绘制不早于前 3 次提交。
         * 线协议命令表与前 3 次提交逐条相同（暂停菜单、结算等冻结画面）时，该图面已经
         * 是本帧画面，只重画最后一条非 Alpha 命令，省去整屏 Alpha 暗化与冻结战场重绘。
         * 逻辑仍按每次呈现推进一步，时基不变。status[38] 非零时关闭复用（主机 A/B 对照），
         * status[39] 累计复用帧数。 */
        uint32_t submit_offset=0,submit_count=(uint32_t)commands.count;
        if(encode_context.hashing && encode_context.hash==static_hash && submit_count==static_count) {
            if(static_run<3u) ++static_run;
        } else static_run=0;
        static_hash=encode_context.hashing ? encode_context.hash : 0u;
        static_count=encode_context.hashing ? submit_count : 0u;
        if(static_run>=3u && encode_context.idempotent && !status[38]) {
            submit_offset=encode_context.idempotent-1u;submit_count=1;++status[39];
        }
        record->view_ticks=now()-begin;record->commands=(uint32_t)commands.count;record->sprites=(uint32_t)commands.sprites;
        previous_cpu_ticks=logic_ticks+record->view_ticks;
        record->logic_ticks=logic_ticks;record->logic_steps=logic_steps;
        record->tick=(uint32_t)runtime.snapshot.tick;record->phase=runtime.snapshot.phase;
        record->enemies=runtime.snapshot.active_enemies;record->hp=runtime.snapshot.player_hp;
        record->state_hash=runtime.snapshot.state_hash;record->boss_hp=runtime.snapshot.boss_hp;
        begin=now();
        if(frame_submit_rects(frame,(uint32_t)(uintptr_t)(wire+submit_offset),submit_count,
                              SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2,
                              CONTROLLER_FRAME_GAME|(submitted+1u),&record->slot)) fail(13);
        record->submit_ticks=now()-begin;
        ++submitted;++pending;status[1]=submitted;status[31]=pending;
        if(capturing==1) status[35]=2;
    }
}
