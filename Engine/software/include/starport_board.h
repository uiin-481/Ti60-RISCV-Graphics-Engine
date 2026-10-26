#ifndef STARPORT_BOARD_H
#define STARPORT_BOARD_H
/* All ranges are disjoint from the demo, scanout buffers and firmware. */
#define STARPORT_TEXTURE_ADDRESS 0x06000000u
#define STARPORT_PACK_ADDRESS 0x07000000u
#define STARPORT_COMMAND_ADDRESS 0x07600000u
#define STARPORT_WIRE_ADDRESS 0x07400000u
#define STARPORT_WIRE_SLOT_BYTES 0x00100000u
#define STARPORT_STATUS_ADDRESS 0x00a00000u
/* 每个已呈现帧一条 32 字节记录的环形缓冲（命令表 0x07600000 起约 704 KiB 之后），
 * 主机一次读出统计平均帧率与 1% 最低帧率，不靠 JTAG 暂停抽样。 */
#define STARPORT_FRAME_LOG_ADDRESS 0x07800000u
#define STARPORT_FRAME_LOG_ENTRIES 4096u
#define STARPORT_FLASH_ADDRESS 0x00400000u
#define STARPORT_FLASH_SOURCE 0x464c5348u
#define STARPORT_JTAG_SOURCE 0x4a544147u
extern volatile unsigned starport_asset_source;
#endif
