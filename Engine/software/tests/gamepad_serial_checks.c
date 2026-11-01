#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "gamepad_serial.h"
#include "sp/game.h"
#include "sp/aligned_storage.h"

static void feed(gamepad_serial_t *s,const uint8_t *bytes,unsigned size) {
    for(unsigned i=0;i<size;i++) gamepad_serial_feed(s,bytes[i],
        GAMEPAD_SERIAL_HELD_MASK,GAMEPAD_SERIAL_EVENT_MASK);
}
static void packet(gamepad_serial_t *s,uint16_t value) {
    uint8_t bytes[5]={0xaa,0x55,(uint8_t)value,(uint8_t)(value>>8),0};
    bytes[4]=gamepad_serial_crc(bytes,4);feed(s,bytes,5);
}
static SP_ALIGNAS_16 uint8_t storage[512*1024];
static sp_game *game;
int main(int argc,char **argv) {
    assert(argc==2);
    assert(gamepad_serial_crc((const uint8_t *)"123456789",9)==0xf4);
    FILE *f=fopen(argv[1],"rb");assert(f);
    for(unsigned value=0;value<1024;value++) {
        gamepad_serial_t s={0};uint8_t bytes[5];
        assert(fread(bytes,1,5,f)==5);
        /* Browser encoder -> real firmware parser, at every byte boundary. */
        for(unsigned i=0;i<4;i++) {
            gamepad_serial_feed(&s,bytes[i],GAMEPAD_SERIAL_HELD_MASK,GAMEPAD_SERIAL_EVENT_MASK);
            assert(!s.packets);
        }
        gamepad_serial_feed(&s,bytes[4],GAMEPAD_SERIAL_HELD_MASK,GAMEPAD_SERIAL_EVENT_MASK);
        assert(s.packets==1 && s.held==(value&15) && s.pressed==value);
    }
    const unsigned shoulders[]={0x1000,0x1008,0x3008,0x2000};
    for(unsigned i=0;i<sizeof(shoulders)/sizeof(shoulders[0]);++i) {
        gamepad_serial_t shoulder={0};uint8_t bytes[5];
        assert(fread(bytes,1,5,f)==5);feed(&shoulder,bytes,5);
        assert(shoulder.packets==1 && shoulder.held==(shoulders[i]&GAMEPAD_SERIAL_HELD_MASK));
        assert(shoulder.pressed==shoulders[i]);
        packet(&shoulder,0);assert(!shoulder.held);
    }
    assert(fgetc(f)==EOF);fclose(f);
    const uint8_t down_pause[5]={0xaa,0x55,0x22,0,3};
    for(unsigned bit=0;bit<40;bit++) {
        gamepad_serial_t s={0};uint8_t bad[5];memcpy(bad,down_pause,5);
        bad[bit/8]^=(uint8_t)(1u<<(bit%8));feed(&s,bad,5);
        assert(s.packets==0 && s.held==0 && s.pressed==0);
        feed(&s,down_pause,5);assert(s.packets==1 && s.held==2);
    }
    for(unsigned cut=1;cut<5;cut++) {
        gamepad_serial_t s={0};feed(&s,down_pause,cut);feed(&s,down_pause,5);
        assert(s.packets==1 && s.held==2);
    }
    gamepad_serial_t s={0};
    const uint8_t noise[]={0xff,0xaa,0xaa,0x55,0x0,0xaa,0x55};feed(&s,noise,sizeof(noise));
    packet(&s,0x4000);assert(!s.packets); /* 保留位，CRC 仍有效。 */
    packet(&s,SP_INPUT_MOVE_RIGHT);packet(&s,0);
    platform_input_t input={0};gamepad_serial_input(&s,&input);
    assert(!input.held && (input.pressed&SP_INPUT_MOVE_RIGHT) && (input.released&SP_INPUT_MOVE_RIGHT));
    input=(platform_input_t){0};gamepad_serial_input(&s,&input);assert(!input.pressed && !input.released);
    sp_game_config config;sp_game_config_default(&config);
    assert(sp_game_init(storage,sizeof(storage),&config,&game)==SP_GAME_OK);
    packet(&s,SP_INPUT_CONFIRM); input=(platform_input_t){0}; gamepad_serial_input(&s,&input);
    sp_input action={input.held,input.pressed,input.released};
    assert(sp_game_update(game,&action)==SP_GAME_OK && sp_game_get_phase(game)==SP_GAME_PHASE_RUNNING);
    packet(&s,SP_INPUT_PAUSE); input=(platform_input_t){0}; gamepad_serial_input(&s,&input);
    action=(sp_input){input.held,input.pressed,input.released};
    assert(sp_game_update(game,&action)==SP_GAME_OK && sp_game_get_phase(game)==SP_GAME_PHASE_PAUSED);
    for(unsigned i=0;i<3;i++) {
        packet(&s,0);input=(platform_input_t){0};gamepad_serial_input(&s,&input);
        action=(sp_input){input.held,input.pressed,input.released};
        assert(sp_game_update(game,&action)==SP_GAME_OK && sp_game_get_phase(game)==SP_GAME_PHASE_PAUSED);
    }
    packet(&s,SP_INPUT_CANCEL);input=(platform_input_t){0};gamepad_serial_input(&s,&input);
    action=(sp_input){input.held,input.pressed,input.released};
    assert(sp_game_update(game,&action)==SP_GAME_OK && sp_game_get_phase(game)==SP_GAME_PHASE_RUNNING);
    packet(&s,SP_INPUT_MOVE_RIGHT|SP_INPUT_BURST|SP_INPUT_FOCUS);packet(&s,0);
    input=(platform_input_t){0};gamepad_serial_input(&s,&input);
    action=(sp_input){input.held,input.pressed,input.released};
    assert(sp_game_update(game,&action)==SP_GAME_OK);
    sp_game_snapshot snapshot;assert(sp_game_get_snapshot(game,&snapshot)==SP_GAME_OK);
    assert(snapshot.burst_cooldown>0 && snapshot.dash_fx_ticks>0);
    packet(&s,SP_INPUT_RESTART);input=(platform_input_t){0};gamepad_serial_input(&s,&input);
    action=(sp_input){input.held,input.pressed,input.released};
    /* The original core accepts RESTART on the settlement screen. */
    assert((action.pressed&SP_INPUT_RESTART) && sp_game_update(game,&action)==SP_GAME_OK &&
           sp_game_get_phase(game)==SP_GAME_PHASE_RUNNING);
    printf("GAMEPAD_SERIAL_PASS payloads=1024 corruptions=40 truncated=4 short_tap=pass game_events=pass state_bytes=%u\n",(unsigned)sizeof(s));
    return 0;
}
