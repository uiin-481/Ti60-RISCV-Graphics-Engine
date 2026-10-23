#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "controller.h"
#include "sp/demo_console.h"
#include "sp/aligned_storage.h"

static SP_ALIGNAS_16 unsigned char storage[512*1024];

int main(int argc, char **argv)
{
    controller_t controller;
    sp_game_config config;
    sp_game *game;
    sp_game_snapshot snapshot;
    char reply[360];
    unsigned cases=0,corruptions=0;
    assert(argc==2);
    FILE *file=fopen(argv[1],"rb");assert(file);
    sp_game_config_default(&config);config.max_enemies=96;
    assert(sp_game_init(storage,sizeof(storage),&config,&game)==SP_GAME_OK);
    for (;;) {
        int length=fgetc(file);if(length==EOF) break;
        int success=fgetc(file);assert(success==0 || success==1);
        unsigned char packet[CONTROLLER_PACKET_MAX];
        assert(length>6 && length<=(int)sizeof(packet));
        assert(fread(packet,1,(size_t)length,file)==(size_t)length);
        ++cases;
        if(cases==3) {
            sp_input start={0,SP_INPUT_CONFIRM,0};
            assert(sp_game_update(game,&start)==SP_GAME_OK);
        }
        controller_init(&controller);
        for(int i=0;i<length-1;i++) {
            controller_feed(&controller,packet[i]);
            assert(!controller.command_pending && controller.requested_mode==CONTROLLER_GAME);
        }
        controller_feed(&controller,packet[length-1]);
        assert(controller.command_pending && controller.command_id==cases);
        assert(strlen(controller.command)==packet[4]);
        assert(!memcmp(controller.command,packet+5,packet[4]));
        int result=sp_demo_console_execute(game,controller.command,reply,sizeof(reply));
        if(result!=(success!=0)) fprintf(stderr,"Command %u (%s): result=%d expected=%d reply=%s\n",cases,controller.command,result,success,reply);
        assert(result==(success!=0));
        assert(reply[0] && sp_game_get_snapshot(game,&snapshot)==SP_GAME_OK);
        if(cases==1) assert(strstr(reply,"1..96"));
        if(cases==3) assert(snapshot.demo_ghost_mode);
        if(cases==5) assert(snapshot.active_enemies==96);
        if(cases==8) assert(snapshot.demo_active && snapshot.demo_target==96);
        if(cases==10) assert(!snapshot.demo_active && snapshot.demo_ghost_mode);
        if(cases==11) assert(snapshot.bolt_mode==SP_BOLT_PIERCE);
        if(cases==15) assert(snapshot.boss_hp>0);
        if(cases==16) assert(snapshot.boss_phase==3);
        /* Every one-bit corruption is rejected before the game sees a command. */
        for(int bit=0;bit<length*8;bit++) {
            controller_init(&controller);packet[bit/8]^=(unsigned char)(1u<<(bit%8));
            for(int i=0;i<length;i++) controller_feed(&controller,packet[i]);
            assert(!controller.command_pending);
            packet[bit/8]^=(unsigned char)(1u<<(bit%8));++corruptions;
        }
    }
    fclose(file);assert(cases==22);
    /* Formatting must terminate at every capacity, without overwriting guards. */
    for(size_t capacity=1;capacity<40;capacity++) {
        unsigned char guarded[48];memset(guarded,0xa5,sizeof(guarded));
        assert(sp_demo_console_execute(game,"help 4",(char *)guarded+1,capacity));
        assert(guarded[0]==0xa5 && guarded[capacity]==0 && guarded[capacity+1]==0xa5);
    }
    puts("STARPORT_CONSOLE_CORE_PASS capacity=96 boss_phase=3 bounded_feedback=pass");
    printf("STARPORT_CONSOLE_WIRE_PASS browser_commands=%u single_bit_corruptions=%u partial_packets=pass\n",cases,corruptions);
    return 0;
}
