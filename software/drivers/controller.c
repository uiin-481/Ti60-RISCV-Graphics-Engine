#include "controller.h"
static void clear_game(controller_t *s) {
    volatile uint8_t *p=(volatile uint8_t *)&s->game;
    for(unsigned i=0;i<sizeof(s->game);i++) p[i]=0;
}
void controller_init(controller_t *s) {
    volatile uint8_t *p=(volatile uint8_t *)s;
    for(unsigned i=0;i<sizeof(*s);i++) p[i]=0;
    s->requested_mode=s->active_mode=CONTROLLER_GAME;s->demo=demo_default();
}
void controller_feed(controller_t *s,uint8_t byte) {
    s->mode_bytes[s->mode_used++]=byte;
    if(s->mode_used==5) {
        const uint8_t *b=s->mode_bytes;
        if(b[0]==0xaa && b[1]==0x57 && b[2]<=1 && b[3]==0 && gamepad_serial_crc(b,4)==b[4]) {
            if(s->requested_mode!=b[2]) clear_game(s);
            s->requested_mode=b[2];s->mode_ack_pending=1;s->mode_used=0;
        } else {
            for(unsigned i=0;i<4;i++) s->mode_bytes[i]=s->mode_bytes[i+1];
            s->mode_used=4;
        }
    }
    if(demo_serial_feed(&s->demo_serial,byte,&s->demo)) {
        if(s->requested_mode!=CONTROLLER_DEMO) clear_game(s);
        if(s->requested_mode!=CONTROLLER_DEMO) s->mode_ack_pending=1;
        s->requested_mode=CONTROLLER_DEMO;s->demo_revision++;
    }
    if(s->requested_mode==CONTROLLER_GAME) gamepad_serial_feed(&s->game,byte);
}
