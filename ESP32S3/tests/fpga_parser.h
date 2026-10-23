#pragma once
#include <stdint.h>
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
typedef struct {
    unsigned mode, count, width, height, alpha, color, picture, key_enable, held, population, test;
} fpga_snapshot;
void fpga_reset(void);
void fpga_receive(const uint8_t *data, size_t size);
fpga_snapshot fpga_state(void);
unsigned fpga_take_command(char *line, size_t capacity);
#ifdef __cplusplus
}
#endif
