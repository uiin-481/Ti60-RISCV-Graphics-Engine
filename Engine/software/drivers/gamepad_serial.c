#include "gamepad_serial.h"

uint8_t gamepad_serial_crc(const uint8_t *bytes, unsigned count) {
    uint8_t crc=0;
    for(unsigned i=0;i<count;i++) {
        crc^=bytes[i];
        for(unsigned bit=0;bit<8;bit++)
            crc=(uint8_t)((crc<<1)^((crc&0x80u) ? 0x07u : 0u));
    }
    return crc;
}

void gamepad_serial_feed(gamepad_serial_t *s,uint8_t byte,
                         uint16_t held_mask,uint16_t event_mask) {
    /* Keep a sliding five-byte window: corrupt/truncated packets cannot move
     * the next packet boundary permanently. No allocation or blocking reads. */
    s->bytes[s->count++]=byte;
    if(s->count<5) return;
    uint16_t value=(uint16_t)(s->bytes[2]|((uint16_t)s->bytes[3]<<8));
    if(s->bytes[0]==0xaa && s->bytes[1]==0x56 && value<=GAMEPAD_SERIAL_MAX_POPULATION &&
       gamepad_serial_crc(s->bytes,4)==s->bytes[4]) {
        s->population=value;s->population_pending=1;s->packets++;s->count=0;
    } else if(s->bytes[0]==0xaa && s->bytes[1]==0x55 && !(value&~(held_mask|event_mask)) &&
              gamepad_serial_crc(s->bytes,4)==s->bytes[4]) {
        uint16_t held=value&held_mask;
        s->pressed|=(uint16_t)((held&~s->held)|(value&event_mask));
        s->released|=(uint16_t)(s->held&~held);
        s->held=held;
        s->input_packets++;
        s->packets++;
        s->count=0;
    } else {
        if(s->bytes[0]==0xaa && s->bytes[1]==0x55) s->rejected++;
        for(unsigned i=0;i<4;i++) s->bytes[i]=s->bytes[i+1];
        s->count=4;
    }
}

void gamepad_serial_input(gamepad_serial_t *s,platform_input_t *input) {
    input->held|=s->held;
    input->pressed|=s->pressed;
    input->released=(input->released|s->released)&~input->held;
    s->pressed=0;
    s->released=0;
}
