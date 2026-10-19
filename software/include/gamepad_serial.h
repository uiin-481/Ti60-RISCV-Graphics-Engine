#ifndef GAMEPAD_SERIAL_H
#define GAMEPAD_SERIAL_H
#include <stdint.h>
#include "platform.h"

/* AA 55, little-endian six held bits + three one-shot event bits, CRC-8. */
#define GAMEPAD_SERIAL_HELD_MASK 0x003fu
#define GAMEPAD_SERIAL_EVENT_MASK 0x01c0u
#define GAMEPAD_SERIAL_POLL_HZ 1000u
typedef struct {
    uint8_t bytes[5], count;
    uint16_t held, pressed, released;
    uint32_t packets, rejected;
    uint16_t population;
    uint8_t population_pending,reserved;
} gamepad_serial_t;

uint8_t gamepad_serial_crc(const uint8_t *bytes, unsigned count);
void gamepad_serial_feed(gamepad_serial_t *state, uint8_t byte);
/* Consume accumulated edges once, preserving short taps between game ticks. */
void gamepad_serial_input(gamepad_serial_t *state, platform_input_t *physical);
#endif
