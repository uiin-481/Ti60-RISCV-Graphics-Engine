#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "gamepad_serial.h"
#include "game.h"

static void feed(gamepad_serial_t *s,const uint8_t *bytes,unsigned size) {
    for(unsigned i=0;i<size;i++) gamepad_serial_feed(s,bytes[i]);
}
static void packet(gamepad_serial_t *s,uint16_t value) {
    uint8_t bytes[5]={0xaa,0x55,(uint8_t)value,(uint8_t)(value>>8),0};
    bytes[4]=gamepad_serial_crc(bytes,4);feed(s,bytes,5);
}
static game_t game;
int main(int argc,char **argv) {
    assert(argc==2);
    assert(gamepad_serial_crc((const uint8_t *)"123456789",9)==0xf4);
    FILE *f=fopen(argv[1],"rb");assert(f);
    for(unsigned value=0;value<512;value++) {
        gamepad_serial_t s={0};uint8_t bytes[5];
        assert(fread(bytes,1,5,f)==5);
        /* Browser encoder -> real firmware parser, at every byte boundary. */
        for(unsigned i=0;i<4;i++) { gamepad_serial_feed(&s,bytes[i]);assert(!s.packets); }
        gamepad_serial_feed(&s,bytes[4]);
        assert(s.packets==1 && s.held==(value&63) && s.pressed==value);
    }
    assert(fgetc(f)==EOF);fclose(f);
    const uint8_t right_shoot[5]={0xaa,0x55,0x22,0,3};
    for(unsigned bit=0;bit<40;bit++) {
        gamepad_serial_t s={0};uint8_t bad[5];memcpy(bad,right_shoot,5);
        bad[bit/8]^=(uint8_t)(1u<<(bit%8));feed(&s,bad,5);
        assert(s.packets==0 && s.held==0 && s.pressed==0);
        feed(&s,right_shoot,5);assert(s.packets==1 && s.held==34);
    }
    for(unsigned cut=1;cut<5;cut++) {
        gamepad_serial_t s={0};feed(&s,right_shoot,cut);feed(&s,right_shoot,5);
        assert(s.packets==1 && s.held==34);
    }
    gamepad_serial_t s={0};
    const uint8_t noise[]={0xff,0xaa,0xaa,0x55,0x0,0xaa,0x55};feed(&s,noise,sizeof(noise));
    packet(&s,0x200);assert(!s.packets); /* Reserved bits, with a valid CRC. */
    packet(&s,GAME_RIGHT);packet(&s,0);
    platform_input_t input={0};gamepad_serial_input(&s,&input);
    assert(!input.held && (input.pressed&GAME_RIGHT) && (input.released&GAME_RIGHT));
    input=(platform_input_t){0};gamepad_serial_input(&s,&input);assert(!input.pressed && !input.released);
    game_init(&game,123);
    packet(&s,GAME_SHOOT|GAME_PAUSE);input=(platform_input_t){0};gamepad_serial_input(&s,&input);
    game_step_events(&game,input.held,input.pressed,0,0);assert(game.paused);
    for(unsigned i=0;i<3;i++) {
        packet(&s,GAME_SHOOT);input=(platform_input_t){0};gamepad_serial_input(&s,&input);
        game_step_events(&game,input.held,input.pressed,0,0);assert(game.paused);
    }
    packet(&s,GAME_PAUSE);input=(platform_input_t){0};gamepad_serial_input(&s,&input);
    game_step_events(&game,input.held,input.pressed,0,0);assert(!game.paused);
    packet(&s,GAME_SKILL);packet(&s,0);input=(platform_input_t){0};gamepad_serial_input(&s,&input);
    game_step_events(&game,input.held,input.pressed,0,0);assert(game.skills==2);
    input=(platform_input_t){.held=GAME_LEFT,.pressed=GAME_PAUSE};packet(&s,GAME_SLOW|GAME_SHOOT);
    gamepad_serial_input(&s,&input);assert(input.held==(GAME_LEFT|GAME_SLOW|GAME_SHOOT) && (input.pressed&GAME_PAUSE));
    packet(&s,0);input=(platform_input_t){0};gamepad_serial_input(&s,&input);assert(!input.held);
    printf("GAMEPAD_SERIAL_PASS payloads=512 corruptions=40 truncated=4 short_tap=pass game_events=pass state_bytes=%u\n",(unsigned)sizeof(s));
    return 0;
}
