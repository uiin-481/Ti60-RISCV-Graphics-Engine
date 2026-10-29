#ifndef STARPORT_COMMANDS_H
#define STARPORT_COMMANDS_H
#include "rect_list.h"
#include "sp/assets.h"
#define STARPORT_SPRITE_FRAME_CAPACITY 1024u
typedef struct { uint16_t top, height; } starport_sprite_rows;
typedef struct {
    uint16_t first[SP_TEXTURE_COUNT], side[SP_TEXTURE_COUNT], columns[SP_TEXTURE_COUNT];
    /* ceil(65536/side)：坐标 x<65536 时 (x*r)>>16 在 x 为 side 整数倍时恰为商，
     * 再乘回 side 即可同时判定整除，替代每条命令的硬件除法。 */
    uint32_t reciprocal[SP_TEXTURE_COUNT];
    starport_sprite_rows frames[STARPORT_SPRITE_FRAME_CAPACITY];
} starport_sprite_bounds;
/* Prepare once after loading the immutable RGB565 textures. Retain full row
 * widths so the FPGA keeps the original horizontal burst alignment. */
int starport_prepare_sprite_bounds(const sp_texture *textures,starport_sprite_bounds *bounds);
int starport_encode_rects(const sp_render_list *list,const sp_texture *textures,
                          const starport_sprite_bounds *bounds,
                          engine_rect_command_t *output,size_t capacity);
/* 单条编码：checked 为每帧清零的纹理校验位图（STARPORT_TEXTURE_CHECK_WORDS 个字），
 * 供追加命令时立即编码；返回值与 starport_encode_rects 的逐条错误码相同。 */
#define STARPORT_TEXTURE_CHECK_WORDS ((SP_TEXTURE_COUNT+31u)/32u)
int starport_encode_rect(const sp_render_command *command,const sp_texture *textures,
                         const starport_sprite_bounds *bounds,uint32_t *checked,
                         engine_rect_command_t *output);
#endif
