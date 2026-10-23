#ifndef GRAPHICS_CONTROLLER_H
#define GRAPHICS_CONTROLLER_H
#include "bitblt_demo.h"
#include "gamepad_serial.h"
enum { CONTROLLER_DEMO=0, CONTROLLER_GAME=1 };
#define CONTROLLER_FRAME_GAME 0x80000000u
#define CONTROLLER_GAME_TEXTURES 0x06000000u
#define CONTROLLER_DEMO_TEXTURES 0x900000u
#define CONTROLLER_COMMAND_MAX 95u
#define CONTROLLER_PACKET_MAX (CONTROLLER_COMMAND_MAX+6u)
typedef struct {
    unsigned requested_mode, active_mode, mode_ack_pending;
    demo_config_t demo;
    demo_serial_t demo_serial;
    gamepad_serial_t game;
    uint32_t demo_revision;
    uint8_t packet[CONTROLLER_PACKET_MAX], packet_used;
    char command[CONTROLLER_COMMAND_MAX+1u];
    uint16_t command_id;
    uint8_t command_pending;
} controller_t;
extern controller_t controller;
void controller_init(controller_t *state);
void controller_feed(controller_t *state,uint8_t byte);
void controller_poll(void);
void controller_presented(unsigned mode);
unsigned controller_next_epoch(void);
void demo_run(void);
void demo_prepare(void);
void game_run(void);
#endif
