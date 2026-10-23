#include "bsp.h"
#include "uart.h"
#include "clint.h"
#include "controller.h"
#include "frame.h"
controller_t controller;
static uint32_t clock_hz,last_serial,epoch,last_input;
static unsigned announced;
static void acknowledge(void) {
    if(announced && controller.mode_ack_pending && controller.active_mode==controller.requested_mode) {
        bsp_printf("APP %d\r\n",(int)controller.active_mode);controller.mode_ack_pending=0;
    }
}
void controller_poll(void) {
    uint32_t now=clint_getTimeLow(SYSTEM_CLINT_CTRL);
    if(now-last_serial<clock_hz/1000u) return;
    last_serial=now;unsigned count=uart_readOccupancy(SYSTEM_UART_0_IO_CTRL);
    if(count>SYSTEM_UART_0_IO_PARAMETER_RX_FIFO_DEPTH) count=SYSTEM_UART_0_IO_PARAMETER_RX_FIFO_DEPTH;
    uint32_t before=controller.game.input_packets;
    for(unsigned i=0;i<count;i++) controller_feed(&controller,(uint8_t)uart_read(SYSTEM_UART_0_IO_CTRL));
    if(controller.game.input_packets!=before) last_input=now;
    if(controller.game.held && (uint32_t)(now-last_input)>=clock_hz/2u) {
        controller.game.released|=controller.game.held;
        controller.game.pressed&=(uint16_t)~GAMEPAD_SERIAL_HELD_MASK;
        controller.game.held=0;
    }
    if(controller.command_pending && controller.requested_mode!=CONTROLLER_GAME) {
        bsp_printf("SP %d ERR Select game mode first.\r\n",(int)controller.command_id);
        controller.command_pending=0;
    }
    acknowledge();
}
unsigned controller_next_epoch(void) {return ++epoch;}
void controller_presented(unsigned mode) {
    if(mode==controller.active_mode) {announced=1;acknowledge();}
}
static void fail(void) {
    bsp_printf("CONTROLLER_ERROR INIT\r\n");
    for(;;) __asm__ volatile("nop");
}
int main(void) {
    bsp_init();controller_init(&controller);
    platform_t p={IO_APB_SLAVE_0_INPUT+PLATFORM_APB_OFFSET};
    engine_t e={IO_APB_SLAVE_0_INPUT};display_t d={IO_APB_SLAVE_0_INPUT+DISPLAY_APB_OFFSET};
    if(platform_init(p)) fail();
    clock_hz=*(volatile uint32_t *)(p.base+PLATFORM_REG_CLOCK_HZ);
    if(!clock_hz) fail();
    // Prepare immutable demo data before interactive mode switching starts.
    demo_prepare();
    uint32_t token;
    if(!clock_hz || engine_set_window(e,0x200000,0x400000) || engine_begin_frame(e) ||
       engine_fill_submit(e,0x200000,960,540,1920,0x0841,&token)) fail();
    for(;;) {uint32_t result;int done=engine_poll(e,token,&result);if(done<0 || (done&&result)) fail();if(done) break;}
    if(display_set_height(d,540) || display_configure(d,0x200000,0x400000,0x600000,1920,CONTROLLER_FRAME_GAME)) fail();
    for(;;) {int done=display_config_poll(d);if(done<0) fail();if(done) break;}
    bsp_printf("CONTROLLER_READY DEMO=0 GAME=1\r\n");
    for(;;) {
        controller.active_mode=controller.requested_mode;announced=0;controller.mode_ack_pending=1;
        if(controller.active_mode==CONTROLLER_DEMO) demo_run();else game_run();
    }
}
