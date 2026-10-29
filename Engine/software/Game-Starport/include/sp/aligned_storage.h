#ifndef SP_ALIGNED_STORAGE_H
#define SP_ALIGNED_STORAGE_H

/* MSVC's C library may not expose C11 max_align_t in C mode.
 * Provide an explicitly 16-byte-aligned buffer for game storage instead.
 * This is sufficient for the current sp_game layout on supported targets.
 * sp_game_init() additionally validates the buffer's actual alignment.
 */
#if defined(_MSC_VER)
#define SP_ALIGNAS_16 __declspec(align(16))
#define SP_ALIGNAS_64 __declspec(align(64))
#else
#define SP_ALIGNAS_16 _Alignas(16)
#define SP_ALIGNAS_64 _Alignas(64)
#endif
/* 16 字节对齐即可正确运行；按 64 字节（cache 行）对齐时实体槽的热字段不跨行，
 * 板端用 SP_ALIGNAS_64。 */

#endif /* SP_ALIGNED_STORAGE_H */
