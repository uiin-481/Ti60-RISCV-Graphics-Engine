#ifndef STARPORT_COMMANDS_H
#define STARPORT_COMMANDS_H
#include "rect_list.h"
#include "sp/assets.h"
#define STARPORT_SPRITE_FRAME_CAPACITY 1024u
typedef struct { uint16_t top, height; } starport_sprite_rows;
typedef struct {
    uint16_t first[SP_ASSET_COUNT], side[SP_ASSET_COUNT], columns[SP_ASSET_COUNT];
    starport_sprite_rows frames[STARPORT_SPRITE_FRAME_CAPACITY];
} starport_sprite_bounds;
/* Prepare once after loading the immutable RGB565 textures. Retain full row
 * widths so the FPGA keeps the original horizontal burst alignment. */
int starport_prepare_sprite_bounds(const sp_texture *textures,starport_sprite_bounds *bounds);
int starport_encode_rects(const sp_render_list *list,const sp_texture *textures,
                          const starport_sprite_bounds *bounds,
                          engine_rect_command_t *output,size_t capacity);
#endif
