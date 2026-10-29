#ifndef SP_RENDER_H
#define SP_RENDER_H

#include <stddef.h>
#include <stdint.h>

/* 画面准备每帧对每个实体都要走的函数集中在同一段连续地址，避免在 8 KiB 指令 cache 中
 * 互相挤出；只影响板端代码摆放，主机构建不使用。 */
#if defined(__GNUC__) && defined(__riscv)
#define SP_HOT_RENDER __attribute__((section(".text.sp_hot_render")))
#else
#define SP_HOT_RENDER
#endif

#ifdef __cplusplus
extern "C" {
#endif

/* Native commands are an application interface, NOT a DMA/wire ABI.
 * Pixel memory is little-endian RGB565 (R[15:11], G[10:5], B[4:0]); byte
 * access permits unaligned CPU pointers. Dimensions/extents are bounded to
 * the proposed hardware ABI. */
#define SP_RENDER_MAX_DIMENSION UINT32_C(65535)

typedef enum sp_render_status {
    SP_RENDER_OK = 0,
    SP_RENDER_INVALID_ARGUMENT,
    SP_RENDER_CAPACITY,
    SP_RENDER_INVALID_COMMAND,
    SP_RENDER_INVALID_SURFACE,
    SP_RENDER_INVALID_ASSET,
    SP_RENDER_ADDRESS_RANGE,
    SP_RENDER_SOURCE_DEST_ALIAS
} sp_render_status;

typedef struct sp_surface {
    uint8_t *pixels;
    uint32_t width;
    uint32_t height;
    uint32_t pitch_bytes;
    size_t byte_size;
} sp_surface;

typedef struct sp_texture {
    const uint8_t *pixels;
    uint32_t width;
    uint32_t height;
    uint32_t pitch_bytes;
    size_t byte_size;
} sp_texture;

typedef struct sp_asset_registry {
    const sp_texture *textures;
    size_t count;
} sp_asset_registry;

typedef enum sp_render_op {
    SP_RENDER_FILL = 1,
    SP_RENDER_COPY = 2,
    SP_RENDER_KEY = 3,
    SP_RENDER_ALPHA = 4
} sp_render_op;

enum sp_render_flags { SP_RENDER_FLAG_KEY_ENABLE = 1 }; /* ALPHA only. */
/* Short spelling retained for early callers; new code should use the prefix. */
#define SP_RENDER_KEY_ENABLE SP_RENDER_FLAG_KEY_ENABLE

typedef struct sp_render_command {
    sp_render_op op;
    uint32_t flags;
    uint32_t src_asset_id; /* Zero-based registry index; zero is valid. */
    int32_t src_x;
    int32_t src_y;
    int32_t dst_x;
    int32_t dst_y;
    uint32_t width;
    uint32_t height;
    uint16_t fill_color;
    uint16_t color_key;
    uint8_t alpha; /* Global, straight alpha, range 0..255. */
} sp_render_command;

typedef struct sp_render_list {
    sp_render_command *commands; /* Caller-owned fixed storage. */
    size_t capacity;
    size_t count;
    sp_render_status status; /* Sticky error until reset. */
    size_t sprites; /* 本帧 KEY/ALPHA 贴图命令数，即同屏 Sprite 数（调试叠加层显示） */
    /* 可选：每条命令存入后立即调用（板端用来就地编码，免去整表读回）。
     * 返回非 0 时列表置 SP_RENDER_INVALID_ARGUMENT。init 置 NULL，reset 保留。 */
    int (*on_append)(const sp_render_command *command, size_t index, void *user);
    void *on_append_user;
} sp_render_list;

sp_render_status sp_render_list_init(sp_render_list *list,
                                     sp_render_command *storage,
                                     size_t capacity);
void sp_render_list_reset(sp_render_list *list);
sp_render_status sp_render_list_append(sp_render_list *list,
                                       const sp_render_command *command);

/* Synchronous software reference. Preserves submission order, does not
 * allocate, and never presents a frame. All commands are validated before
 * any write. On non-OK, caller MUST discard this frame and must not present.
 * Zero extents/fully clipped valid commands are successful no-ops. Source
 * and destination declared memory ranges must be disjoint. No concurrent
 * mutation is allowed; list/registry metadata must not alias destination. */
sp_render_status sp_sw_execute(sp_surface *dst,
                               const sp_asset_registry *assets,
                               const sp_render_list *list);

#ifdef __cplusplus
}
#endif
#endif
