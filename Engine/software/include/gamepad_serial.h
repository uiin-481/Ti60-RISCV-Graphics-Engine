#ifndef GAMEPAD_SERIAL_H
#define GAMEPAD_SERIAL_H
#include <stdint.h>
#include "platform.h"

/* AA 55 framing with caller-selected held/event bits, CRC-8.
 * These masks describe the production Starport controller. */
#define GAMEPAD_SERIAL_HELD_MASK 0x100fu
#define GAMEPAD_SERIAL_EVENT_MASK 0x2ff0u
#define GAMEPAD_SERIAL_MAX_POPULATION 768u
#define GAMEPAD_SERIAL_POLL_HZ 1000u
typedef struct {
    uint8_t bytes[5], count;
    uint16_t held, pressed, released;
    uint32_t packets, rejected, input_packets;
    uint16_t population;
    uint8_t population_pending,reserved;
} gamepad_serial_t;

uint8_t gamepad_serial_crc(const uint8_t *bytes, unsigned count);
void gamepad_serial_feed(gamepad_serial_t *state, uint8_t byte,
                         uint16_t held_mask, uint16_t event_mask);
/* Consume accumulated edges once, preserving short taps between game ticks. */
void gamepad_serial_input(gamepad_serial_t *state, platform_input_t *physical);
#endif
