#include "bsp.h"
#include "clint.h"
#include "vexriscv.h"
#include "bitblt_demo.h"
#include "software_render.h"
#include "display.h"
#include "platform.h"
#include "video_link.h"

#define ASSETS 0x800000u
#define TEXTURES 0x900000u
#define PICTURE0 0xb00000u
#define PICTURE1 0xc00000u
#define HUD 0xe00000u
#define TABLES 0x1000000u
#define TABLE_BYTES 0x24000u
#define LOG_ADDRESS 0xa00000u
static display_t display={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
static platform_t platform={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};
static volatile uint32_t *const status=(volatile uint32_t *)LOG_ADDRESS;
static demo_config_t config;
static demo_metrics_t metrics;
static uint32_t clock_hz,submitted,last_epoch,repeat_base;
static uint64_t first_present,render_sum;
static unsigned samples,hud_dirty;
static unsigned stress_ready;
static demo_config_t stress_config;

static uint32_t now(void) { return clint_getTimeLow(SYSTEM_CLINT_CTRL); }
static uint32_t us(uint32_t ticks) { return (uint32_t)((uint64_t)ticks*1000000u/clock_hz); }
static void flush(void) {
    __asm__ volatile("fence iorw,iorw" ::: "memory");
    data_cache_invalidate_all();
    __asm__ volatile("fence iorw,iorw" ::: "memory");
}
static void fail(unsigned code) {
    status[15]=code;bsp_printf("SOFTWARE_BOARD_ERROR %d\r\n",(int)code);
    for(;;) __asm__ volatile("nop");
}
static void configure(const video_link_state_t *link) {
    if(demo_config_decode(&config,link->config&65535u,link->config>>16,link->details,link->style)) fail(3);
    uint32_t start=now();
    flush();
    volatile uint32_t *m=(volatile uint32_t *)&metrics;
    for(unsigned i=0;i<sizeof(metrics)/sizeof(uint32_t);i++) m[i]=0;
    if(config.test==DEMO_TEST_STRESS && (!stress_ready || config.count!=stress_config.count ||
        config.size!=stress_config.size || config.alpha!=stress_config.alpha || config.concentrated!=stress_config.concentrated)) {
        demo_stress_prepare(&config,(void *)DEMO_STRESS_ADDRESS);
        flush();stress_ready=1;stress_config=config;
    }
    metrics.prepare_us=us(now()-start);
    samples=0;first_present=render_sum=0;last_epoch=link->epoch;
    hud_dirty=1;
}
static void basic(const engine_surface_t *target,unsigned phase) {
    const engine_asset_t *a=(const engine_asset_t *)(uintptr_t)ASSETS;
    engine_surface_t sources[DEMO_SOURCE_COUNT];
    demo_sources(sources,a,PICTURE0,PICTURE1,DEMO_LANDSCAPE_BASE_NIGHT,HUD);
    demo_rect_t commands[8];
    for(unsigned first=0;;) {
        unsigned count=demo_test_commands(&config,phase,first,commands,8);
        if(!count) break;
        for(unsigned i=0;i<count;i++) {
            const demo_rect_t *c=&commands[i];
            engine_surface_t view=demo_source_view(c,sources);
            if(software_rectangle(c->op,target,c->x,c->y,c->source?&view:0,
                c->width,c->height,(uint16_t)c->color,DEMO_KEY,(uint8_t)c->alpha,c->key)) fail(4);
        }
        first+=count;
    }
}
int main(void) {
    bsp_init();for(unsigned i=0;i<32;i++) status[i]=0;
    status[0]=0x53574231u;
    if(platform_init(platform)) fail(1);
    clock_hz=*(volatile uint32_t *)(platform.base+PLATFORM_REG_CLOCK_HZ);
    if(!clock_hz || video_link_read(display.base,VIDEO_LINK_REG_ID)!=VIDEO_LINK_ID) fail(2);
    demo_assets((engine_asset_t *)(uintptr_t)ASSETS,(void *)TEXTURES,TEXTURES,HUD);
    demo_scene_assets((engine_asset_t *)(uintptr_t)ASSETS,(void *)DEMO_EXTRA_ADDRESS,DEMO_EXTRA_ADDRESS);
    demo_picture((uint16_t *)PICTURE0,0);demo_picture((uint16_t *)PICTURE1,1);
    demo_picture((uint16_t *)DEMO_NIGHT_ADDRESS,2);
    demo_landscape_prepare((void *)DEMO_LANDSCAPE_BASE_DAY,(void *)DEMO_LANDSCAPE_BASE_NIGHT,
        (void *)DEMO_LANDSCAPE_DISC);
    uint16_t *front=(uint16_t *)0x200000u;
    for(unsigned i=0;i<DEMO_WIDTH*DEMO_HEIGHT;i++) front[i]=0;
    flush();
    if(display_set_height(display,DEMO_HEIGHT) || display_configure(display,0x200000u,0x400000u,0x600000u,DEMO_WIDTH*2u,0)) fail(5);
    for(;;) {int done=display_config_poll(display);if(done<0) fail(6);if(done) break;}
    bsp_printf("SOFTWARE_BOARD_READY CPU=960x1080 OUTPUT=1080p60\r\n");
    unsigned configured=0,paused_drawn=0;
    for(;;) {
        video_link_state_t link;
        if(video_link_read(display.base,VIDEO_LINK_REG_ERRORS)) fail(7);
        if(!video_link_snapshot(display.base,&link)) continue;
        status[1]=link.mode;status[2]=link.epoch;status[3]=link.phase;status[4]=link.sequence;
        if(link.mode==VIDEO_LINK_GAME) {configured=stress_ready=0;continue;}
        if(!configured || link.epoch!=last_epoch) {configure(&link);configured=1;paused_drawn=0;}
        if(config.paused && paused_drawn) continue;
        engine_surface_t target;
        int acquired=display_acquire_back_cpu(display,&target);
        if(acquired==-1) continue;
        if(acquired) fail(8);
        if(hud_dirty) {demo_hud((uint16_t *)HUD,&config,&metrics,1);hud_dirty=0;}
        else demo_hud_metrics((uint16_t *)HUD,&config,&metrics);
        unsigned phase=demo_motion_phase(&config,link.phase,link.sequence);
        if(config.test==DEMO_TEST_LANDSCAPE) {
            uint32_t prepare=now();demo_landscape_update(&config,phase);metrics.prepare_us=us(now()-prepare);
        } else if(config.mode) {
            uint32_t prepare=now();
            if(config.test==DEMO_TEST_STRESS) demo_stress_update(&config,phase,(void *)DEMO_STRESS_ADDRESS,0);
            else demo_instances(&config,phase,(engine_instance_t *)(uintptr_t)TABLES);
            metrics.prepare_us=us(now()-prepare);
        }
        flush();
        uint32_t start=now();
        if(config.mode) {
            uint32_t instances=config.test==DEMO_TEST_STRESS?DEMO_STRESS_ADDRESS:TABLES;
            engine_scene_t scene={target,ASSETS,DEMO_ASSETS,instances,
                demo_instance_count(&config),0,0,0,DEMO_BACKGROUND,0,0};
            if(software_render(&scene)) fail(9);
        } else basic(&target,phase);
        flush();uint32_t draw_us=us(now()-start);
        video_link_state_t after;
        if(!video_link_snapshot(display.base,&after) || after.mode!=VIDEO_LINK_DEMO || after.epoch!=last_epoch) continue;
        uint32_t token=++submitted;
        if(!token) token=++submitted;
        if(display_publish_cpu(display,token,token)) fail(10);
        display_presentation_t presentation;
        for(;;) {int done=display_poll(display,token,&presentation);if(done<0) fail(11);if(done) break;}
        render_sum+=draw_us;samples++;
        metrics.render_us=(uint32_t)(render_sum/samples);
        if(draw_us>metrics.render_max_us) metrics.render_max_us=draw_us;
        if(!first_present) {
            first_present=presentation.presented_time;
            repeat_base=*(volatile uint32_t *)(display.base+DISPLAY_REG_REPEAT_FRAMES);
        }
        if(samples>1 && presentation.presented_time>first_present)
            metrics.fps10=(uint32_t)((uint64_t)(samples-1)*presentation.clock_hz*10u/(presentation.presented_time-first_present));
        metrics.repeats=*(volatile uint32_t *)(display.base+DISPLAY_REG_REPEAT_FRAMES)-repeat_base;
        status[5]=submitted;status[6]=metrics.fps10;status[7]=metrics.render_us;
        status[8]=metrics.render_max_us;status[9]=metrics.repeats;status[10]=target.address;
        status[11]=config.count;status[12]=demo_config_flags(&config);
        paused_drawn=1;
        if(samples>=120) {samples=0;first_present=render_sum=0;metrics.render_max_us=0;}
    }
}
