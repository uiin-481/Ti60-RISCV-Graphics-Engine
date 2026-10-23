#include "fpga_parser.h"
#include "controller.h"
static controller_t state;
void fpga_reset(void) { controller_init(&state); }
void fpga_receive(const uint8_t *data, size_t size) {
    for (size_t i = 0; i < size; ++i) controller_feed(&state, data[i]);
}
fpga_snapshot fpga_state(void) {
    return (fpga_snapshot){state.requested_mode, state.demo.count, state.demo.width, state.demo.height,
        state.demo.alpha, state.demo.color, state.demo.picture, state.demo.key_enable,
        state.game.held, state.game.population, state.demo.test};
}
unsigned fpga_take_command(char *line, size_t capacity) {
    if (!state.command_pending || capacity<sizeof(state.command)) return 0;
    for(size_t i=0;i<sizeof(state.command);++i) line[i]=state.command[i];
    state.command_pending=0;
    return state.command_id;
}
