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
static unsigned packet_size(uint8_t kind) {
    switch(kind) {
        case 0x55: case 0x56: case 0x57: return 5;
        case 0x72: case 0x73: return 12;
        default: return 0;
    }
}
static int dispatch(controller_t *s,unsigned size) {
    const uint8_t *b=s->packet;
    if(gamepad_serial_crc(b,size-1)!=b[size-1]) {
        if(size==12) s->demo_serial.rejected++;
        else if(b[1]==0x55) s->game.rejected++;
        return 0;
    }
    /* A matching CRC establishes this frame boundary. Reject invalid
     * parameters without decoding any of their payload as another frame. */
    if(b[1]==0x57) {
        if(b[2]>1 || b[3]) return 1;
        if(s->requested_mode!=b[2]) clear_game(s);
        s->requested_mode=b[2];s->mode_ack_pending=1;
    } else if(b[1]==0x58) {
        if(!(b[2]|b[3]) || !b[4] || b[4]>CONTROLLER_COMMAND_MAX || size!=(unsigned)b[4]+6u) return 1;
        for(unsigned i=0;i<b[4];i++) if(b[5+i]<32 || b[5+i]>126) return 1;
        /* The web interface waits for a matching reply before sending another command. */
        if(!s->command_pending) {
            for(unsigned i=0;i<b[4];i++) s->command[i]=(char)b[5+i];
            s->command[b[4]]=0;s->command_id=(uint16_t)(b[2]|((unsigned)b[3]<<8));
            s->command_pending=1;
        }
    } else if(b[1]==0x72 || b[1]==0x73) {
        int accepted=0;
        s->demo_serial.used=0;
        for(unsigned i=0;i<size;i++) accepted=demo_serial_feed(&s->demo_serial,b[i],&s->demo);
        if(!accepted) return 1;
        if(s->requested_mode!=CONTROLLER_DEMO) {
            clear_game(s);s->mode_ack_pending=1;
        }
        s->requested_mode=CONTROLLER_DEMO;s->demo_revision++;
    } else {
        unsigned value=b[2]|((unsigned)b[3]<<8);
        if((b[1]==0x55 && (value&~(GAMEPAD_SERIAL_HELD_MASK|GAMEPAD_SERIAL_EVENT_MASK))) || (b[1]==0x56 && value>GAMEPAD_SERIAL_MAX_POPULATION)) {
            if(b[1]==0x55) s->game.rejected++;
            return 1;
        }
        if(s->requested_mode==CONTROLLER_GAME) {
            s->game.count=0;
            for(unsigned i=0;i<size;i++) gamepad_serial_feed(&s->game,b[i],
                GAMEPAD_SERIAL_HELD_MASK,GAMEPAD_SERIAL_EVENT_MASK);
        }
    }
    return 1;
}
void controller_feed(controller_t *s,uint8_t byte) {
    /* One stream has one frame boundary. Never feed a settings payload to
     * the input/mode decoders while its enclosing packet is incomplete. */
    s->packet[s->packet_used++]=byte;
    while(s->packet_used) {
        unsigned discard=1;
        if(s->packet[0]==0xaa) {
            if(s->packet_used<2) return;
            unsigned size=packet_size(s->packet[1]);
            if(s->packet[1]==0x58) {
                if(s->packet_used<5) return;
                if(s->packet[4]>=1 && s->packet[4]<=CONTROLLER_COMMAND_MAX) size=(unsigned)s->packet[4]+6u;
            }
            if(size) {
                if(s->packet_used<size) return;
                if(dispatch(s,size)) discard=size;
            }
        }
        s->packet_used=(uint8_t)(s->packet_used-discard);
        for(unsigned i=0;i<s->packet_used;i++) s->packet[i]=s->packet[i+discard];
    }
}
