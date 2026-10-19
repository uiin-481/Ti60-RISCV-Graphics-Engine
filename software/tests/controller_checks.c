#include <assert.h>
#include <stdio.h>
#include "controller.h"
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
    assert(cases==12 && state.demo_serial.rejected>0);fclose(file);
    printf("CONTROLLER_PASS cases=%u mode_crc_and_noise=pass held_release=pass demo_and_game=pass\n",cases);
}
