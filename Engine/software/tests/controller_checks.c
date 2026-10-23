#include <assert.h>
#include <stdio.h>
#include "controller.h"
static void packet_atomicity(void) {
    /* Valid settings can contain an entire valid short control packet.
     * A UART poll may end at any byte; no prefix may change application/input. */
    const uint8_t kinds[]={0x55,0x56,0x57};
    for(unsigned kind=0;kind<sizeof(kinds);kind++) {
        controller_t state;controller_init(&state);
        unsigned mode=kinds[kind]==0x57 ? CONTROLLER_DEMO : CONTROLLER_GAME;
        state.requested_mode=mode;state.mode_ack_pending=0;
        uint8_t bytes[12]={0xaa,0x72,0,4,18,0,0xaa,kinds[kind],1,0,0,0};
        bytes[10]=gamepad_serial_crc(bytes+6,4);
        bytes[11]=gamepad_serial_crc(bytes,11);
        for(unsigned i=0;i<11;i++) {
            controller_feed(&state,bytes[i]);
            assert(state.requested_mode==mode && !state.mode_ack_pending);
            assert(!state.game.held && !state.game.population_pending && !state.game.packets);
            assert(!state.demo_revision && !state.demo_serial.accepted);
        }
        controller_feed(&state,bytes[11]);
        assert(state.requested_mode==CONTROLLER_DEMO && state.demo_serial.accepted==1);
        assert(state.demo_revision==1 && state.demo.width==512);
    }
}
static void rejected_packet_atomicity(void) {
    /* A correct CRC establishes the complete frame even when its settings
     * are invalid. Payload bytes must never become separate commands. */
    const uint8_t kinds[]={0x55,0x56,0x57};
    for(unsigned outer=0x72;outer<=0x73;outer++) for(unsigned kind=0;kind<sizeof(kinds);kind++) {
        controller_t state;controller_init(&state);
        unsigned mode=kinds[kind]==0x57 ? CONTROLLER_DEMO : CONTROLLER_GAME;
        state.requested_mode=mode;state.mode_ack_pending=0;
        uint8_t bytes[12]={0xaa,(uint8_t)outer,0,4,128,0,0xaa,kinds[kind],1,0,0,0};
        bytes[10]=gamepad_serial_crc(bytes+6,4);
        bytes[11]=gamepad_serial_crc(bytes,11);
        for(unsigned i=0;i<sizeof(bytes);i++) {
            controller_feed(&state,bytes[i]);
            assert(state.requested_mode==mode && !state.mode_ack_pending);
            assert(!state.game.held && !state.game.population_pending && !state.game.packets);
            assert(!state.demo_revision && !state.demo_serial.accepted);
        }
        assert(state.demo_serial.rejected==1 && !state.packet_used);
    }
    controller_t state;controller_init(&state);
    uint8_t command[12]={0xaa,0x58,1,0,6,0xaa,0x57,0,0,0,'x',0};
    command[9]=gamepad_serial_crc(command+5,4);
    command[11]=gamepad_serial_crc(command,11);
    for(unsigned i=0;i<sizeof(command);i++) controller_feed(&state,command[i]);
    assert(!state.command_pending && state.requested_mode==CONTROLLER_GAME && !state.mode_ack_pending);
    assert(!state.packet_used);
}
int main(int argc,char **argv) {
    assert(argc==2);FILE *file=fopen(argv[1],"rb");assert(file);
    controller_t state;controller_init(&state);unsigned cases=0;
    for(;;) {
        int size=fgetc(file);if(size==EOF) break;
        unsigned char expected[7];assert(fread(expected,1,7,file)==7);
        for(int i=0;i<size;i++) {int byte=fgetc(file);assert(byte!=EOF);controller_feed(&state,(uint8_t)byte);}
        assert(state.requested_mode==expected[0]);
        assert(state.demo.count==(unsigned)(expected[1]|expected[2]<<8));
        assert(demo_config_flags(&state.demo)==expected[3]);
        assert(state.game.held==expected[4]);
        assert(state.game.population==(unsigned)(expected[5]|expected[6]<<8));
        assert(state.active_mode==CONTROLLER_GAME); // Parser cannot acknowledge an unpresented mode.
        cases++;
    }
    assert(cases==17 && state.demo_serial.rejected>0);fclose(file);
    packet_atomicity();
    rejected_packet_atomicity();
    printf("CONTROLLER_PASS cases=%u mode_crc_and_noise=pass held_release=pass demo_and_game=pass rejected_payload_isolation=7\n",cases);
}
