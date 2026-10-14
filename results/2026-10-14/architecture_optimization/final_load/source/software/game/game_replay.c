#include "game_replay.h"

uint32_t game_demo_input(uint32_t t) {
    uint32_t input=GAME_SHOOT;
    unsigned phase=t%480u;
    if (phase<120) input|=GAME_RIGHT;
    else if (phase<240) input|=GAME_LEFT|GAME_SLOW;
    else if (phase<360) input|=GAME_LEFT;
    else input|=GAME_RIGHT|GAME_SLOW;
    if (t==600 || t==660) input|=GAME_PAUSE;
    if (t==900 || t==1200) input|=GAME_SKILL;
    return input;
}
