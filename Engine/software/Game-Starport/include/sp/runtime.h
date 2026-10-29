#ifndef SP_RUNTIME_H
#define SP_RUNTIME_H
#include "sp/assets.h"
#include "sp/camera.h"
#include "sp/hitstop.h"
/* 普通敌人同时存活上限取核心容量。正常对局最快每 8 步刷一只，远到不了这个数；
 * 更高的数量只在演示压力测试中出现，用来测同屏极限。 */
#ifndef SP_RUNTIME_MAX_ENEMIES
#define SP_RUNTIME_MAX_ENEMIES 768u
#endif

/* Identical fixed-tick presentation state on the PC and the board. */
typedef struct sp_runtime {
    sp_game *game;
    sp_game_config config;
    sp_game_snapshot snapshot;
    sp_view_config view;
    sp_camera camera;
    sp_hitstop_state hitstop;
    sp_input input;
    uint8_t feedback_events;
    sp_game_phase previous_phase;
    uint32_t last_kill_events;
    unsigned kill_kick_frames;
    uint32_t last_boss_cancel_events; /* 上一步的 Boss 消弹计数（转场、终爆） */
    unsigned boss_shake_frames;       /* 消弹后的强震剩余帧 */
    int64_t map_origin_x, map_origin_y; /* 上一步的世界原点，用于同步平移摄像机 */
    /* 1：snapshot 与游戏状态一致，绘制直接复用（每次快照要遍历全部实体槽）。
     * 在 sp_runtime_step 之外修改游戏（控制台、调试命令）的调用方须清零。 */
    uint8_t snapshot_current;
} sp_runtime;

int sp_runtime_init(sp_runtime *runtime, void *storage, size_t bytes);
void sp_runtime_input(sp_runtime *runtime, sp_input input);
int sp_runtime_step(sp_runtime *runtime);
int sp_runtime_render(sp_runtime *runtime, sp_render_list *commands);
#endif
