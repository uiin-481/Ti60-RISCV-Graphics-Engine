#ifndef SP_HW_PROTOCOL_H
#define SP_HW_PROTOCOL_H

/* Proposed accelerator ABI v1. No physical MMIO/DDR address is fixed here.
 * The wire representation is little-endian. Do not DMA a host struct unless
 * target byte order, layout, cache ownership and DMA visibility are verified.
 */
#include <stddef.h>
#include <stdint.h>

#define SP_HW_ABI_VERSION UINT32_C(0x00010000)
#define SP_HW_DEVICE_ID UINT32_C(0x53504231)
#define SP_HW_DISPLAY_ID UINT32_C(0x53504431)
#define SP_HW_DESCRIPTOR_BYTES UINT32_C(64)
#define SP_HW_DESCRIPTOR_WORDS UINT32_C(16)
#define SP_HW_DESCRIPTOR_ALIGNMENT UINT32_C(64)
#define SP_HW_AXI_DATA_BYTES UINT32_C(16)
#define SP_HW_PIXEL_BYTES UINT32_C(2)
#define SP_HW_MAX_DIMENSION UINT32_C(65535)
#define SP_HW_MAX_BATCH_COMMANDS UINT32_C(4096)
#define SP_HW_OP_MASK UINT32_C(0x000000ff)
#define SP_HW_FLAGS_SHIFT UINT32_C(8)
#define SP_HW_FLAGS_MASK UINT32_C(0x0000ff00)
#define SP_HW_OP_FLAGS_RESERVED_MASK UINT32_C(0xffff0000)
#define SP_HW_COLOR_MASK UINT32_C(0x0000ffff)
#define SP_HW_KEY_SHIFT UINT32_C(16)
#define SP_HW_ALPHA_MASK UINT32_C(0x000000ff)

enum sp_hw_opcode {
    SP_HW_OP_FILL = 1,
    SP_HW_OP_COPY = 2,
    SP_HW_OP_KEY = 3,
    SP_HW_OP_ALPHA = 4
};

enum sp_hw_flag {
    /* Unshifted flag: encode at SP_HW_FLAGS_SHIFT. ALPHA only. */
    SP_HW_FLAG_KEY_ENABLE = 1
};

enum sp_hw_pixel_format { SP_HW_FORMAT_RGB565 = 1 };

enum sp_hw_capability {
    SP_HW_CAP_FILL = 1u << 0,
    SP_HW_CAP_COPY = 1u << 1,
    SP_HW_CAP_KEY = 1u << 2,
    SP_HW_CAP_ALPHA = 1u << 3,
    SP_HW_CAP_ALPHA_KEY = 1u << 4,
    SP_HW_CAP_PERF_SNAPSHOT = 1u << 5
};

typedef struct sp_hw_descriptor {
    uint32_t op_flags;    /* 0x00: opcode [7:0], flags [15:8]. */
    uint32_t src_addr;    /* 0x04: DMA-visible physical byte address. */
    uint32_t dst_addr;    /* 0x08: DMA-visible physical byte address. */
    uint32_t src_pitch;   /* 0x0c: bytes per source row. */
    uint32_t dst_pitch;   /* 0x10: bytes per destination row. */
    uint32_t width;       /* 0x14: pixels, 1..65535. */
    uint32_t height;      /* 0x18: rows, 1..65535. */
    uint32_t color_key;   /* 0x1c: fill RGB565 [15:0], key RGB565 [31:16]. */
    uint32_t alpha;       /* 0x20: global alpha [7:0], zero high bits. */
    uint32_t tag;         /* 0x24: opaque command/debug identifier. */
    uint32_t reserved[6]; /* 0x28..0x3c: MUST be zero. */
} sp_hw_descriptor_t;

enum sp_hw_descriptor_offset {
    SP_HW_DESC_OP_FLAGS = 0x00,
    SP_HW_DESC_SRC_ADDR = 0x04,
    SP_HW_DESC_DST_ADDR = 0x08,
    SP_HW_DESC_SRC_PITCH = 0x0c,
    SP_HW_DESC_DST_PITCH = 0x10,
    SP_HW_DESC_WIDTH = 0x14,
    SP_HW_DESC_HEIGHT = 0x18,
    SP_HW_DESC_COLOR_KEY = 0x1c,
    SP_HW_DESC_ALPHA = 0x20,
    SP_HW_DESC_TAG = 0x24,
    SP_HW_DESC_RESERVED = 0x28
};

/* Relative byte offsets, 32-bit aligned accesses. All register addresses
 * below are design proposals, not vendor BSP addresses. RO / RW / WO / W1C
 * semantics are specified in docs/architecture/04_FPGA模块与寄存器协议.md.
 */
enum sp_hw_register {
    SP_HW_REG_ID = 0x000,
    SP_HW_REG_VERSION = 0x004,
    SP_HW_REG_CAPS = 0x008,
    SP_HW_REG_STATUS = 0x00c,
    SP_HW_REG_CONTROL = 0x010,
    SP_HW_REG_CMD_BASE = 0x014,
    SP_HW_REG_CMD_COUNT = 0x018,
    SP_HW_REG_SUBMIT_SEQ = 0x01c,
    SP_HW_REG_DOORBELL = 0x020,
    SP_HW_REG_ACTIVE_SEQ = 0x024,
    SP_HW_REG_COMPLETED_SEQ = 0x028,
    SP_HW_REG_FAILED_SEQ = 0x02c,
    SP_HW_REG_IRQ_STATUS = 0x030,
    SP_HW_REG_IRQ_ENABLE = 0x034,
    SP_HW_REG_IRQ_ACK = 0x038,
    SP_HW_REG_ERROR_CODE = 0x03c,
    SP_HW_REG_ERROR_CMD_INDEX = 0x040,
    SP_HW_REG_ERROR_TAG = 0x044,
    SP_HW_REG_ERROR_ADDR = 0x048,
    SP_HW_REG_OUTSTANDING_RD = 0x04c,
    SP_HW_REG_OUTSTANDING_WR = 0x050,
    SP_HW_REG_PERF_SNAPSHOT = 0x054,
    SP_HW_REG_SNAPSHOT_SEQ = 0x058,
    SP_HW_REG_CYCLES_LO = 0x060,
    SP_HW_REG_CYCLES_HI = 0x064,
    SP_HW_REG_RD_BYTES_LO = 0x068,
    SP_HW_REG_RD_BYTES_HI = 0x06c,
    SP_HW_REG_WR_BYTES_LO = 0x070,
    SP_HW_REG_WR_BYTES_HI = 0x074,
    SP_HW_REG_PIXEL_WRITES_LO = 0x078,
    SP_HW_REG_PIXEL_WRITES_HI = 0x07c,
    SP_HW_REG_STALL_CYCLES_LO = 0x080,
    SP_HW_REG_STALL_CYCLES_HI = 0x084,
    SP_HW_REG_COMMANDS_LO = 0x088,
    SP_HW_REG_COMMANDS_HI = 0x08c
};

enum sp_hw_status {
    SP_HW_STATUS_IDLE = 1u << 0,
    SP_HW_STATUS_BUSY = 1u << 1,
    SP_HW_STATUS_ERROR = 1u << 2,
    SP_HW_STATUS_DRAINING = 1u << 3,
    SP_HW_STATUS_HALTED = 1u << 4
};

enum sp_hw_control {
    SP_HW_CONTROL_DRAIN_REQUEST = 1u << 0,
    SP_HW_CONTROL_SOFT_RESET = 1u << 1
};

enum sp_hw_irq {
    SP_HW_IRQ_DONE = 1u << 0,
    SP_HW_IRQ_ERROR = 1u << 1,
    SP_HW_IRQ_DRAINED = 1u << 2
};

enum sp_hw_error {
    SP_HW_ERROR_NONE = 0,
    SP_HW_ERROR_SUBMISSION = 1,
    SP_HW_ERROR_DESCRIPTOR = 2,
    SP_HW_ERROR_ADDRESS = 3,
    SP_HW_ERROR_ALIGNMENT = 4,
    SP_HW_ERROR_UNSUPPORTED = 5,
    SP_HW_ERROR_AXI_READ = 6,
    SP_HW_ERROR_AXI_WRITE = 7,
    SP_HW_ERROR_ABORTED = 8,
    SP_HW_ERROR_INTERNAL = 9
};

/* The display controller has a SEPARATE BSP-supplied MMIO base. */
enum sp_hw_display_register {
    SP_HW_DISP_ID = 0x000,
    SP_HW_DISP_VERSION = 0x004,
    SP_HW_DISP_CAPS = 0x008,
    SP_HW_DISP_STATUS = 0x00c,
    SP_HW_DISP_CONTROL = 0x010,
    SP_HW_DISP_WIDTH = 0x014,
    SP_HW_DISP_HEIGHT = 0x018,
    SP_HW_DISP_PITCH = 0x01c,
    SP_HW_DISP_FORMAT = 0x020,
    SP_HW_DISP_FRONT_ADDR = 0x024,
    SP_HW_DISP_NEXT_ADDR = 0x028,
    SP_HW_DISP_SWAP_SEQ = 0x02c,
    SP_HW_DISP_REQUEST_SWAP = 0x030,
    SP_HW_DISP_PRESENTED_SEQ = 0x034,
    SP_HW_DISP_RELEASED_ADDR = 0x038,
    SP_HW_DISP_RELEASED_SEQ = 0x03c,
    SP_HW_DISP_IRQ_STATUS = 0x040,
    SP_HW_DISP_IRQ_ENABLE = 0x044,
    SP_HW_DISP_IRQ_ACK = 0x048,
    SP_HW_DISP_PERF_SNAPSHOT = 0x04c,
    SP_HW_DISP_SNAPSHOT_SEQ = 0x050,
    SP_HW_DISP_VBLANKS_LO = 0x060,
    SP_HW_DISP_VBLANKS_HI = 0x064,
    SP_HW_DISP_PRESENTS_LO = 0x068,
    SP_HW_DISP_PRESENTS_HI = 0x06c,
    SP_HW_DISP_UNDERRUNS_LO = 0x070,
    SP_HW_DISP_UNDERRUNS_HI = 0x074
};

enum sp_hw_display_capability {
    SP_HW_DISPLAY_CAP_RGB565 = 1u << 0,
    SP_HW_DISPLAY_CAP_VBLANK_SWAP = 1u << 1,
    SP_HW_DISPLAY_CAP_RELEASE_FENCE = 1u << 2,
    SP_HW_DISPLAY_CAP_PERF_SNAPSHOT = 1u << 3
};

enum sp_hw_display_status {
    SP_HW_DISPLAY_STATUS_ENABLED = 1u << 0,
    SP_HW_DISPLAY_STATUS_SWAP_PENDING = 1u << 1,
    SP_HW_DISPLAY_STATUS_VBLANK = 1u << 2,
    SP_HW_DISPLAY_STATUS_UNDERRUN = 1u << 3,
    SP_HW_DISPLAY_STATUS_QUIESCENT = 1u << 4
};

enum sp_hw_display_control {
    SP_HW_DISPLAY_CONTROL_ENABLE = 1u << 0,
    SP_HW_DISPLAY_CONTROL_DISABLE_REQUEST = 1u << 1
};

enum sp_hw_display_irq {
    SP_HW_DISPLAY_IRQ_VBLANK = 1u << 0,
    SP_HW_DISPLAY_IRQ_PRESENTED = 1u << 1,
    SP_HW_DISPLAY_IRQ_RELEASED = 1u << 2,
    SP_HW_DISPLAY_IRQ_UNDERRUN = 1u << 3
};

#if defined(__cplusplus)
#define SP_HW_STATIC_ASSERT(c, m) static_assert(c, m)
#elif defined(__STDC_VERSION__) && __STDC_VERSION__ >= 201112L
#define SP_HW_STATIC_ASSERT(c, m) _Static_assert(c, m)
#else
#error "hw_protocol.h requires C11 or C++11 for ABI layout assertions"
#endif

SP_HW_STATIC_ASSERT(sizeof(uint32_t) == 4, "uint32_t must be four bytes");
SP_HW_STATIC_ASSERT(sizeof(sp_hw_descriptor_t) == 64, "descriptor must be 64 bytes");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, op_flags) == 0x00, "op_flags offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, src_addr) == 0x04, "src_addr offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, dst_addr) == 0x08, "dst_addr offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, src_pitch) == 0x0c, "src_pitch offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, dst_pitch) == 0x10, "dst_pitch offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, width) == 0x14, "width offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, height) == 0x18, "height offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, color_key) == 0x1c, "color_key offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, alpha) == 0x20, "alpha offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, tag) == 0x24, "tag offset");
SP_HW_STATIC_ASSERT(offsetof(sp_hw_descriptor_t, reserved) == 0x28, "reserved offset");

#undef SP_HW_STATIC_ASSERT
#endif
