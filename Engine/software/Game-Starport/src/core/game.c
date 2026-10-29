#include "sp/game.h"
#include "sp/armored_ray.h"

#include <stdalign.h>
#include <stddef.h>
#include <string.h>
#if defined(SP_GRID_POSITION_CHECK) || defined(SP_SLOT_STATE_CHECK)
#include <stdlib.h>
#endif

/* 每步对每个敌人都要执行的两组热路径各自集中在一段连续地址：板端指令 cache 只有
 * 8 KiB 双路，函数散落时会互相挤出，256 个敌人每帧多出数千次 DDR 取指。
 * 只影响代码摆放，不改变语义；主机构建不使用。 */
#if defined(__GNUC__) && defined(__riscv)
#define SP_HOT_MOVE __attribute__((section(".text.sp_hot_move")))
#define SP_HOT_THINK __attribute__((section(".text.sp_hot_think")))
#define SP_NOINLINE __attribute__((noinline))
#else
#define SP_HOT_MOVE
#define SP_HOT_THINK
#define SP_NOINLINE
#endif

#define SP_GAME_SCHEMA_VERSION UINT32_C(1)
#define SP_DEFAULT_RUN_TICKS (UINT32_C(5) * UINT32_C(60) * SP_GAME_TICK_HZ)
#define SP_KNOWN_INPUT_MASK ((UINT32_C(1) << 10) - UINT32_C(1))
#define SP_PLAYER_SLOT UINT16_C(0)
#define SP_INVALID_SLOT UINT16_MAX
#define SP_UPGRADE_COUNT UINT16_C(17)
/* 固定地图沿用 32x24 网格；无限地图覆盖玩家周围的局部窗口
 * [-512,1536)x[-384,1152)，屏幕两侧的敌人不会全挤进边缘格。 */
#define SP_GRID_INFINITE_COLUMNS UINT32_C(64)
#define SP_GRID_INFINITE_ROWS UINT32_C(48)
#define SP_GRID_INFINITE_ORIGIN_X INT32_C(-512)
#define SP_GRID_INFINITE_ORIGIN_Y INT32_C(-384)
#define SP_GRID_CELL_COUNT (SP_GRID_INFINITE_COLUMNS * SP_GRID_INFINITE_ROWS)
_Static_assert(SP_GAME_GRID_COLUMNS == (UINT32_C(1) << 5) &&
               SP_GRID_INFINITE_COLUMNS == (UINT32_C(1) << 6), "grid column shift");
_Static_assert(SP_GAME_GRID_COLUMNS * SP_GAME_GRID_ROWS <= SP_GRID_CELL_COUNT, "grid capacity");
/* 无限地图：玩家局部坐标保持在 [384,640]x[256,512]，越界即整体平移 256px
 * （正好 8 个网格）；离玩家 900px 外的临时实体销毁，Boss 被牵引在屏幕外附近。 */
#define SP_INFINITE_SHIFT INT32_C(256)
#define SP_INFINITE_BOUND INT32_C(12000)
#define SP_INFINITE_CULL_DISTANCE INT64_C(900)
#define SP_INFINITE_BOSS_TETHER_X INT32_C(720)
#define SP_INFINITE_BOSS_TETHER_Y INT32_C(480)
/* Boss patrol is world-space motion with free player camera. Near the
 * north boundary it switches to a lower lane with a rear-facing hull and
 * reverse laser/bullet vectors, then returns north after player retreats. */
#define SP_BOSS_PATROL_RADIUS 176
#define SP_BOSS_PATROL_PERIOD_TICKS 360u
/* 158px keeps the whole 96px Boss in an ordinary 416px-tall following
 * viewport (208px player center - 158px offset - 48px sprite half = 2px).
 * Enlarged horizontal patrol provides additional real separation without
 * solving spacing by locking or moving the camera. */
#define SP_BOSS_FORWARD_OFFSET_Y 160
/* At the north wall, fly BELOW the player rather than camping above it.
 * 140px also keeps the 96px sprite inside a 416px follow viewport. */
#define SP_BOSS_REAR_OFFSET_Y 140
#define SP_BOSS_NORTH_ENTER_Y 218
#define SP_BOSS_NORTH_EXIT_Y 278
#define SP_BOSS_CHASE_SPEED_X 3
#define SP_BOSS_CHASE_SPEED_Y 3
#define SP_BOSS_ENTRY_TICKS UINT8_C(96)
#define SP_BOSS_TURN_TICKS UINT8_C(32)
#define SP_BOSS_BULLET_HIT_RADIUS2 INT64_C(25)
#define SP_BOSS_BULLET_GRAZE_RADIUS2 INT64_C(196)
#define SP_BOSS_LARGE_HIT_RADIUS2 INT64_C(144)
#define SP_BOSS_LARGE_GRAZE_RADIUS2 INT64_C(484)
#define SP_BOSS_LASER_HIT_HALF_WIDTH 7
#define SP_BOSS_LASER_GRAZE_HALF_WIDTH 24
#define SP_BOSS_LASER_GRAZE_COOLDOWN UINT8_C(6)
/* 战斗节奏：三阶段 + 最终段。每个阶段的招式至少完整放一轮才允许掉到下一条
 * 阶段线（未放完时护盾把血量停在线上）；阶段拖过预期时长后破甲倍率逐步上升，
 * 弱构筑也能在两分钟左右结束。最终段限时，超时核心过载自爆。 */
#define SP_BOSS_MAX_HP ((uint16_t)SP_BOSS_HP_MAX)
#define SP_BOSS_FLOOR_2 SP_BOSS_HP_FLOOR2
#define SP_BOSS_FLOOR_3 SP_BOSS_HP_FLOOR3
#define SP_BOSS_FLOOR_4 SP_BOSS_HP_FLOOR4
#define SP_BOSS_BULLET_LIMIT UINT16_C(640)
#define SP_BOSS_BULLET_LIFETIME UINT16_C(300)
#define SP_BOSS_TRANSITION_TICKS UINT16_C(120)
#define SP_BOSS_DEATH_TICKS UINT16_C(180)
#define SP_BOSS_DEATH_COLLAPSE_TICKS UINT16_C(48) /* 最后 48 步播放原有解体动画 */
#define SP_BOSS_LAST_STAND_TICKS UINT16_C(900)
#define SP_BOSS_WEAK_Q8 UINT32_C(384)      /* 核心暴露 x1.5 */
#define SP_BOSS_ARMOR_STEP_Q8 UINT16_C(64) /* 每 3 秒 +0.25 */
#define SP_BOSS_ARMOR_STEP_TICKS UINT32_C(180)
#define SP_BOSS_ARMOR_MAX_Q8 UINT16_C(1024) /* 最高 4 倍 */
#define SP_BOSS_CANCEL_SCORE 5u
#define SP_BOSS_KILL_SCORE 5000u

typedef struct sp_entity_slot {
    sp_entity_view view;
    uint32_t spawn_tick;
    uint16_t generation;
    uint16_t lifetime;
    uint16_t damage;
    uint16_t cooldown;
    uint16_t behavior_timer;
    uint16_t hit_flash;
    uint8_t behavior_state;
    uint8_t alive;
    uint8_t pending_destroy;
    int8_t steering_side;       /* persistent tie-break for ordinary movement */
    /* 以上（前 64 字节）是敌人每步 think/移动/绘制要读的字段；以下只属于子弹、Boss 等。 */
    uint8_t bolt_mode;           /* latched at fire time */
    uint8_t piercing_hit_count;
    /* 穿刺记录只属于玩家子弹；Boss 弹复用这 24 字节保存运动参数，槽大小不变。 */
    union {
        struct {
            uint16_t piercing_indices[6];
            uint16_t piercing_generations[6];
        };
        struct {
            uint16_t angle;      /* 65536 为一圈，0 向右、16384 向下 */
            int16_t turn;        /* 每步转角，同单位 */
            uint16_t turn_ticks; /* 剩余转向步数，0 表示一直转 */
            uint16_t speed;      /* Q8 像素/步 */
            int16_t accel;       /* 每步速度增量，Q8 */
            uint16_t speed_limit;/* 加速时为上限，减速时为下限 */
            uint16_t hold;       /* 减速停住后的停留步数，结束时重新瞄准玩家 */
            uint16_t aim_speed;  /* 重新瞄准后的速度，Q8 */
            uint8_t motion;      /* SP_BULLET_* 位 */
            uint8_t aim_look;    /* 重新瞄准后换成的外观 */
        } bullet;
    };
    uint8_t piercing_capacity;
    uint8_t evolution_branch;
    uint8_t boss_entry_ticks;
    uint8_t boss_turn_ticks;
    uint8_t boss_turn_from_rear;
    /* 补齐到 128 字节：槽起点按 64 字节对齐，前 64 字节的热字段不跨 cache 行。 */
    uint8_t padding[128 - 64 - 2 - 24 - 5];
} sp_entity_slot;
_Static_assert(sizeof(sp_entity_slot) == 128, "实体槽固定 128 字节");
_Static_assert(offsetof(sp_entity_slot, bolt_mode) == 64, "热字段占满前 64 字节");

enum sp_sprinter_state {
    SP_SPRINTER_CHASE = 0,
    SP_SPRINTER_WARNING,
    SP_SPRINTER_DASH,
    SP_SPRINTER_RECOVER
};

#define SP_SPRINTER_WARNING_TICKS UINT16_C(24)
#define SP_SPRINTER_DASH_TICKS UINT16_C(16)
#define SP_SPRINTER_RECOVER_TICKS UINT16_C(32)
#define SP_SPRINTER_CHASE_SPEED 2
#define SP_SPRINTER_DASH_SPEED 6
#define SP_SPRINTER_RECOVER_SPEED 2
#define SP_STEALTH_VISIBLE_TICKS UINT16_C(180)
#define SP_STEALTH_WARNING_TICKS UINT16_C(48)
#define SP_STEALTH_CLOAK_TICKS UINT16_C(240)
#define SP_STEALTH_REVEAL_PERCENT UINT16_C(35)
#define SP_STEALTH_BLINK_MIN UINT16_C(30)
#define SP_STEALTH_BLINK_RANGE UINT16_C(36)
#define SP_STEALTH_BLINK_DISTANCE 22
/* sprite_id: 0 visible, 1 warning, 2 cloaked, 3 low-HP revealed */
static bool sp_is_enemy_kind(sp_entity_kind kind)
{
    return (kind >= SP_ENTITY_CHASER && kind <= SP_ENTITY_ARMORED) || kind == SP_ENTITY_STEALTH;
}
static bool sp_bolt_can_target(const sp_entity_slot *enemy)
{
    return !(enemy->view.kind == SP_ENTITY_STEALTH && enemy->view.sprite_id == 2u);
}
#define SP_ARMORED_SHIELD_PERIOD UINT32_C(180)
#define SP_ARMORED_SHIELD_ACTIVE_TICKS UINT32_C(60)
#define SP_ARMORED_ATTACK_COOLDOWN UINT16_C(150)
/* Distinct tracking, locked telegraph, beam and recovery windows (60 Hz). */
#define SP_ARMORED_CHARGE_TICKS UINT16_C(16)
#define SP_ARMORED_WARNING_TICKS UINT16_C(18)
#define SP_ARMORED_LOCK_TICKS UINT16_C(30)
#define SP_ARMORED_FIRE_TICKS UINT16_C(12)
#define SP_ARMORED_AFTER_TICKS UINT16_C(10)
#define SP_ARMORED_LASER_RANGE SP_ARMORED_RAY_MAX_LENGTH
#define SP_ARMORED_LASER_HALF_WIDTH INT32_C(10)
#define SP_PLAYER_DASH_DISTANCE INT32_C(56)
#define SP_PLAYER_DASH_COOLDOWN UINT8_C(18)
#define SP_PLAYER_REGEN_DELAY (5u * SP_GAME_TICK_HZ)
#define SP_PLAYER_REGEN_DENOMINATOR (20u * SP_GAME_TICK_HZ) /* 5% max HP / second */

enum sp_armored_state {
    SP_ARMORED_STATE_MOVE = 0,
    SP_ARMORED_STATE_CHARGE = 1,
    SP_ARMORED_STATE_WARNING = 2,
    SP_ARMORED_STATE_LOCKED = 3,
    SP_ARMORED_STATE_FIRE = 4,
    SP_ARMORED_STATE_AFTERGLOW = 5
};

struct sp_game {
    /* 放在首位：存储按 64 字节对齐时（板端），每个 128 字节槽的前半正好是一条
     * cache 行，敌人逐帧遍历用到的字段都在这一行里。 */
    sp_entity_slot entities[SP_GAME_MAX_ENTITIES];
    uint32_t entity_limit; /* One past the highest occupied slot; derived, not replay state. */
    sp_game_config config;
    sp_game_phase phase;
    sp_game_phase paused_from;
    uint64_t tick;
    uint32_t remaining_ticks;
    uint32_t gameplay_rng;
    uint32_t visual_rng;
    uint32_t score;
    uint32_t experience;
    uint32_t experience_to_next;
    uint32_t graze_count;
    uint32_t state_hash;
    uint32_t enemy_hit_events; /* only read by the PC hit-stop adapter */
    uint32_t enemy_kill_events; /* monotonic kill event for tiny screen kick */
    uint8_t feedback_events; /* 当次更新的手柄反馈，仅供平台读取。 */
    uint16_t player_level;
    uint16_t player_hp;
    uint16_t player_max_hp;
    uint64_t player_last_hurt_tick;
    uint16_t player_regen_fraction;
    uint16_t player_invincible;
    uint16_t player_hurt_flash;
    uint16_t player_blood_ticks; /* presentation-only blood droplets after real damage */
    uint8_t player_dash_cooldown;
    uint8_t dash_fx_ticks, dash_fx_dir;
    sp_fixed dash_fx_from_x, dash_fx_from_y;
    sp_fixed dash_fx_to_x, dash_fx_to_y;
    uint8_t demo_ghost_mode;
    uint8_t demo_active;
    uint8_t demo_prior_ghost;
    uint16_t demo_target;
    uint8_t bolt_mode;
    uint8_t drone_mode;
    uint8_t weapon_boost;
    uint8_t evolution_branch;
    uint8_t evolution_stage;
    uint8_t boss_mode;
    uint8_t boss_victory;
    int32_t boss_arena_x;
    int32_t boss_arena_y;
    /* Boss 战进度。只有一个 Boss，脚本状态放在这里而不占实体槽。 */
    uint8_t boss_stage;           /* 1..3 阶段，4 最终段 */
    uint8_t boss_script_index;    /* 阶段招式表中的位置 */
    uint8_t boss_attack;          /* sp_boss_attack_id */
    uint8_t boss_rotation_done;   /* 本阶段招式已完整放过一轮 */
    uint8_t boss_shielded;
    uint8_t boss_laser_mode, boss_laser_state;
    int16_t boss_laser_dx[2];
    uint16_t boss_attack_tick, boss_attack_length;
    uint16_t boss_transition;     /* 转场剩余步数 */
    uint16_t boss_death_ticks;
    uint16_t boss_overload_ticks;
    uint16_t boss_armor_q8;
    uint32_t boss_stage_ticks;    /* 本阶段出招时间，用于破甲 */
    uint32_t boss_cancel_events;
    uint32_t boss_shield_hits;
    uint16_t boss_bullets_alive;  /* 派生计数：分配时累加、每步更新后重算 */
    uint16_t boss_alloc_hint;     /* 同一步内连续分配从这里继续找空槽 */
    uint16_t boss_slot_hint;      /* 上次找到 Boss 的槽号，仅作查找缓存，不计入状态哈希 */
    int64_t map_origin_x, map_origin_y; /* 局部 (0,0) 的绝对世界像素 */
    uint16_t grid_columns, grid_rows;   /* 由地图模式决定，不属于回放状态 */
    uint8_t grid_column_shift;          /* 列数为 2 的幂，热路径用移位代替除法 */
    int32_t grid_origin_x, grid_origin_y;
    uint32_t volley_number;
    uint32_t last_nova_tick;
    uint16_t fire_cooldown;
    uint16_t fire_interval;
    uint16_t bolt_damage;
    uint16_t projectile_count;
    uint16_t player_speed;
    uint16_t pickup_radius;
    uint16_t drone_damage;
    uint16_t drone_radius;
    uint16_t shockwave_damage;
    uint16_t shockwave_radius;
    uint16_t shockwave_cooldown;
    uint16_t shockwave_interval;
    uint16_t generation_epoch;
    uint8_t graze_flash;
    uint8_t laser_graze_cooldown;
    uint8_t selected_upgrade;
    uint8_t upgrade_count;
    uint8_t upgrade_levels[SP_GAME_MAX_UPGRADES];
    sp_upgrade_option upgrade_options[SP_GAME_UPGRADE_CHOICES];
#ifndef SP_GRID_STORAGE_ADDRESS
    uint16_t grid_heads[SP_GRID_CELL_COUNT];
    uint16_t grid_next[SP_GAME_MAX_ENTITIES];
    uint16_t grid_cell[SP_GAME_MAX_ENTITIES]; /* live membership, including blinks */
    /* 网格成员的位置副本（x, y）。阻挡查询只读这 8 字节，不必去取 96 字节的实体槽；
     * 网格每步移动前重建，移动经 sp_grid_insert 提交，副本因此始终等于实体位置。 */
    sp_fixed grid_pos[SP_GAME_MAX_ENTITIES][2];
#endif
    /* 每槽一字节的紧凑状态（派生，不属于回放状态）：0 为空槽，存活为 kind，待销毁为
     * SP_SLOT_PENDING|kind。只在分配、标记销毁、回收、生成玩家和 Boss 消弹处改写。
     * 全槽遍历先查这 2 KiB，不必逐个读取 128 字节的实体槽：板端实体槽在 DDR，
     * 每读一个槽头就是一次 cache 未命中。 */
    uint8_t slot_state[SP_GAME_MAX_ENTITIES];
    /* 各槽 view.layer 的紧凑副本，画面准备按图层排序时不必读实体槽。 */
    uint8_t slot_layer[SP_GAME_MAX_ENTITIES];
};

#define SP_SLOT_PENDING UINT8_C(0x80)
/* 正常对局自然刷怪的同屏上限。2026-10-29 复制核心预读与画面准备优化后提高到 384；
 * 实体容量 768 仍只供演示/控制台。 */
#ifndef SP_GAME_NATURAL_MAX_ENEMIES
#define SP_GAME_NATURAL_MAX_ENEMIES 384u
#endif

/* 存活且未待销毁的槽返回其 kind，否则返回 SP_ENTITY_NONE。 */
static inline sp_entity_kind sp_slot_kind(const sp_game *game, uint32_t index)
{
    uint8_t state = game->slot_state[index];
    return (state & SP_SLOT_PENDING) ? SP_ENTITY_NONE : (sp_entity_kind)state;
}

/* 板端定义 SP_GRID_STORAGE_ADDRESS 时，碰撞网格的四个热数组放在该固定地址
 * （CPU 片上本地 RAM），阻挡判定不再读 DDR，也不与硬件绘制抢带宽。此时只允许
 * 一个 sp_game 实例；每次 sp_grid_clear 都会重新初始化，地址内容不跨局保留。
 * 主机构建仍嵌在 sp_game 内，测试照常直接访问字段。 */
#ifdef SP_GRID_STORAGE_ADDRESS
typedef struct {
    uint16_t heads[SP_GRID_CELL_COUNT];
    uint16_t next[SP_GAME_MAX_ENTITIES];
    uint16_t cell[SP_GAME_MAX_ENTITIES];
    sp_fixed pos[SP_GAME_MAX_ENTITIES][2];
} sp_grid_storage;
_Static_assert(sizeof(sp_grid_storage) <= SP_GRID_STORAGE_BYTES, "grid storage capacity");
#define SP_GRID_FIELD(game, name) ((void)(game), ((sp_grid_storage *)(uintptr_t)(SP_GRID_STORAGE_ADDRESS))->name)
#define SP_GRID_HEADS(game) SP_GRID_FIELD(game, heads)
#define SP_GRID_NEXT(game) SP_GRID_FIELD(game, next)
#define SP_GRID_CELL(game) SP_GRID_FIELD(game, cell)
#define SP_GRID_POS(game) SP_GRID_FIELD(game, pos)
#else
#define SP_GRID_HEADS(game) ((game)->grid_heads)
#define SP_GRID_NEXT(game) ((game)->grid_next)
#define SP_GRID_CELL(game) ((game)->grid_cell)
#define SP_GRID_POS(game) ((game)->grid_pos)
#endif

static sp_fixed sp_fixed_from_int(int32_t value)
{
    return (sp_fixed)(value * SP_GAME_FIXED_ONE);
}

static int32_t sp_fixed_to_int(sp_fixed value)
{
    return value / SP_GAME_FIXED_ONE;
}

/* V1 arena artwork has perimeter machinery rather than empty space. Keep
 * collision centers inside the visible floor in scrolling worlds only;
 * retain the exact legacy 0..(size-1) rule for old deterministic replays. */
static int32_t sp_world_min_x(const sp_game *game)
{
    if (game->config.infinite_map) return -SP_INFINITE_BOUND;
    return game->config.world_width > SP_GAME_LEGACY_WORLD_WIDTH ? 100 : 0;
}

static int32_t sp_world_min_y(const sp_game *game)
{
    if (game->config.infinite_map) return -SP_INFINITE_BOUND;
    return game->config.world_height > SP_GAME_LEGACY_WORLD_HEIGHT ? 96 : 0;
}

static int32_t sp_world_max_x(const sp_game *game)
{
    if (game->config.infinite_map) return SP_INFINITE_BOUND;
    return (int32_t)game->config.world_width - 1 - sp_world_min_x(game);
}

static int32_t sp_world_max_y(const sp_game *game)
{
    if (game->config.infinite_map) return SP_INFINITE_BOUND;
    return (int32_t)game->config.world_height - 1 - sp_world_min_y(game);
}

/* Ordinary enemies are 22px disks, independent of sprite/hit-box dimensions.
 * All positions and segments retain Q16.16 precision. With the supported
 * 1024x768 world, dot/cross products fit int64_t; squaring a cross product
 * does not. Compare the two exact 128-bit products using portable C11 limbs
 * (also available on RV32 and MSVC), without float or coordinate truncation. */
#define SP_ENEMY_DIAMETER (INT32_C(22) * SP_GAME_FIXED_ONE)
typedef struct { uint64_t hi, lo; } sp_product128;
static SP_HOT_MOVE sp_product128 sp_multiply_wide(uint64_t a, uint64_t b)
{
    uint64_t a0 = (uint32_t)a, a1 = a >> 32;
    uint64_t b0 = (uint32_t)b, b1 = b >> 32;
    uint64_t t = a0 * b0;
    uint32_t low = (uint32_t)t;
    uint64_t u = a1 * b0 + (t >> 32);
    uint64_t v = a0 * b1 + (uint32_t)u;
    sp_product128 out = {a1 * b1 + (u >> 32) + (v >> 32), (v << 32) | low};
    return out;
}

typedef struct {
    int64_t mx, my, length_squared;
    /* 轴向排除界：dx >= x_hi 等价于 dx >= D 且 dx+mx >= D，其余三条同理。 */
    int64_t x_hi, x_lo, y_hi, y_lo;
    /* 同一组界的 32 位副本。位置被夹在 ±SP_INFINITE_BOUND（固定地图更小）内，两点差
     * 不超过 2^31，32 位差值与 64 位差值相等；位移量远小于 2^30，界同样不溢出。
     * 大多数候选在这里被排除，RV32 上免去 64 位比较。 */
    int32_t x_hi32, x_lo32, y_hi32, y_lo32;
    sp_product128 radius_product;
} sp_enemy_sweep;

static SP_HOT_MOVE sp_enemy_sweep sp_enemy_prepare_sweep(int64_t mx, int64_t my)
{
    const uint64_t r2 = (uint64_t)SP_ENEMY_DIAMETER * SP_ENEMY_DIAMETER;
    sp_enemy_sweep sweep = {mx, my, mx * mx + my * my,
        SP_ENEMY_DIAMETER + (mx < 0 ? -mx : 0), -SP_ENEMY_DIAMETER - (mx > 0 ? mx : 0),
        SP_ENEMY_DIAMETER + (my < 0 ? -my : 0), -SP_ENEMY_DIAMETER - (my > 0 ? my : 0), 0, 0, 0, 0, {0, 0}};
    sweep.x_hi32 = (int32_t)sweep.x_hi; sweep.x_lo32 = (int32_t)sweep.x_lo;
    sweep.y_hi32 = (int32_t)sweep.y_hi; sweep.y_lo32 = (int32_t)sweep.y_lo;
    sweep.radius_product = sp_multiply_wide(r2, (uint64_t)sweep.length_squared);
    return sweep;
}

static SP_HOT_MOVE bool sp_enemy_segment_blocked(int64_t dx, int64_t dy,
                                      const sp_enemy_sweep *sweep)
{
    const int64_t r2 = (int64_t)SP_ENEMY_DIAMETER * SP_ENEMY_DIAMETER;
    int64_t mx = sweep->mx, my = sweep->my;
    int64_t projection;
    int64_t cross;
    sp_product128 left;
    /* A segment outside either expanded axis cannot reach the disk. Keep
     * Q16.16 comparisons exact, including tangency (which is not blocked). */
    if (dx >= sweep->x_hi || dx <= sweep->x_lo || dy >= sweep->y_hi || dy <= sweep->y_lo) return false;
    projection = -(dx * mx + dy * my);
    if (projection <= 0) return dx * dx + dy * dy < r2;
    if (projection >= sweep->length_squared) {
        dx += mx; dy += my;
        return dx * dx + dy * dy < r2;
    }
    cross = dx * my - dy * mx;
    if (cross < 0) cross = -cross;
    left = sp_multiply_wide((uint64_t)cross, (uint64_t)cross);
    return left.hi < sweep->radius_product.hi ||
           (left.hi == sweep->radius_product.hi && left.lo < sweep->radius_product.lo);
}

static SP_HOT_MOVE uint32_t sp_grid_cell_for_position(const sp_game *game, sp_fixed x, sp_fixed y)
{
    int32_t px = sp_fixed_to_int(x) - game->grid_origin_x;
    int32_t py = sp_fixed_to_int(y) - game->grid_origin_y;
    int32_t width = (int32_t)(game->grid_columns * SP_GAME_GRID_CELL_SIZE);
    int32_t height = (int32_t)(game->grid_rows * SP_GAME_GRID_CELL_SIZE);
    /* 固定地图的网格恰好等于世界尺寸，行为与原版一致；超出网格的位置
     * 归入边缘格，查询同样被夹到边缘，因此不会漏判。 */
    if (!game->config.infinite_map) {
        width = game->config.world_width;
        height = game->config.world_height;
    }
    if (px < 0) px = 0;
    if (py < 0) py = 0;
    if (px >= width) px = width - 1;
    if (py >= height) py = height - 1;
    return (((uint32_t)py / SP_GAME_GRID_CELL_SIZE) << game->grid_column_shift) +
           (uint32_t)px / SP_GAME_GRID_CELL_SIZE;
}

/* 依据已写入的 config 选择网格尺寸，再清空全部链表。 */
static void sp_grid_clear(sp_game *game)
{
    uint32_t i;
    if (game->config.infinite_map) {
        game->grid_columns = (uint16_t)SP_GRID_INFINITE_COLUMNS;
        game->grid_rows = (uint16_t)SP_GRID_INFINITE_ROWS;
        game->grid_column_shift = 6u;
        game->grid_origin_x = SP_GRID_INFINITE_ORIGIN_X;
        game->grid_origin_y = SP_GRID_INFINITE_ORIGIN_Y;
    } else {
        game->grid_columns = (uint16_t)SP_GAME_GRID_COLUMNS;
        game->grid_rows = (uint16_t)SP_GAME_GRID_ROWS;
        game->grid_column_shift = 5u;
        game->grid_origin_x = 0;
        game->grid_origin_y = 0;
    }
    for (i = 0; i < SP_GRID_CELL_COUNT; ++i) SP_GRID_HEADS(game)[i] = SP_INVALID_SLOT;
    for (i = 0; i < SP_GAME_MAX_ENTITIES; ++i) {
        SP_GRID_NEXT(game)[i] = SP_INVALID_SLOT;
        SP_GRID_CELL(game)[i] = SP_INVALID_SLOT;
    }
}

static SP_HOT_MOVE void sp_grid_remove(sp_game *game, uint16_t index)
{
    uint16_t cell = SP_GRID_CELL(game)[index];
    uint16_t *link;
    if (cell == SP_INVALID_SLOT) return;
    link = &SP_GRID_HEADS(game)[cell];
    while (*link != index) link = &SP_GRID_NEXT(game)[*link];
    *link = SP_GRID_NEXT(game)[index];
    SP_GRID_CELL(game)[index] = SP_INVALID_SLOT;
    SP_GRID_NEXT(game)[index] = SP_INVALID_SLOT;
}

static SP_HOT_MOVE void sp_grid_insert(sp_game *game, sp_entity_slot *enemy)
{
    uint16_t index = enemy->view.handle.index;
    uint16_t cell = (uint16_t)sp_grid_cell_for_position(game, enemy->view.x, enemy->view.y);
    SP_GRID_POS(game)[index][0] = enemy->view.x;
    SP_GRID_POS(game)[index][1] = enemy->view.y;
    if (SP_GRID_CELL(game)[index] == cell) return;
    sp_grid_remove(game, index);
    SP_GRID_NEXT(game)[index] = SP_GRID_HEADS(game)[cell];
    SP_GRID_HEADS(game)[cell] = index;
    SP_GRID_CELL(game)[index] = cell;
}

static void sp_grid_rebuild_enemies(sp_game *game)
{
    uint32_t i;
    /* Preserve descending slot order before movement: splash damage consumes
     * that order. Relink live members instead of clearing all 2048 slots and
     * every cell; creation, movement and destruction already own membership.
     * 先只清空成员占用的格与链接（读紧凑的 grid_cell，不沿链表逐个摘除），
     * 再按槽号升序头插：每格链表仍为降序，与逐个摘除再插入的结果相同。 */
    for (i = 1; i < game->entity_limit; ++i) {
        uint16_t cell = SP_GRID_CELL(game)[i];
        if (cell == SP_INVALID_SLOT) continue;
        SP_GRID_HEADS(game)[cell] = SP_INVALID_SLOT;
        SP_GRID_CELL(game)[i] = SP_INVALID_SLOT;
        SP_GRID_NEXT(game)[i] = SP_INVALID_SLOT;
    }
    for (i = 1; i < game->entity_limit; ++i)
        if (sp_is_enemy_kind(sp_slot_kind(game, i))) sp_grid_insert(game, &game->entities[i]);
}

/* Query the swept bounding box, not a fixed 3x3 neighborhood. This also
 * handles longer segments without a bounded neighbor array or missed cells.
 * Nearest-blocker ties use coordinates, independent of grid chain order. */
typedef struct {
    uint16_t best;
    int64_t best_distance, best_dx, best_dy;
} sp_enemy_blocker;

static inline void sp_enemy_consider(const sp_game *game, uint16_t j, sp_fixed x, sp_fixed y,
                                     const sp_enemy_sweep *sweep, sp_enemy_blocker *b)
{
    int64_t dx, dy, d2;
    /* 网格成员必然存活且未待销毁（sp_mark_destroy 先移出网格），不再读实体槽。 */
#ifdef SP_GRID_POSITION_CHECK
    if (!game->entities[j].alive || game->entities[j].pending_destroy ||
        SP_GRID_POS(game)[j][0] != game->entities[j].view.x ||
        SP_GRID_POS(game)[j][1] != game->entities[j].view.y) abort();
#endif
    {
        int32_t dx32 = x - SP_GRID_POS(game)[j][0], dy32 = y - SP_GRID_POS(game)[j][1];
        if (dx32 >= sweep->x_hi32 || dx32 <= sweep->x_lo32 ||
            dy32 >= sweep->y_hi32 || dy32 <= sweep->y_lo32) return;
        dx = dx32; dy = dy32;
    }
    if (!sp_enemy_segment_blocked(dx, dy, sweep)) return;
    d2 = dx * dx + dy * dy;
    if (d2 < b->best_distance || (d2 == b->best_distance &&
        (dx < b->best_dx || (dx == b->best_dx && dy < b->best_dy)))) {
        b->best = j; b->best_distance = d2; b->best_dx = dx; b->best_dy = dy;
    }
}

static SP_HOT_MOVE uint16_t sp_enemy_path_blocker(const sp_game *game, uint16_t self,
                                      sp_fixed x, sp_fixed y, sp_fixed mx, sp_fixed my)
{
    sp_fixed x1 = x + mx, y1 = y + my;
    uint32_t lo = sp_grid_cell_for_position(game,
        (x < x1 ? x : x1) - SP_ENEMY_DIAMETER,
        (y < y1 ? y : y1) - SP_ENEMY_DIAMETER);
    uint32_t hi = sp_grid_cell_for_position(game,
        (x > x1 ? x : x1) + SP_ENEMY_DIAMETER,
        (y > y1 ? y : y1) + SP_ENEMY_DIAMETER);
    uint32_t row, col;
    const sp_enemy_sweep sweep = sp_enemy_prepare_sweep(mx, my);
    sp_enemy_blocker b = {SP_INVALID_SLOT, INT64_MAX, 0, 0};
    for (row = (lo >> game->grid_column_shift); row <= (hi >> game->grid_column_shift); ++row) {
        for (col = (lo & (game->grid_columns - 1u)); col <= (hi & (game->grid_columns - 1u)); ++col) {
            uint16_t j = SP_GRID_HEADS(game)[(row << game->grid_column_shift) + col];
            for (; j != SP_INVALID_SLOT; j = SP_GRID_NEXT(game)[j])
                if (j != self) sp_enemy_consider(game, j, x, y, &sweep, &b);
        }
    }
    return b.best;
}

/* 一次移动里直行与两次绕行查询共用的邻居名单：收集 (x,y) 周围 reach 内各格的成员。
 * 名单格覆盖某次查询的全部格时，名单上多出的敌人在该查询的轴向排除里必然落选
 * （格映射逐轴单调），最近者又只按坐标决胜，结果与逐格扫描相同；不覆盖则退回原查询。 */
#define SP_ENEMY_NEAR_MAX 48u
typedef struct {
    uint32_t row_lo, row_hi, col_lo, col_hi;
    uint16_t count;
    uint16_t index[SP_ENEMY_NEAR_MAX];
} sp_enemy_near;

static SP_HOT_MOVE bool sp_enemy_gather_near(const sp_game *game, uint16_t self, sp_fixed x, sp_fixed y,
                                 sp_fixed reach, sp_enemy_near *near)
{
    uint32_t lo = sp_grid_cell_for_position(game, x - reach, y - reach);
    uint32_t hi = sp_grid_cell_for_position(game, x + reach, y + reach);
    uint32_t row, col;
    near->row_lo = lo >> game->grid_column_shift; near->row_hi = hi >> game->grid_column_shift;
    near->col_lo = lo & (game->grid_columns - 1u); near->col_hi = hi & (game->grid_columns - 1u);
    near->count = 0;
    for (row = near->row_lo; row <= near->row_hi; ++row) {
        for (col = near->col_lo; col <= near->col_hi; ++col) {
            uint16_t j = SP_GRID_HEADS(game)[(row << game->grid_column_shift) + col];
            for (; j != SP_INVALID_SLOT; j = SP_GRID_NEXT(game)[j]) {
                if (j == self) continue;
                if (near->count >= SP_ENEMY_NEAR_MAX) return false;
                near->index[near->count++] = j;
            }
        }
    }
    return true;
}

static SP_HOT_MOVE uint16_t sp_enemy_path_blocker_near(const sp_game *game, const sp_enemy_near *near,
                                           uint16_t self, sp_fixed x, sp_fixed y,
                                           sp_fixed mx, sp_fixed my)
{
    sp_fixed x1 = x + mx, y1 = y + my;
    uint32_t lo, hi, i;
    sp_enemy_sweep sweep;
    sp_enemy_blocker b = {SP_INVALID_SLOT, INT64_MAX, 0, 0};
    if (near == NULL) return sp_enemy_path_blocker(game, self, x, y, mx, my);
    lo = sp_grid_cell_for_position(game, (x < x1 ? x : x1) - SP_ENEMY_DIAMETER,
                                   (y < y1 ? y : y1) - SP_ENEMY_DIAMETER);
    hi = sp_grid_cell_for_position(game, (x > x1 ? x : x1) + SP_ENEMY_DIAMETER,
                                   (y > y1 ? y : y1) + SP_ENEMY_DIAMETER);
    if ((lo >> game->grid_column_shift) < near->row_lo || (hi >> game->grid_column_shift) > near->row_hi ||
        (lo & (game->grid_columns - 1u)) < near->col_lo || (hi & (game->grid_columns - 1u)) > near->col_hi)
        return sp_enemy_path_blocker(game, self, x, y, mx, my);
    sweep = sp_enemy_prepare_sweep(mx, my);
    for (i = 0; i < near->count; ++i) sp_enemy_consider(game, near->index[i], x, y, &sweep, &b);
    return b.best;
}

static SP_HOT_MOVE void sp_enemy_clamp_position(const sp_game *game, sp_fixed *x, sp_fixed *y)
{
    sp_fixed min_x = sp_fixed_from_int(sp_world_min_x(game));
    sp_fixed min_y = sp_fixed_from_int(sp_world_min_y(game));
    sp_fixed max_x = sp_fixed_from_int(sp_world_max_x(game));
    sp_fixed max_y = sp_fixed_from_int(sp_world_max_y(game));
    if (*x < min_x) *x = min_x;
    if (*y < min_y) *y = min_y;
    if (*x > max_x) *x = max_x;
    if (*y > max_y) *y = max_y;
}

static SP_HOT_MOVE void sp_enemy_commit_position(sp_game *game, sp_entity_slot *enemy,
                                      sp_fixed x, sp_fixed y)
{
    enemy->view.x = x; enemy->view.y = y;
    sp_grid_insert(game, enemy);
}

static bool sp_enemy_blink(sp_game *game, sp_entity_slot *enemy, sp_fixed x, sp_fixed y)
{
    sp_enemy_clamp_position(game, &x, &y);
    if (sp_enemy_path_blocker(game, enemy->view.handle.index, x, y, 0, 0) != SP_INVALID_SLOT)
        return false;
    sp_enemy_commit_position(game, enemy, x, y);
    return true;
}

/* 向零取整的 n/d，与 C 的 64 位除法结果相同。|n| < 2^40、0 < d < 2^24 时按 8 位一段做
 * 长除法，只用三次 32 位硬件除法；RV32 的 __divdi3 每次约 500 周期。其余情形退回原除法。 */
static SP_HOT_MOVE int64_t sp_div_small(int64_t n, int64_t d)
{
    uint64_t m = n < 0 ? (uint64_t)0 - (uint64_t)n : (uint64_t)n;
    if (d > 0 && d < (INT64_C(1) << 24) && m < (UINT64_C(1) << 40)) {
        uint32_t divisor = (uint32_t)d, top = (uint32_t)(m >> 16);
        uint32_t q1 = top / divisor, r = top - q1 * divisor, t, q2, q3;
        t = (r << 8) | (uint32_t)((m >> 8) & 0xffu); q2 = t / divisor; r = t - q2 * divisor;
        t = (r << 8) | (uint32_t)(m & 0xffu); q3 = t / divisor;
        m = ((uint64_t)q1 << 16) | ((uint64_t)q2 << 8) | q3;
        return n < 0 ? -(int64_t)m : (int64_t)m;
    }
    return n / d;
}

static SP_HOT_MOVE SP_NOINLINE void sp_enemy_move(sp_game *game, sp_entity_slot *enemy, bool allow_turn)
{
    sp_fixed x = enemy->view.x, y = enemy->view.y;
    sp_fixed vx = enemy->view.vx, vy = enemy->view.vy, u = x + vx, v = y + vy;
    sp_fixed speed_x = vx < 0 ? -vx : vx, speed_y = vy < 0 ? -vy : vy;
    sp_fixed speed = speed_x > speed_y ? speed_x : speed_y;
    uint16_t self = enemy->view.handle.index, blocker;
    int preference = enemy->steering_side ? enemy->steering_side : (self & 1u ? -1 : 1);
    int best_side = preference, side;
    int64_t best_progress = INT64_MIN;
    sp_fixed best_x = x, best_y = y;
    int64_t dx, dy, ax, ay, norm, tx, ty, gx, gy;
    sp_enemy_near near_storage;
    const sp_enemy_near *near;
    if (!speed) return;
    sp_enemy_clamp_position(game, &u, &v);
    /* 直行与绕行位移各轴都不超过 speed+1（见下方切向取整），名单覆盖再留 1px 余量；
     * 夹到世界边界等超出名单的情形由 sp_enemy_path_blocker_near 退回逐格查询。 */
    near = sp_enemy_gather_near(game, self, x, y, speed + 2 * SP_GAME_FIXED_ONE + SP_ENEMY_DIAMETER,
                                &near_storage) ? &near_storage : NULL;
    blocker = sp_enemy_path_blocker_near(game, near, self, x, y, u - x, v - y);
    if (blocker == SP_INVALID_SLOT) {
        sp_enemy_commit_position(game, enemy, u, v);
        return;
    }
    if (!allow_turn) return; /* dash keeps its stored direction and timer */
    /* 阻挡者必是网格成员，片上网格坐标与其实体坐标一致（SP_GRID_POSITION_CHECK 校验），
     * 不再去 DDR 读阻挡者的实体槽。 */
    dx = (int64_t)x - SP_GRID_POS(game)[blocker][0];
    dy = (int64_t)y - SP_GRID_POS(game)[blocker][1];
    ax = dx < 0 ? -dx : dx; ay = dy < 0 ? -dy : dy;
    norm = ax > ay ? ax : ay;
    if (!norm) return;
    /* Match Starport's max-axis speed normalization, not survivor's Q8
     * octagonal metric. Round tangent components away from the obstacle:
     * truncation then cannot point into it or exceed the max-axis speed. */
    tx = sp_div_small(-dy * speed, norm); ty = sp_div_small(dx * speed, norm);
    gx = (int64_t)game->entities[SP_PLAYER_SLOT].view.x - x;
    gy = (int64_t)game->entities[SP_PLAYER_SLOT].view.y - y;
    for (side = -1; side <= 1; side += 2) {
        int64_t sx = side * tx, sy = side * ty, mx, my, progress, dot;
        int direction;
        if (dx * sx + dy * sy < 0) {
            /* The component on the larger normal axis is unsaturated. */
            if (ax >= ay) sx += dx < 0 ? -1 : 1;
            else sy += dy < 0 ? -1 : 1;
        }
        u = x + (sp_fixed)sx; v = y + (sp_fixed)sy;
        sp_enemy_clamp_position(game, &u, &v);
        mx = (int64_t)u - x; my = (int64_t)v - y;
        dot = gx * mx + gy * my;
        progress = 2 * dot - mx * mx - my * my;
        direction = (int64_t)vx * my - (int64_t)vy * mx >= 0 ? 1 : -1;
        if ((!mx && !my) || dot < 0 || progress < best_progress ||
            (progress == best_progress && direction != preference)) continue;
        if (sp_enemy_path_blocker_near(game, near, self, x, y, (sp_fixed)mx, (sp_fixed)my) != SP_INVALID_SLOT)
            continue;
        best_progress = progress; best_x = u; best_y = v; best_side = direction;
    }
    if (best_progress != INT64_MIN) {
        enemy->steering_side = (int8_t)best_side;
        sp_enemy_commit_position(game, enemy, best_x, best_y);
    }
}

static uint32_t sp_rng_next(uint32_t *state)
{
    uint32_t x = *state;
    if (x == 0) {
        x = UINT32_C(0x6d2b79f5);
    }
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    *state = x;
    return x;
}

static uint32_t sp_hash_u32(uint32_t hash, uint32_t value)
{
    unsigned byte_index;
    for (byte_index = 0; byte_index < 4; ++byte_index) {
        hash ^= (value >> (byte_index * 8u)) & UINT32_C(0xff);
        hash *= UINT32_C(16777619);
    }
    return hash;
}

static void sp_refresh_hash(sp_game *game)
{
    uint32_t hash = UINT32_C(2166136261);
#ifdef SP_STATE_HASH_DISABLED
    /* 板端不读状态哈希；每步遍历全部实体重算约占 CPU 8%，正式固件关闭（恒为 0）。 */
    (void)hash;
    game->state_hash = 0;
    return;
#endif
    uint32_t index;
    hash = sp_hash_u32(hash, (uint32_t)game->phase);
    hash = sp_hash_u32(hash, (uint32_t)game->tick);
    hash = sp_hash_u32(hash, (uint32_t)(game->tick >> 32));
    hash = sp_hash_u32(hash, game->remaining_ticks);
    hash = sp_hash_u32(hash, game->gameplay_rng);
    hash = sp_hash_u32(hash, game->score);
    hash = sp_hash_u32(hash, game->experience);
    if (game->graze_count != 0u) hash = sp_hash_u32(hash, game->graze_count);
    hash = sp_hash_u32(hash, game->player_hp);
    hash = sp_hash_u32(hash, (uint32_t)game->player_last_hurt_tick);
    hash = sp_hash_u32(hash, (uint32_t)(game->player_last_hurt_tick >> 32));
    hash = sp_hash_u32(hash, game->player_regen_fraction);
    hash = sp_hash_u32(hash, game->player_hurt_flash);
    hash = sp_hash_u32(hash, game->player_dash_cooldown);
    if (game->player_blood_ticks != 0)
        hash = sp_hash_u32(hash, game->player_blood_ticks);
    /* Keep existing non-demo replay/hash results unchanged. */
    if (game->demo_ghost_mode != 0)
        hash = sp_hash_u32(hash, UINT32_C(0x67686f73));
    if (game->demo_active) {
        hash = sp_hash_u32(hash, UINT32_C(0x64656d6f));
        hash = sp_hash_u32(hash, game->demo_target);
    }
    /* Preserve all prior V2 replay hashes in the default weapon modes. */
    if (game->bolt_mode != SP_BOLT_NORMAL ||
        game->drone_mode != SP_DRONE_ORBIT || game->weapon_boost) {
        hash = sp_hash_u32(hash, UINT32_C(0x77336d64));
        hash = sp_hash_u32(hash, game->bolt_mode);
        hash = sp_hash_u32(hash, game->drone_mode);
        hash = sp_hash_u32(hash, game->weapon_boost);
    }
    if (game->boss_mode || game->boss_victory) {
        hash = sp_hash_u32(hash, UINT32_C(0x424f5353));
        hash = sp_hash_u32(hash, game->boss_mode);
        hash = sp_hash_u32(hash, game->boss_victory);
        hash = sp_hash_u32(hash, game->laser_graze_cooldown);
        hash = sp_hash_u32(hash, (uint32_t)game->boss_arena_x);
        hash = sp_hash_u32(hash, (uint32_t)game->boss_arena_y);
        hash = sp_hash_u32(hash, game->boss_stage | (uint32_t)game->boss_script_index << 8 |
                                 (uint32_t)game->boss_attack << 16 |
                                 (uint32_t)game->boss_rotation_done << 24);
        hash = sp_hash_u32(hash, game->boss_attack_tick | (uint32_t)game->boss_transition << 16);
        hash = sp_hash_u32(hash, game->boss_death_ticks | (uint32_t)game->boss_overload_ticks << 16);
        hash = sp_hash_u32(hash, game->boss_armor_q8 | (uint32_t)game->boss_shielded << 16 |
                                 (uint32_t)game->boss_laser_mode << 20 |
                                 (uint32_t)game->boss_laser_state << 24);
        hash = sp_hash_u32(hash, (uint16_t)game->boss_laser_dx[0] |
                                 (uint32_t)(uint16_t)game->boss_laser_dx[1] << 16);
        hash = sp_hash_u32(hash, game->boss_stage_ticks);
    }
    hash = sp_hash_u32(hash, game->player_level);
    hash = sp_hash_u32(hash, game->fire_cooldown);
    hash = sp_hash_u32(hash, game->fire_interval);
    hash = sp_hash_u32(hash, game->bolt_damage);
    hash = sp_hash_u32(hash, game->projectile_count);
    hash = sp_hash_u32(hash, game->player_speed);
    hash = sp_hash_u32(hash, game->pickup_radius);
    hash = sp_hash_u32(hash, game->drone_damage);
    hash = sp_hash_u32(hash, game->drone_radius);
    hash = sp_hash_u32(hash, game->shockwave_damage);
    hash = sp_hash_u32(hash, game->shockwave_radius);
    hash = sp_hash_u32(hash, game->shockwave_cooldown);
    hash = sp_hash_u32(hash, game->shockwave_interval);
    if (game->evolution_stage || game->volley_number) {
        hash = sp_hash_u32(hash, game->evolution_stage);
        hash = sp_hash_u32(hash, game->evolution_branch);
        hash = sp_hash_u32(hash, game->volley_number);
        hash = sp_hash_u32(hash, game->last_nova_tick);
    }
    hash = sp_hash_u32(hash, game->selected_upgrade);
    hash = sp_hash_u32(hash, game->upgrade_count);
    for (index = 0; index < SP_GAME_MAX_UPGRADES; ++index) {
        hash = sp_hash_u32(hash, game->upgrade_levels[index]);
    }
    for (index = 0; index < game->entity_limit; ++index) {
        const sp_entity_slot *slot = &game->entities[index];
        if (slot->alive != 0) {
            hash = sp_hash_u32(hash, index);
            hash = sp_hash_u32(hash, slot->generation);
            hash = sp_hash_u32(hash, (uint32_t)slot->view.kind);
            hash = sp_hash_u32(hash, slot->view.flags);
            hash = sp_hash_u32(hash, (uint32_t)slot->view.x);
            hash = sp_hash_u32(hash, (uint32_t)slot->view.y);
            hash = sp_hash_u32(hash, (uint32_t)slot->view.vx);
            hash = sp_hash_u32(hash, (uint32_t)slot->view.vy);
            hash = sp_hash_u32(hash, slot->view.hp);
            hash = sp_hash_u32(hash, slot->view.max_hp);
            if (slot->view.kind == SP_ENTITY_STEALTH) hash = sp_hash_u32(hash, slot->view.sprite_id);
            hash = sp_hash_u32(hash, slot->view.animation_frame);
            hash = sp_hash_u32(hash, slot->view.alpha);
            hash = sp_hash_u32(hash, slot->damage);
            hash = sp_hash_u32(hash, slot->cooldown);
            hash = sp_hash_u32(hash, slot->behavior_timer);
            hash = sp_hash_u32(hash, slot->hit_flash);
            hash = sp_hash_u32(hash, slot->behavior_state);
            if (sp_is_enemy_kind(slot->view.kind))
                hash = sp_hash_u32(hash, (uint32_t)(int32_t)slot->steering_side);
            hash = sp_hash_u32(hash, slot->lifetime);
            if (slot->view.kind == SP_ENTITY_BOSS) {
                hash = sp_hash_u32(hash, slot->boss_entry_ticks);
                hash = sp_hash_u32(hash, slot->boss_turn_ticks);
                hash = sp_hash_u32(hash, slot->boss_turn_from_rear);
                hash = sp_hash_u32(hash, slot->bolt_mode);
            }
            if (slot->view.kind == SP_ENTITY_BOSS_BULLET && slot->bullet.motion != 0u) {
                hash = sp_hash_u32(hash, slot->bullet.angle | (uint32_t)slot->bullet.speed << 16);
                hash = sp_hash_u32(hash, (uint16_t)slot->bullet.turn |
                                         (uint32_t)(uint16_t)slot->bullet.accel << 16);
                hash = sp_hash_u32(hash, slot->bullet.hold | (uint32_t)slot->bullet.turn_ticks << 16);
                hash = sp_hash_u32(hash, slot->bullet.motion);
            }
            if (slot->view.kind == SP_ENTITY_BOLT && slot->bolt_mode != SP_BOLT_NORMAL) {
                uint32_t hit;
                hash = sp_hash_u32(hash, slot->bolt_mode);
                hash = sp_hash_u32(hash, slot->piercing_hit_count);
                if (slot->piercing_capacity || slot->evolution_branch) {
                    hash = sp_hash_u32(hash, slot->piercing_capacity);
                    hash = sp_hash_u32(hash, slot->evolution_branch);
                }
                for (hit = 0; hit < slot->piercing_hit_count; ++hit) {
                    hash = sp_hash_u32(hash, slot->piercing_indices[hit]);
                    hash = sp_hash_u32(hash, slot->piercing_generations[hit]);
                }
            }
        }
    }
    /* 只在无限地图中计入原点，固定地图的历史哈希保持不变。 */
    if (game->config.infinite_map) {
        hash = sp_hash_u32(hash, (uint32_t)game->map_origin_x);
        hash = sp_hash_u32(hash, (uint32_t)((uint64_t)game->map_origin_x >> 32));
        hash = sp_hash_u32(hash, (uint32_t)game->map_origin_y);
        hash = sp_hash_u32(hash, (uint32_t)((uint64_t)game->map_origin_y >> 32));
    }
    game->state_hash = hash;
}

static uint16_t sp_kind_limit(const sp_game *game, sp_entity_kind kind)
{
    switch (kind) {
    case SP_ENTITY_CHASER:
    case SP_ENTITY_SPRINTER:
    case SP_ENTITY_ARMORED:
    case SP_ENTITY_STEALTH:
        return game->config.max_enemies;
    case SP_ENTITY_BOLT:
    case SP_ENTITY_DRONE:
    case SP_ENTITY_SHOCKWAVE:
        return game->config.max_projectiles;
    case SP_ENTITY_XP_ORB:
    case SP_ENTITY_HEALTH:
        return game->config.max_pickups;
    case SP_ENTITY_EXPLOSION:
    case SP_ENTITY_SHIELD:
        return game->config.max_effects;
    case SP_ENTITY_BOSS: return 1u;
    case SP_ENTITY_BOSS_BULLET: return SP_BOSS_BULLET_LIMIT;
    default:
        return UINT16_MAX;
    }
}

static int sp_kind_group_matches(sp_entity_kind current, sp_entity_kind requested)
{
    if (sp_is_enemy_kind(requested)) {
        return sp_is_enemy_kind(current);
    }
    if (requested >= SP_ENTITY_BOLT && requested <= SP_ENTITY_SHOCKWAVE) {
        return current >= SP_ENTITY_BOLT && current <= SP_ENTITY_SHOCKWAVE;
    }
    if (requested == SP_ENTITY_XP_ORB || requested == SP_ENTITY_HEALTH) {
        return current == SP_ENTITY_XP_ORB || current == SP_ENTITY_HEALTH;
    }
    if (requested == SP_ENTITY_BOSS || requested == SP_ENTITY_BOSS_BULLET)
        return current == requested;
    if (requested == SP_ENTITY_EXPLOSION || requested == SP_ENTITY_SHIELD) {
        return current == SP_ENTITY_EXPLOSION || current == SP_ENTITY_SHIELD;
    }
    return current == requested;
}

static uint16_t sp_count_group(const sp_game *game, sp_entity_kind kind)
{
    uint32_t index;
    uint16_t count = 0;
    /* 每次生成子弹/特效都要计数一次；slot_state 与槽的 alive、pending、kind
     * 同步维护（见 sp_check_slot_state），只读这个字节数组，不逐槽读 DDR。 */
    for (index = 0; index < game->entity_limit; ++index) {
        sp_entity_kind current = sp_slot_kind(game, index);
        if (current != SP_ENTITY_NONE && sp_kind_group_matches(current, kind)) ++count;
    }
    return count;
}

/* 从 start 起找第一个空槽。槽只在 sp_flush_destroyed 中置空，所以同一步内
 * start 之前的槽不会重新变空，连续分配可以从上次找到的位置继续。 */
static sp_entity_slot *sp_claim_slot(sp_game *game, sp_entity_kind kind, uint32_t start)
{
    uint32_t index;
    for (index = start; index < SP_GAME_MAX_ENTITIES; ++index) {
        sp_entity_slot *slot = &game->entities[index];
        if (game->slot_state[index] == 0) {
            uint16_t generation = slot->generation;
            memset(slot, 0, sizeof(*slot));
            slot->generation = generation == 0 ? UINT16_C(1) : generation;
            slot->alive = 1;
            slot->view.handle.index = (uint16_t)index;
            slot->view.handle.generation = slot->generation;
            slot->view.kind = kind;
            game->slot_state[index] = (uint8_t)kind;
            game->slot_layer[index] = 0;
            slot->view.flags = SP_ENTITY_ALIVE;
            slot->view.alpha = UINT8_MAX;
            slot->spawn_tick = (uint32_t)game->tick;
            if (game->entity_limit<=index) game->entity_limit=index+1u;
            return slot;
        }
    }
    return NULL;
}

static sp_entity_slot *sp_allocate_entity(sp_game *game, sp_entity_kind kind)
{
    if (sp_count_group(game, kind) >= sp_kind_limit(game, kind)) {
        return NULL;
    }
    return sp_claim_slot(game, kind, 1u);
}

static void sp_mark_destroy(sp_game *game, sp_entity_slot *slot)
{
    sp_grid_remove(game, slot->view.handle.index);
    slot->pending_destroy = 1;
    game->slot_state[slot->view.handle.index] |= SP_SLOT_PENDING;
    slot->view.flags |= SP_ENTITY_DYING;
}

static void sp_flush_destroyed(sp_game *game)
{
    uint32_t index;
    for (index = 1; index < game->entity_limit; ++index) {
        sp_entity_slot *slot = &game->entities[index];
        if ((game->slot_state[index] & SP_SLOT_PENDING) == 0) continue;
        if (slot->alive != 0 && slot->pending_destroy != 0) {
            uint16_t next_generation = (uint16_t)(slot->generation + 1u);
            if (next_generation == 0) {
                next_generation = 1;
            }
            memset(slot, 0, sizeof(*slot));
            slot->generation = next_generation;
            game->slot_state[index] = 0;
        }
    }
    while (game->entity_limit>1u && !game->slot_state[game->entity_limit-1u])
        --game->entity_limit;

}

static void sp_set_entity_shape(sp_game *game, sp_entity_slot *slot, uint16_t width,
                                uint16_t height, uint8_t layer,
                                uint16_t sprite_id)
{
    slot->view.width = width;
    slot->view.height = height;
    slot->view.layer = layer;
    game->slot_layer[slot->view.handle.index] = layer; /* 图层只在这里设置，紧凑副本同步 */
    slot->view.sprite_id = sprite_id;
}

static void sp_spawn_player(sp_game *game)
{
    sp_entity_slot *slot = &game->entities[SP_PLAYER_SLOT];
    uint16_t generation = slot->generation;
    memset(slot, 0, sizeof(*slot));
    slot->generation = generation == 0 ? UINT16_C(1) : generation;
    slot->alive = 1;
    slot->view.handle.index = SP_PLAYER_SLOT;
    slot->view.handle.generation = slot->generation;
    slot->view.kind = SP_ENTITY_PLAYER;
    game->slot_state[SP_PLAYER_SLOT] = (uint8_t)SP_ENTITY_PLAYER;
    if (!game->entity_limit) game->entity_limit=1;
    slot->view.flags = SP_ENTITY_ALIVE;
    slot->view.x = sp_fixed_from_int((int32_t)game->config.world_width / 2);
    slot->view.y = sp_fixed_from_int((int32_t)game->config.world_height / 2);
    slot->view.hp = game->player_hp;
    slot->view.max_hp = game->player_max_hp;
    slot->view.alpha = UINT8_MAX;
    sp_set_entity_shape(game, slot, 18, 18, 5, 0);
}

static void sp_spawn_drone(sp_game *game)
{
    sp_entity_slot *drone = sp_allocate_entity(game, SP_ENTITY_DRONE);
    const sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    if (drone == NULL) return;
    drone->view.x = player->view.x + sp_fixed_from_int((int32_t)game->drone_radius);
    drone->view.y = player->view.y;
    drone->damage = game->drone_damage;
    sp_set_entity_shape(game, drone, 10, 10, 4, 6);
}

static void sp_begin_run(sp_game *game)
{
    uint32_t gameplay_seed = game->config.gameplay_seed;
    uint32_t visual_seed = game->config.visual_seed;
    sp_game_config config = game->config;
    uint32_t index;
    uint16_t generation_epoch = (uint16_t)(game->generation_epoch + 1u);
    if (generation_epoch == 0) generation_epoch = 1;
    memset(game, 0, sizeof(*game));
    game->config = config;
    sp_grid_clear(game);
    game->phase = SP_GAME_PHASE_RUNNING;
    game->paused_from = SP_GAME_PHASE_RUNNING;
    game->remaining_ticks = config.run_ticks;
    game->gameplay_rng = gameplay_seed;
    game->visual_rng = visual_seed;
    game->player_level = 1;
    game->player_hp = 100;
    game->player_max_hp = 100;
    game->experience_to_next = 4;
    game->fire_interval = 36;
    game->bolt_damage = 3;
    game->projectile_count = 1;
    game->player_speed = 2;
    game->pickup_radius = 96;
    game->drone_damage = 1;
    game->drone_radius = 42;
    game->shockwave_damage = 4;
    game->shockwave_radius = SP_BURST_RADIUS;
    game->shockwave_interval = SP_BURST_COOLDOWN_TICKS;
    game->shockwave_cooldown = 0; /* Start ready: escape is player-controlled. */
    game->upgrade_levels[SP_UPGRADE_DRONE - 1] = 1;
    game->upgrade_levels[SP_UPGRADE_SHOCKWAVE - 1] = 1;
    game->generation_epoch = generation_epoch;
    for (index = 0; index < SP_GAME_MAX_ENTITIES; ++index) {
        game->entities[index].generation = generation_epoch;
    }
    sp_spawn_player(game);
    sp_spawn_drone(game);
    sp_refresh_hash(game);
}

static uint32_t sp_spawn_interval(const sp_game *game)
{
    uint32_t elapsed = game->config.run_ticks - game->remaining_ticks;
    /* 每秒 3.3 / 5 / 7.5 / 12 只（原为 2 / 3 / 5 / 7.5 只）。 */
    if (elapsed > UINT32_C(4) * UINT32_C(60) * SP_GAME_TICK_HZ) {
        return 5;
    }
    if (elapsed > UINT32_C(150) * SP_GAME_TICK_HZ) {
        return 8;
    }
    if (elapsed > UINT32_C(60) * SP_GAME_TICK_HZ) {
        return 12;
    }
    return 18;
}

/* Shared enemy initialization ensures developer spawns have precisely the
 * same HP/damage/collision shapes and animations as natural spawns. */
static bool sp_spawn_enemy_at(sp_game *game, sp_entity_kind kind,
                              uint32_t random, int32_t x, int32_t y)
{
    sp_entity_slot *slot;
    if (x < sp_world_min_x(game)) x = sp_world_min_x(game);
    if (y < sp_world_min_y(game)) y = sp_world_min_y(game);
    if (x > sp_world_max_x(game)) x = sp_world_max_x(game);
    if (y > sp_world_max_y(game)) y = sp_world_max_y(game);
    if (sp_enemy_path_blocker(game, SP_INVALID_SLOT, sp_fixed_from_int(x),
                              sp_fixed_from_int(y), 0, 0) != SP_INVALID_SLOT) return false;
    slot = sp_allocate_entity(game, kind);
    if (slot == NULL) return false;
    slot->view.x = sp_fixed_from_int(x);
    slot->view.y = sp_fixed_from_int(y);
    if (kind == SP_ENTITY_STEALTH) {
        slot->view.hp = slot->view.max_hp = 16;
        slot->damage = 10;
        sp_set_entity_shape(game, slot, 24, 24, 4, 6);
        slot->view.sprite_id = 0;
        slot->behavior_timer = SP_STEALTH_VISIBLE_TICKS;
    } else if (kind == SP_ENTITY_SPRINTER) {
        slot->view.hp = slot->view.max_hp = 4;
        slot->damage = 8;
        slot->behavior_timer = (uint16_t)(60u + (random % 61u));
        sp_set_entity_shape(game, slot, 12, 12, 3, 3);
    } else if (kind == SP_ENTITY_ARMORED) {
        slot->view.hp = slot->view.max_hp = 18;
        slot->damage = 15;
        sp_set_entity_shape(game, slot, 24, 24, 3, 4);
        slot->view.sprite_id = 4;
        slot->view.animation_frame = 0;
        slot->behavior_state = SP_ARMORED_STATE_MOVE;
        slot->cooldown = 45;
    } else {
        slot->view.hp = slot->view.max_hp = 8;
        slot->damage = 10;
        sp_set_entity_shape(game, slot, 16, 16, 3, 2);
    }
    sp_grid_insert(game, slot);
    return true;
}

static void sp_spawn_enemy(sp_game *game)
{
    uint32_t random = sp_rng_next(&game->gameplay_rng);
    uint32_t elapsed = game->config.run_ticks - game->remaining_ticks;
    sp_entity_kind kind = SP_ENTITY_CHASER;
    uint32_t edge;
    int32_t x, y;
    if (elapsed >= UINT32_C(30) * SP_GAME_TICK_HZ) {
        uint32_t stealth_mod = elapsed >= UINT32_C(210) * SP_GAME_TICK_HZ ? 4u :
                               elapsed >= UINT32_C(120) * SP_GAME_TICK_HZ ? 7u : 14u;
        if ((random % stealth_mod) == 0u) kind = SP_ENTITY_STEALTH;
    }
    if (kind != SP_ENTITY_STEALTH &&
        elapsed >= UINT32_C(150) * SP_GAME_TICK_HZ && (random % 4u) == 0u) {
        kind = SP_ENTITY_ARMORED;
    } else if (kind == SP_ENTITY_CHASER &&
               elapsed >= UINT32_C(60) * SP_GAME_TICK_HZ && (random % 3u) == 0u) {
        kind = SP_ENTITY_SPRINTER;
    }
    edge = (random >> 8) & 3u;
    x = (int32_t)((random >> 10) % game->config.world_width);
    y = (int32_t)((random >> 10) % game->config.world_height);
    if (edge == 0) y = 0;
    if (edge == 1) x = (int32_t)game->config.world_width - 1;
    if (edge == 2) y = (int32_t)game->config.world_height - 1;
    if (edge == 3) x = 0;
    if (game->config.world_width > SP_GAME_LEGACY_WORLD_WIDTH ||
        game->config.world_height > SP_GAME_LEGACY_WORLD_HEIGHT || game->config.infinite_map) {
        const sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
        int32_t px = sp_fixed_to_int(player->view.x);
        int32_t py = sp_fixed_to_int(player->view.y);
        int32_t half_w = 352; /* half of the 640px view plus 32px */
        int32_t half_h = 256; /* half of the 448px view plus 32px */
        if (game->config.infinite_map) {
            /* 无限地图按 960x476 宽屏视野在屏幕外一圈生成，不会凭空出现在画面内。 */
            half_w = 512;
            half_h = 270;
        }
        if (edge == 0 || edge == 2) {
            x = px + (int32_t)((random >> 11) % (uint32_t)(2 * half_w + 1)) - half_w;
            y = py + (edge == 0 ? -half_h : half_h);
        } else {
            x = px + (edge == 3 ? -half_w : half_w);
            y = py + (int32_t)((random >> 11) % (uint32_t)(2 * half_h + 1)) - half_h;
        }
        if (!game->config.infinite_map) {
            if (x < 0) x = 0;
            if (y < 0) y = 0;
            if (x >= game->config.world_width) x = (int32_t)game->config.world_width - 1;
            if (y >= game->config.world_height) y = (int32_t)game->config.world_height - 1;
        }
    }
    /* 先消耗随机数再判断上限，达到上限时随机序列照常推进。 */
    if (sp_count_group(game, SP_ENTITY_CHASER) < SP_GAME_NATURAL_MAX_ENEMIES)
        (void)sp_spawn_enemy_at(game, kind, random, x, y);
}

static sp_game_status sp_debug_spawn_enemies(sp_game *game, sp_entity_kind kind,
                                             uint16_t count, uint16_t *out_spawned)
{
    uint16_t added = 0;
    uint16_t n;
    if (out_spawned != NULL) *out_spawned = 0;
    if (game == NULL || out_spawned == NULL || count == 0 ||
        count > SP_GAME_MAX_ENEMIES ||
        (kind != SP_ENTITY_CHASER && kind != SP_ENTITY_SPRINTER &&
         kind != SP_ENTITY_ARMORED && kind != SP_ENTITY_STEALTH)) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    for (n = 0; n < count; ++n) {
        uint32_t random = sp_rng_next(&game->gameplay_rng);
        int32_t x = (int32_t)((random >> 5) % game->config.world_width);
        int32_t y = (int32_t)((sp_rng_next(&game->gameplay_rng) >> 5) %
                              game->config.world_height);
        int32_t px = sp_fixed_to_int(game->entities[SP_PLAYER_SLOT].view.x);
        int32_t py = sp_fixed_to_int(game->entities[SP_PLAYER_SLOT].view.y);
        int32_t dx, dy;
        if (game->config.world_width > SP_GAME_LEGACY_WORLD_WIDTH ||
            game->config.world_height > SP_GAME_LEGACY_WORLD_HEIGHT || game->config.infinite_map) {
            /* In a scrolling world the console populates the visible combat
             * neighborhood instead of hiding most demo enemies far away. */
            /* 演示目标超过 256 时铺满整个 960x476 战斗视野，否则玩家周围放不下这么多。
             * 256 及以下沿用原来的范围，旧演示与测试不变。 */
            bool wide = game->demo_active && game->demo_target > 256u;
            x = px + (int32_t)((random >> 5) % (wide ? 921u : 601u)) - (wide ? 460 : 300);
            y = py + (int32_t)((sp_rng_next(&game->gameplay_rng) >> 5) % (wide ? 441u : 381u)) - (wide ? 220 : 190);
            if (!game->config.infinite_map) {
                if (x < 0) x = 0;
                if (y < 0) y = 0;
                if (x >= game->config.world_width) x = (int32_t)game->config.world_width - 1;
                if (y >= game->config.world_height) y = (int32_t)game->config.world_height - 1;
            }
        }
        dx = x - px;
        dy = y - py;
        /* Avoid placing new monsters directly on the player. */
        if (dx > -64 && dx < 64 && dy > -64 && dy < 64) {
            if (game->config.world_width > SP_GAME_LEGACY_WORLD_WIDTH ||
                game->config.world_height > SP_GAME_LEGACY_WORLD_HEIGHT || game->config.infinite_map)
                x = px + (x < px ? -100 : 100);
            else
                x = x < px ? 0 : (int32_t)game->config.world_width - 1;
        }
        if (!sp_spawn_enemy_at(game, kind, random, x, y)) continue;
        ++added;
    }
    *out_spawned = added;
    return added == count ? SP_GAME_OK : SP_GAME_CAPACITY;
}

sp_game_status sp_game_debug_spawn_enemies(sp_game *game, sp_entity_kind kind,
                                           uint16_t count, uint16_t *out_spawned)
{
    sp_game_status result=sp_debug_spawn_enemies(game,kind,count,out_spawned);
    if (result==SP_GAME_OK || result==SP_GAME_CAPACITY) sp_refresh_hash(game);
    return result;
}

sp_game_status sp_game_debug_set_ghost(sp_game *game, bool enabled)
{
    sp_entity_slot *player;
    if (game == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    player = &game->entities[SP_PLAYER_SLOT];
    game->demo_ghost_mode = enabled ? 1u : 0u;
    if (enabled) player->view.flags |= SP_ENTITY_INVINCIBLE;
    else if (game->player_invincible == 0)
        player->view.flags &= ~(uint32_t)SP_ENTITY_INVINCIBLE;
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

static void sp_sync_maxed_xp(sp_game *game);

sp_game_status sp_game_debug_demo(sp_game *game, bool enabled)
{
    if (game == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    if (enabled) {
        if (!game->demo_active) game->demo_prior_ghost = game->demo_ghost_mode;
        game->demo_active = 1;
        /* 未指定数量时沿用原来的 256（上限放开前的实际默认值）。 */
        if (game->demo_target == 0) game->demo_target = game->config.max_enemies<256u ? game->config.max_enemies : 256u;
        return sp_game_debug_set_ghost(game, true);
    }
    if (game->demo_active) {
        game->demo_active = 0;
        sp_sync_maxed_xp(game);
        return sp_game_debug_set_ghost(game, game->demo_prior_ghost != 0);
    }
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_demo_target(sp_game *game, uint16_t target)
{
    if (game == NULL || target < 1 || target > SP_GAME_MAX_ENEMIES || target>game->config.max_enemies) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    game->demo_target = target;
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_bolt_mode(sp_game *game, sp_bolt_mode mode)
{
    if (game == NULL || mode < SP_BOLT_NORMAL || mode > SP_BOLT_BLAST)
        return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    game->bolt_mode = (uint8_t)mode;
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_drone_mode(sp_game *game, sp_drone_mode mode)
{
    if (game == NULL || mode < SP_DRONE_ORBIT || mode > SP_DRONE_HUNT)
        return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    game->drone_mode = (uint8_t)mode;
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_weapon_boost(sp_game *game, bool enabled)
{
    if (game == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    game->weapon_boost = enabled ? 1u : 0u;
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

static SP_HOT_THINK int64_t sp_distance_squared_pixels(const sp_entity_slot *a,
                                          const sp_entity_slot *b)
{
    int64_t dx = (int64_t)sp_fixed_to_int(a->view.x) - sp_fixed_to_int(b->view.x);
    int64_t dy = (int64_t)sp_fixed_to_int(a->view.y) - sp_fixed_to_int(b->view.y);
    return dx * dx + dy * dy;
}

static sp_entity_slot *sp_nearest_enemy(sp_game *game, const sp_entity_slot *origin, bool for_bolt)
{
    uint32_t index;
    int64_t best_distance = INT64_MAX;
    sp_entity_slot *best = NULL;
    for (index = 1; index < game->entity_limit; ++index) {
        if (!sp_is_enemy_kind(sp_slot_kind(game, index)) && sp_slot_kind(game, index) != SP_ENTITY_BOSS) continue;
        sp_entity_slot *slot = &game->entities[index];
        if (slot->alive != 0 && slot->pending_destroy == 0 &&
            slot->view.kind >= SP_ENTITY_CHASER &&
            (sp_is_enemy_kind(slot->view.kind) || slot->view.kind == SP_ENTITY_BOSS) &&
            (!for_bolt || sp_bolt_can_target(slot))) {
            int64_t distance = sp_distance_squared_pixels(slot, origin);
            if (distance < best_distance) {
                best_distance = distance;
                best = slot;
            }
        }
    }
    return best;
}

static SP_HOT_THINK void sp_normalized_velocity(const sp_entity_slot *from,
                                   const sp_entity_slot *to, int32_t speed,
                                   sp_fixed *vx, sp_fixed *vy)
{
    int32_t dx = sp_fixed_to_int(to->view.x - from->view.x);
    int32_t dy = sp_fixed_to_int(to->view.y - from->view.y);
    int32_t ax = dx < 0 ? -dx : dx;
    int32_t ay = dy < 0 ? -dy : dy;
    int32_t scale = ax > ay ? ax : ay;
    if (scale == 0) {
        *vx = 0;
        *vy = 0;
        return;
    }
    /* The larger component divides by its own magnitude exactly. Avoid a
     * software 64-bit divide on that axis without changing rounding. */
    sp_fixed full_speed=(sp_fixed)((int64_t)speed * SP_GAME_FIXED_ONE);
    *vx = ax == scale ? (dx < 0 ? -full_speed : full_speed) :
        (sp_fixed)(((int64_t)dx * speed * SP_GAME_FIXED_ONE) / scale);
    *vy = ay == scale ? (dy < 0 ? -full_speed : full_speed) :
        (sp_fixed)(((int64_t)dy * speed * SP_GAME_FIXED_ONE) / scale);
}

static SP_HOT_THINK uint16_t sp_direction8_from_delta(int32_t dx, int32_t dy)
{
    int32_t ax = dx < 0 ? -dx : dx;
    int32_t ay = dy < 0 ? -dy : dy;
    if (ax == 0 && ay == 0) return 4u;
    if (ax * 2 <= ay) return dy < 0 ? 0u : 4u;
    if (ay * 2 <= ax) return dx > 0 ? 2u : 6u;
    if (dx > 0 && dy < 0) return 1u;
    if (dx > 0 && dy > 0) return 3u;
    if (dx < 0 && dy > 0) return 5u;
    return 7u;
}

static bool sp_armored_laser_hits_player(const sp_game *game,
                                         const sp_entity_slot *enemy, const sp_entity_slot *player)
{
    uint16_t direction = (uint16_t)(enemy->view.sprite_id % 8u);
    int32_t ex = sp_fixed_to_int(enemy->view.x);
    int32_t ey = sp_fixed_to_int(enemy->view.y);
    int32_t px = sp_fixed_to_int(player->view.x);
    int32_t py = sp_fixed_to_int(player->view.y);
    int32_t rx = px - ex;
    int32_t ry = py - ey;
    int32_t vx = sp_armored_ray_unit[direction][0];
    int32_t vy = sp_armored_ray_unit[direction][1];
    /* 无限地图没有墙，激光总是满长度。 */
    int32_t range = game->config.infinite_map ? SP_ARMORED_RAY_MAX_LENGTH :
        sp_armored_ray_limit(ex, ey,
        (int32_t)game->config.world_width, (int32_t)game->config.world_height, direction);
    int64_t along_scaled = (int64_t)rx * vx + (int64_t)ry * vy;
    int64_t perp_scaled = (int64_t)rx * vy - (int64_t)ry * vx;
    int32_t along = (int32_t)(along_scaled / 1024);
    int32_t perp = (int32_t)(perp_scaled >= 0 ? perp_scaled / 1024 : -perp_scaled / 1024);
    /* The warning/beam and this test use the same eight-direction ray.
     * Include the player's logical 18x18 hitbox, not just its center. */
    return along >= 0 && along <= range &&
           perp <= SP_ARMORED_LASER_HALF_WIDTH + (int32_t)(player->view.width / 2u);
}

static void sp_hurt_player(sp_game *game, const sp_entity_slot *enemy, uint16_t damage, int32_t knockback_pixels)
{
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    sp_fixed knockback_x = 0, knockback_y = 0;
    int32_t dx = sp_fixed_to_int(player->view.x) - sp_fixed_to_int(enemy->view.x);
    int32_t dy = sp_fixed_to_int(player->view.y) - sp_fixed_to_int(enemy->view.y);
    int32_t min_x = sp_world_min_x(game), min_y = sp_world_min_y(game);
    int32_t max_x = sp_world_max_x(game), max_y = sp_world_max_y(game);
    if (game->player_invincible != 0 || game->demo_ghost_mode != 0 || game->player_hp == 0) return;
    game->player_hp = damage >= game->player_hp ? 0 : (uint16_t)(game->player_hp - damage);
    if (damage) {
        game->feedback_events |= SP_FEEDBACK_HURT;
        game->player_last_hurt_tick = game->tick;
        game->player_regen_fraction = 0;
    }
    player->view.hp = game->player_hp;
    game->player_invincible = 30;
    game->player_hurt_flash = 12;
    game->player_blood_ticks = 30;
    player->view.flags |= SP_ENTITY_HIT_FLASH;
    if (dx == 0 && dy == 0) {
        player->view.animation_frame = SP_PLAYER_HURT_UP;
        knockback_x = 0;
        knockback_y = -sp_fixed_from_int(knockback_pixels);
    } else {
        sp_normalized_velocity(enemy, player, knockback_pixels, &knockback_x, &knockback_y);
        if (dx < 0 && (dy >= 0 ? -dy : dy) < (dx >= 0 ? dx : -dx)) {
            player->view.animation_frame = SP_PLAYER_HURT_LEFT;
        } else if ((dy >= 0 ? dy : -dy) > (dx >= 0 ? dx : -dx)) {
            player->view.animation_frame = dy < 0 ? SP_PLAYER_HURT_UP : SP_PLAYER_HURT_DOWN;
        } else {
            player->view.animation_frame = dx < 0 ? SP_PLAYER_HURT_LEFT : SP_PLAYER_HURT_RIGHT;
        }
    }
    player->view.x += knockback_x;
    player->view.y += knockback_y;
    if (player->view.x < sp_fixed_from_int(min_x)) player->view.x = sp_fixed_from_int(min_x);
    if (player->view.y < sp_fixed_from_int(min_y)) player->view.y = sp_fixed_from_int(min_y);
    if (player->view.x > sp_fixed_from_int(max_x)) player->view.x = sp_fixed_from_int(max_x);
    if (player->view.y > sp_fixed_from_int(max_y)) player->view.y = sp_fixed_from_int(max_y);
    if (game->player_hp == 0) {
        player->view.flags |= SP_ENTITY_DYING;
        player->view.alpha = 96;
    }
}

static void sp_regenerate_player(sp_game *game)
{
    uint32_t accumulated, restored, missing;
    if (game->phase != SP_GAME_PHASE_RUNNING || game->player_hp == 0) return;
    if (game->player_hp >= game->player_max_hp) {
        game->player_regen_fraction = 0;
        return;
    }
    /* Run after every damage source, so this tick's hit cancels regeneration.
     * Game ticks stop in menus; rendering and wall-clock delays cannot heal. */
    if (game->tick - game->player_last_hurt_tick <= SP_PLAYER_REGEN_DELAY) return;
    accumulated = (uint32_t)game->player_regen_fraction + game->player_max_hp;
    restored = accumulated / SP_PLAYER_REGEN_DENOMINATOR;
    game->player_regen_fraction = (uint16_t)(accumulated % SP_PLAYER_REGEN_DENOMINATOR);
    missing = (uint32_t)game->player_max_hp - game->player_hp;
    if (restored >= missing) {
        restored = missing;
        game->player_regen_fraction = 0;
    }
    game->player_hp = (uint16_t)(game->player_hp + restored);
    game->entities[SP_PLAYER_SLOT].view.hp = game->player_hp;
}

static void sp_spawn_stealth_fx_at(sp_game *game, sp_fixed x, sp_fixed y, uint16_t sprite_id);
static uint16_t sp_direction8_from_delta(int32_t dx, int32_t dy);
static bool sp_armored_laser_hits_player(const sp_game *game,
                                         const sp_entity_slot *enemy, const sp_entity_slot *player);
static void sp_hurt_player(sp_game *game, const sp_entity_slot *enemy, uint16_t damage, int32_t knockback_pixels);

static void sp_fire_bolt(sp_game *game)
{
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    sp_entity_slot *target = sp_nearest_enemy(game, player, true);
    uint16_t projectile_index;
    if (target == NULL) {
        return;
    }
    if (game->evolution_stage >= 3u && game->bolt_mode == SP_BOLT_PIERCE)
        ++game->volley_number;
    for (projectile_index = 0; projectile_index < game->projectile_count; ++projectile_index) {
        sp_entity_slot *bolt = sp_allocate_entity(game, SP_ENTITY_BOLT);
        if (bolt == NULL) {
            break;
        }
        player->view.reserved = 12u; /* six authored shooting poses, 2 ticks each */
        bolt->view.x = player->view.x;
        bolt->view.y = player->view.y;
        {
            int32_t speed = 5;
            if (game->bolt_mode == SP_BOLT_PIERCE) {
                if (game->evolution_branch == 1u) speed = 8;
                if (game->evolution_stage == 3u) speed = 9;
            }
            sp_normalized_velocity(player, target, speed, &bolt->view.vx, &bolt->view.vy);
        }
        if (projectile_index == 1) bolt->view.vx += SP_GAME_FIXED_ONE / 2;
        if (projectile_index == 2) bolt->view.vy += SP_GAME_FIXED_ONE / 2;
        {   /* Piercing: elite-target direct damage. Blast keeps base direct
             * damage because its existing 48px splash hits nearby robots. */
            uint32_t base = game->bolt_damage;
            uint32_t direct = base + (game->weapon_boost ? 4u : 0u);
            if (game->bolt_mode == SP_BOLT_PIERCE)
                direct += 2u + base / 2u;
            bolt->damage = (uint16_t)(direct > UINT16_MAX ? UINT16_MAX : direct);
        }
        bolt->bolt_mode = game->bolt_mode;
        bolt->evolution_branch = game->evolution_branch;
        bolt->piercing_capacity = game->bolt_mode == SP_BOLT_PIERCE ?
            (uint8_t)(game->evolution_branch == 1u ? 5u : 3u) : 0u;
        if (game->bolt_mode == SP_BOLT_PIERCE && game->evolution_stage == 3u &&
            game->volley_number % 4u == 0u) {
            bolt->piercing_capacity = 6u;
            bolt->damage = (uint16_t)(bolt->damage + 4u);
        }
        bolt->view.sprite_id = game->bolt_mode;
        bolt->lifetime = 120;
        sp_set_entity_shape(game, bolt, 6, 6, 4, 5);
    }
}

static bool sp_spawn_shockwave(sp_game *game)
{
    sp_entity_slot *wave = sp_allocate_entity(game, SP_ENTITY_SHOCKWAVE);
    const sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    if (wave == NULL) return false;
    wave->view.x = player->view.x;
    wave->view.y = player->view.y;
    wave->view.alpha = 228;
    wave->damage = game->shockwave_damage;
    wave->lifetime = SP_BURST_LIFETIME_TICKS;
    sp_set_entity_shape(game, wave, SP_BURST_DIAMETER, SP_BURST_DIAMETER, 4, 7);
    return true;
}

/* 固定地图在世界边缘回收弹体；无限地图改为离开玩家周围的屏幕外范围即回收，
 * 弹体直线飞行不会再回到视野，同时把每帧弹幕数量限制在可控范围。 */
#define SP_INFINITE_PROJECTILE_X INT64_C(768)
#define SP_INFINITE_PROJECTILE_Y INT64_C(528)
static bool sp_projectile_out_of_world(const sp_game *game, const sp_entity_slot *slot)
{
    if (game->config.infinite_map) {
        const sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
        int64_t dx = (int64_t)slot->view.x - player->view.x;
        int64_t dy = (int64_t)slot->view.y - player->view.y;
        return dx > SP_INFINITE_PROJECTILE_X * SP_GAME_FIXED_ONE ||
               dx < -SP_INFINITE_PROJECTILE_X * SP_GAME_FIXED_ONE ||
               dy > SP_INFINITE_PROJECTILE_Y * SP_GAME_FIXED_ONE ||
               dy < -SP_INFINITE_PROJECTILE_Y * SP_GAME_FIXED_ONE;
    }
    return slot->view.x < 0 || slot->view.y < 0 ||
           slot->view.x >= sp_fixed_from_int(game->config.world_width) ||
           slot->view.y >= sp_fixed_from_int(game->config.world_height);
}

/* 不保存区块表。玩家局部坐标始终留在 256px 宽的滞回窗口内，越界时所有
 * 存活实体一起平移 256px，世界原点反向累计，因此 Q16.16 永不溢出。
 * 必须在玩家移动之后、敌人网格重建之前调用：重建会按新坐标重新入格。 */
static void sp_infinite_rebase(sp_game *game)
{
    sp_entity_slot *player;
    int32_t shift_x = 0, shift_y = 0, px, py;
    sp_fixed fx, fy;
    uint32_t i;
    if (!game->config.infinite_map) return;
    player = &game->entities[SP_PLAYER_SLOT];
    px = sp_fixed_to_int(player->view.x);
    py = sp_fixed_to_int(player->view.y);
    if (px > 640) shift_x = SP_INFINITE_SHIFT;
    else if (px < 384) shift_x = -SP_INFINITE_SHIFT;
    if (py > 512) shift_y = SP_INFINITE_SHIFT;
    else if (py < 256) shift_y = -SP_INFINITE_SHIFT;
    if (!shift_x && !shift_y) return;
    fx = sp_fixed_from_int(shift_x);
    fy = sp_fixed_from_int(shift_y);
    for (i = 0; i < game->entity_limit; ++i) {
        if (game->slot_state[i] == 0) continue;
        sp_entity_slot *slot = &game->entities[i];
        if (!slot->alive) continue;
        slot->view.x -= fx;
        slot->view.y -= fy;
    }
    game->dash_fx_from_x -= fx;
    game->dash_fx_to_x -= fx;
    game->dash_fx_from_y -= fy;
    game->dash_fx_to_y -= fy;
    game->boss_arena_x -= shift_x;
    game->boss_arena_y -= shift_y;
    game->map_origin_x += shift_x;
    game->map_origin_y += shift_y;
}

/* 远处临时实体直接回收，限制 CPU 负载与坐标范围。Boss 不回收，而是牵引在
 * 屏幕外附近：玩家加速甩开时它会贴着牵引框跟随，停下后很快回到战斗距离。 */
static void sp_infinite_cull_distant(sp_game *game)
{
    const int64_t limit = SP_INFINITE_CULL_DISTANCE * SP_GAME_FIXED_ONE;
    const sp_fixed tether_x = sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_X);
    const sp_fixed tether_y = sp_fixed_from_int(SP_INFINITE_BOSS_TETHER_Y);
    sp_entity_slot *player;
    uint32_t i;
    if (!game->config.infinite_map) return;
    player = &game->entities[SP_PLAYER_SLOT];
    for (i = 1; i < game->entity_limit; ++i) {
        sp_entity_kind kind = sp_slot_kind(game, i);
        /* 玩家子弹与 Boss 弹每步移动后已按 ±768/±528px 出界框回收；下一步玩家
         * 最多再移动约 60px（含冲刺 56px），到这里不可能超出 900px，跳过它们
         * 可省去弹幕期间每发一次的槽读取（数据 cache 未命中）。 */
        if (kind == SP_ENTITY_NONE || kind == SP_ENTITY_BOLT || kind == SP_ENTITY_BOSS_BULLET) continue;
        sp_entity_slot *e = &game->entities[i];
        int64_t dx, dy;
        if (!e->alive || e->pending_destroy) continue;
        if (e->view.kind == SP_ENTITY_BOSS) {
            if (e->view.x > player->view.x + tether_x) e->view.x = player->view.x + tether_x;
            if (e->view.x < player->view.x - tether_x) e->view.x = player->view.x - tether_x;
            if (e->view.y > player->view.y + tether_y) e->view.y = player->view.y + tether_y;
            if (e->view.y < player->view.y - tether_y) e->view.y = player->view.y - tether_y;
            continue;
        }
        if (e->view.kind == SP_ENTITY_DRONE || e->view.kind == SP_ENTITY_SHIELD) continue;
        dx = (int64_t)e->view.x - player->view.x;
        dy = (int64_t)e->view.y - player->view.y;
        if (dx > limit || dx < -limit || dy > limit || dy < -limit) sp_mark_destroy(game, e);
    }
}

static void sp_update_player(sp_game *game, const sp_input *input)
{
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    int32_t dx = ((input->held & SP_INPUT_MOVE_RIGHT) != 0) -
                 ((input->held & SP_INPUT_MOVE_LEFT) != 0);
    int32_t dy = ((input->held & SP_INPUT_MOVE_DOWN) != 0) -
                 ((input->held & SP_INPUT_MOVE_UP) != 0);
    int32_t speed_q16 = (int32_t)game->player_speed * SP_GAME_FIXED_ONE;
    int32_t min_x = sp_world_min_x(game), min_y = sp_world_min_y(game);
    int32_t max_x = sp_world_max_x(game), max_y = sp_world_max_y(game);
    if (dx != 0 && dy != 0) {
        speed_q16 = (int32_t)(((int64_t)speed_q16 * 46340) / 65536);
    }
    player->view.vx = (sp_fixed)(dx * speed_q16);
    player->view.vy = (sp_fixed)(dy * speed_q16);
    /* Four-way visual facing, horizontal wins on diagonals, idle remembers it. */
    if (dx < 0) player->view.sprite_id = 2u;
    else if (dx > 0) player->view.sprite_id = 3u;
    else if (dy < 0) player->view.sprite_id = 1u;
    else if (dy > 0) player->view.sprite_id = 0u;
    /* Cosmetic shot animation duration, independent of weapon hit logic. */
    if (player->view.reserved > 0u) --player->view.reserved;
    if (game->dash_fx_ticks > 0u) --game->dash_fx_ticks;
    if ((input->pressed & SP_INPUT_FOCUS) != 0u && game->player_dash_cooldown == 0u) {
        int32_t dash_dx = dx, dash_dy = dy;
        if (dash_dx == 0 && dash_dy == 0) {
            switch (player->view.sprite_id) {
            case 1u: dash_dy = -1; break;
            case 2u: dash_dx = -1; break;
            case 3u: dash_dx = 1; break;
            default: dash_dy = 1; break;
            }
        }
        if (dash_dx != 0 || dash_dy != 0) {
            game->dash_fx_from_x = player->view.x;
            game->dash_fx_from_y = player->view.y;
            game->dash_fx_dir = (uint8_t)player->view.sprite_id;
            game->dash_fx_ticks = 12u;
            game->feedback_events |= SP_FEEDBACK_DASH;
            int32_t dash_x = SP_PLAYER_DASH_DISTANCE;
            int32_t dash_y = SP_PLAYER_DASH_DISTANCE;
            if (dash_dx != 0 && dash_dy != 0) {
                dash_x = (int32_t)(((int64_t)dash_x * 46340) / 65536);
                dash_y = dash_x;
            }
            player->view.x += sp_fixed_from_int(dash_dx * dash_x);
            player->view.y += sp_fixed_from_int(dash_dy * dash_y);
            game->player_dash_cooldown = SP_PLAYER_DASH_COOLDOWN;
        }
    }
    player->view.x += player->view.vx;
    player->view.y += player->view.vy;
    if (player->view.x < sp_fixed_from_int(min_x)) player->view.x = sp_fixed_from_int(min_x);
    if (player->view.y < sp_fixed_from_int(min_y)) player->view.y = sp_fixed_from_int(min_y);
    if (player->view.x > sp_fixed_from_int(max_x)) player->view.x = sp_fixed_from_int(max_x);
    if (player->view.y > sp_fixed_from_int(max_y)) player->view.y = sp_fixed_from_int(max_y);
    if (game->dash_fx_ticks == 12u) {
        game->dash_fx_to_x = player->view.x;
        game->dash_fx_to_y = player->view.y;
    }
    if (game->player_dash_cooldown > 0u) --game->player_dash_cooldown;
    if (game->player_invincible > 0) --game->player_invincible;
    if (game->player_invincible > 0 || game->demo_ghost_mode != 0)
        player->view.flags |= SP_ENTITY_INVINCIBLE;
    else
        player->view.flags &= ~(uint32_t)SP_ENTITY_INVINCIBLE;
    if (game->player_blood_ticks > 0) --game->player_blood_ticks;
    if (game->player_hurt_flash > 0) {
        --game->player_hurt_flash;
        player->view.flags |= SP_ENTITY_HIT_FLASH;
    } else if ((player->view.flags & SP_ENTITY_DYING) == 0) {
        player->view.flags &= ~(uint32_t)SP_ENTITY_HIT_FLASH;
        player->view.animation_frame = SP_PLAYER_HURT_NONE;
    }
}

static SP_HOT_THINK void sp_update_sprinter(sp_entity_slot *enemy,
                               const sp_entity_slot *player)
{
    int64_t distance = sp_distance_squared_pixels(enemy, player);
    switch ((enum sp_sprinter_state)enemy->behavior_state) {
    case SP_SPRINTER_WARNING:
        enemy->view.vx = 0;
        enemy->view.vy = 0;
        enemy->view.animation_frame = SP_ANIMATION_SPRINTER_WARNING;
        if (enemy->behavior_timer > 0) --enemy->behavior_timer;
        if (enemy->behavior_timer == 0) {
            sp_normalized_velocity(enemy, player, SP_SPRINTER_DASH_SPEED,
                                   &enemy->view.vx, &enemy->view.vy);
            enemy->behavior_state = SP_SPRINTER_DASH;
            enemy->behavior_timer = SP_SPRINTER_DASH_TICKS;
            enemy->view.animation_frame = SP_ANIMATION_SPRINTER_DASH;
        }
        break;
    case SP_SPRINTER_DASH:
        enemy->view.animation_frame = SP_ANIMATION_SPRINTER_DASH;
        if (enemy->behavior_timer > 0) --enemy->behavior_timer;
        if (enemy->behavior_timer == 0) {
            enemy->behavior_state = SP_SPRINTER_RECOVER;
            enemy->behavior_timer = SP_SPRINTER_RECOVER_TICKS;
            enemy->view.vx = 0;
            enemy->view.vy = 0;
            enemy->view.animation_frame = SP_ANIMATION_SPRINTER_RECOVER;
        }
        break;
    case SP_SPRINTER_RECOVER:
        sp_normalized_velocity(enemy, player, SP_SPRINTER_RECOVER_SPEED,
                               &enemy->view.vx, &enemy->view.vy);
        enemy->view.animation_frame = SP_ANIMATION_SPRINTER_RECOVER;
        if (enemy->behavior_timer > 0) --enemy->behavior_timer;
        if (enemy->behavior_timer == 0) {
            enemy->behavior_state = SP_SPRINTER_CHASE;
            enemy->behavior_timer = 60;
            enemy->view.animation_frame = SP_ANIMATION_DEFAULT;
        }
        break;
    case SP_SPRINTER_CHASE:
    default:
        sp_normalized_velocity(enemy, player, SP_SPRINTER_CHASE_SPEED,
                               &enemy->view.vx, &enemy->view.vy);
        enemy->view.animation_frame = SP_ANIMATION_DEFAULT;
        if (enemy->behavior_timer > 0) --enemy->behavior_timer;
        if (enemy->behavior_timer == 0 && distance >= INT64_C(1024) &&
            distance <= INT64_C(57600)) {
            enemy->behavior_state = SP_SPRINTER_WARNING;
            enemy->behavior_timer = SP_SPRINTER_WARNING_TICKS;
            enemy->view.vx = 0;
            enemy->view.vy = 0;
            enemy->view.animation_frame = SP_ANIMATION_SPRINTER_WARNING;
        }
        break;
    }
}

static void sp_move_enemies(sp_game *game);

static SP_HOT_THINK void sp_update_enemies(sp_game *game)
{
    uint32_t index;
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    /* Keep behavior/velocity decisions separate from movement. Actual moves
     * commit sequentially against the live grid in deterministic slot order. */
    for (index = 1; index < game->entity_limit; ++index) {
        if (!sp_is_enemy_kind(sp_slot_kind(game, index))) continue;
        sp_entity_slot *enemy = &game->entities[index];
        if (enemy->alive == 0 || enemy->pending_destroy != 0 ||
            enemy->view.kind < SP_ENTITY_CHASER ||
            !sp_is_enemy_kind(enemy->view.kind)) {
            continue;
        }
        if (enemy->hit_flash > 0) --enemy->hit_flash;
        if (enemy->hit_flash > 0) enemy->view.flags |= SP_ENTITY_HIT_FLASH;
        else enemy->view.flags &= ~(uint32_t)SP_ENTITY_HIT_FLASH;
        if (enemy->view.kind == SP_ENTITY_STEALTH && enemy->view.sprite_id != 3u) {
            if (enemy->view.sprite_id == 2u) {
                if (enemy->behavior_timer > 0) --enemy->behavior_timer;
                if (enemy->behavior_timer == 0) {
                    uint32_t random = sp_rng_next(&game->gameplay_rng);
                    int32_t jitter_x = (int32_t)((random >> 8) % 17u) - 8;
                    int32_t jitter_y = (int32_t)((random >> 13) % 17u) - 8;
                    sp_fixed old_x = enemy->view.x;
                    sp_fixed old_y = enemy->view.y;
                    sp_fixed blink_x = 0, blink_y = 0;
                    sp_normalized_velocity(enemy, player, SP_STEALTH_BLINK_DISTANCE, &blink_x, &blink_y);
                    if (sp_enemy_blink(game, enemy,
                            old_x + blink_x + sp_fixed_from_int(jitter_x),
                            old_y + blink_y + sp_fixed_from_int(jitter_y))) {
                        sp_spawn_stealth_fx_at(game, old_x, old_y, SP_SPRITE_STEALTH_CLOAK_OUT);
                        sp_spawn_stealth_fx_at(game, enemy->view.x, enemy->view.y, SP_SPRITE_STEALTH_CLOAK_IN);
                    }
                    enemy->behavior_timer = (uint16_t)(SP_STEALTH_BLINK_MIN + (random % SP_STEALTH_BLINK_RANGE));
                }
            } else {
                if (enemy->behavior_timer > 0) --enemy->behavior_timer;
                if (enemy->behavior_timer == 0) {
                    if (enemy->view.sprite_id == 0u) {
                        enemy->view.sprite_id = 1u;
                        enemy->behavior_timer = SP_STEALTH_WARNING_TICKS;
                    } else if (enemy->view.sprite_id == 1u) {
                        enemy->view.sprite_id = 2u;
                        enemy->behavior_timer = (uint16_t)(SP_STEALTH_BLINK_MIN + (sp_rng_next(&game->gameplay_rng) % SP_STEALTH_BLINK_RANGE));
                        sp_spawn_stealth_fx_at(game, enemy->view.x, enemy->view.y, SP_SPRITE_STEALTH_CLOAK_IN);
                    }
                }
            }
        }
        if (enemy->view.kind == SP_ENTITY_ARMORED) {
            uint32_t age = (uint32_t)game->tick - enemy->spawn_tick;
            int32_t dx = sp_fixed_to_int(player->view.x - enemy->view.x);
            int32_t dy = sp_fixed_to_int(player->view.y - enemy->view.y);
            if ((age % SP_ARMORED_SHIELD_PERIOD) < SP_ARMORED_SHIELD_ACTIVE_TICKS) {
                enemy->view.flags |= SP_ENTITY_SHIELDED;
            } else {
                enemy->view.flags &= ~(uint32_t)SP_ENTITY_SHIELDED;
            }
            if (enemy->behavior_state != SP_ARMORED_STATE_MOVE) {
                enemy->view.vx = 0;
                enemy->view.vy = 0;
                /* Warning line follows player through CHARGE and TRACK only.
                 * Once LOCKED, sprite_id stays fixed for warning + firing. */
                if (enemy->behavior_state == SP_ARMORED_STATE_CHARGE ||
                    enemy->behavior_state == SP_ARMORED_STATE_WARNING) {
                    enemy->view.sprite_id = sp_direction8_from_delta(dx, dy);
                }
                if (enemy->behavior_timer > 0) --enemy->behavior_timer;
                if (enemy->behavior_timer == 0) {
                    if (enemy->behavior_state == SP_ARMORED_STATE_CHARGE) {
                        enemy->behavior_state = SP_ARMORED_STATE_WARNING;
                        enemy->behavior_timer = SP_ARMORED_WARNING_TICKS;
                    } else if (enemy->behavior_state == SP_ARMORED_STATE_WARNING) {
                        enemy->behavior_state = SP_ARMORED_STATE_LOCKED;
                        enemy->behavior_timer = SP_ARMORED_LOCK_TICKS;
                    } else if (enemy->behavior_state == SP_ARMORED_STATE_LOCKED) {
                        enemy->behavior_state = SP_ARMORED_STATE_FIRE;
                        enemy->behavior_timer = SP_ARMORED_FIRE_TICKS;
                    } else if (enemy->behavior_state == SP_ARMORED_STATE_FIRE) {
                        enemy->behavior_state = SP_ARMORED_STATE_AFTERGLOW;
                        enemy->behavior_timer = SP_ARMORED_AFTER_TICKS;
                    } else {
                        enemy->behavior_state = SP_ARMORED_STATE_MOVE;
                        enemy->cooldown = SP_ARMORED_ATTACK_COOLDOWN;
                    }
                }
                enemy->view.animation_frame = enemy->behavior_state;
                /* Damage while the fired beam is visible, including a player
                 * who walks into its corridor after ignition. Hurt I-frames
                 * prevent repeated damage on successive simulation ticks. */
                if (enemy->behavior_state == SP_ARMORED_STATE_FIRE &&
                    sp_armored_laser_hits_player(game, enemy, player)) {
                    sp_hurt_player(game, enemy, 18, 3);
                }
            } else if (enemy->cooldown == 0 &&
                       sp_distance_squared_pixels(enemy, player) <= (int64_t)SP_ARMORED_LASER_RANGE * (int64_t)SP_ARMORED_LASER_RANGE) {
                enemy->behavior_state = SP_ARMORED_STATE_CHARGE;
                enemy->behavior_timer = SP_ARMORED_CHARGE_TICKS;
                enemy->view.animation_frame = SP_ARMORED_STATE_CHARGE;
                enemy->view.sprite_id = sp_direction8_from_delta(dx, dy);
                enemy->view.vx = 0;
                enemy->view.vy = 0;
            } else {
                sp_normalized_velocity(enemy, player, 1, &enemy->view.vx, &enemy->view.vy);
                enemy->view.sprite_id = sp_direction8_from_delta(dx, dy);
                enemy->view.animation_frame = 0;
            }
        } else if (enemy->view.kind == SP_ENTITY_SPRINTER) {
            sp_update_sprinter(enemy, player);
        } else {
            sp_normalized_velocity(enemy, player, 1,
                                   &enemy->view.vx, &enemy->view.vy);
        }
    }
    sp_move_enemies(game);
}

/* 移动循环单独成函数并放进移动热段，与 sp_enemy_move 等一起集中摆放，
 * 避免和 think 代码争用同一批 I-cache 组。 */
static SP_HOT_MOVE SP_NOINLINE void sp_move_enemies(sp_game *game)
{
    uint32_t index;
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    for (index = 1; index < game->entity_limit; ++index) {
        if (!sp_is_enemy_kind(sp_slot_kind(game, index))) continue;
        sp_entity_slot *enemy = &game->entities[index];
        if (enemy->alive == 0 || enemy->pending_destroy != 0 ||
            enemy->view.kind < SP_ENTITY_CHASER ||
            !sp_is_enemy_kind(enemy->view.kind)) continue;
        sp_enemy_move(game, enemy, !(enemy->view.kind == SP_ENTITY_SPRINTER &&
                                     enemy->behavior_state == SP_SPRINTER_DASH));
        if (enemy->cooldown > 0) --enemy->cooldown;
        if (sp_distance_squared_pixels(enemy, player) <= INT64_C(196) &&
            enemy->cooldown == 0 && game->player_invincible == 0 &&
            game->demo_ghost_mode == 0) {
            sp_hurt_player(game, enemy, enemy->damage, 6);
            enemy->cooldown = 45;
        }
    }
}

static void sp_award_graze(sp_game *game)
{
    if (game == NULL) return;
    ++game->graze_count;
    game->score += 2u;
    game->graze_flash = 10u;
}

static void sp_spawn_pickup(sp_game *game, const sp_entity_slot *enemy)
{
    sp_entity_slot *pickup = sp_allocate_entity(game, SP_ENTITY_XP_ORB);
    if (pickup == NULL) return;
    pickup->view.x = enemy->view.x;
    pickup->view.y = enemy->view.y;
    pickup->damage = enemy->view.kind == SP_ENTITY_ARMORED ? 3 : 1;
    sp_set_entity_shape(game, pickup, 8, 8, 2, 8);
}

static void sp_spawn_explosion(sp_game *game, const sp_entity_slot *enemy)
{
    sp_entity_slot *effect = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (effect == NULL) return;
    effect->view.x = enemy->view.x;
    effect->view.y = enemy->view.y;
    effect->view.alpha = 240;
    effect->lifetime = 14;
    sp_set_entity_shape(game, effect, 32, 32, 6, 9);
}

static void sp_spawn_stealth_fx_at(sp_game *game, sp_fixed x, sp_fixed y, uint16_t sprite_id)
{
    sp_entity_slot *effect = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (effect == NULL) return;
    effect->view.x = x;
    effect->view.y = y;
    effect->view.alpha = UINT8_MAX;
    effect->lifetime = 12;
    sp_set_entity_shape(game, effect, 48, 48, 6, sprite_id);
}

/* Lightweight one-shot hit flash. The animation is visual-only; hitboxes
 * and damage logic keep their original behavior. */
static void sp_spawn_attack_impact(sp_game *game, const sp_entity_slot *target,
                                   uint16_t sprite_id)
{
    sp_entity_slot *effect = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (effect == NULL) return;
    effect->view.x = target->view.x;
    effect->view.y = target->view.y;
    effect->view.alpha = UINT8_MAX;
    effect->lifetime = 12;
    sp_set_entity_shape(game, effect, 24, 24, 6, sprite_id);
}

static void sp_spawn_score_popup(sp_game *game, const sp_entity_slot *enemy)
{
    uint32_t i;
    unsigned popup_count = 0;
    sp_entity_slot *popup;
    /* Bound the number of text commands during large AoE kill streaks. */
    for (i = 1; i < game->entity_limit; ++i) {
        if (sp_slot_kind(game, i) != SP_ENTITY_EXPLOSION) continue;
        const sp_entity_slot *slot = &game->entities[i];
        if (slot->alive && !slot->pending_destroy &&
            slot->view.kind == SP_ENTITY_EXPLOSION &&
            (slot->view.sprite_id == SP_SPRITE_KILL_10 ||
             slot->view.sprite_id == SP_SPRITE_KILL_30)) {
            if (++popup_count >= 24) return;
        }
    }
    popup = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (popup == NULL) return;
    popup->view.x = enemy->view.x;
    popup->view.y = enemy->view.y;
    popup->lifetime = 36;
    sp_set_entity_shape(game, popup, 1, 1, 7,
                        enemy->view.kind == SP_ENTITY_ARMORED ?
                        SP_SPRITE_KILL_30 : SP_SPRITE_KILL_10);
}

/* 消弹：场上所有 Boss 弹原地变成火花并计分，不分配新槽（一次最多 360 发，
 * 逐个分配会在同一步里反复全表扫描）。火花归入特效，由 sp_update_effects 回收。 */
static void sp_boss_cancel_bullets(sp_game *game)
{
    uint32_t i;
    for (i = 1u; i < game->entity_limit; ++i) {
        sp_entity_slot *b = &game->entities[i];
        if (sp_slot_kind(game, i) != SP_ENTITY_BOSS_BULLET) continue;
        if (!b->alive || b->pending_destroy || b->view.kind != SP_ENTITY_BOSS_BULLET) continue;
        b->view.kind = SP_ENTITY_EXPLOSION;
        game->slot_state[i] = (uint8_t)SP_ENTITY_EXPLOSION;
        b->view.vx = 0;
        b->view.vy = -SP_GAME_FIXED_ONE / 2; /* 火花缓缓上飘 */
        b->view.alpha = UINT8_MAX;
        b->view.animation_frame = 0u;
        b->spawn_tick = (uint32_t)game->tick;
        b->lifetime = 16u;
        b->damage = 0u;
        memset(&b->bullet, 0, sizeof(b->bullet));
        sp_set_entity_shape(game, b, 32u, 32u, 6u, SP_SPRITE_BOSS_SPARK);
        game->score += SP_BOSS_CANCEL_SCORE;
    }
    game->boss_bullets_alive = 0u;
    game->boss_laser_mode = SP_BOSS_LASER_NONE;
    game->boss_laser_state = 0u;
    ++game->boss_cancel_events;
}

static void sp_boss_begin_defeat(sp_game *game, sp_entity_slot *boss)
{
    boss->view.hp = 0u;
    boss->view.flags |= SP_ENTITY_DYING;
    boss->view.flags &= ~(uint32_t)SP_ENTITY_HIT_FLASH;
    boss->view.sprite_id = 0u;
    boss->view.animation_frame = 0u;
    boss->hit_flash = 0u;
    boss->boss_entry_ticks = 0u;
    boss->boss_turn_ticks = 0u;
    game->boss_victory = 1u;
    game->boss_death_ticks = SP_BOSS_DEATH_TICKS;
    game->boss_attack = SP_BOSS_ATTACK_NONE;
    game->boss_transition = 0u;
    game->boss_shielded = 0u;
    /* 最终段剩余时间折算奖励：越早击破分越高；超时自爆没有这部分。 */
    game->score += SP_BOSS_KILL_SCORE + (uint32_t)game->boss_overload_ticks * 5u;
    game->boss_overload_ticks = 0u;
    /* Death is a presentation sequence, not an attack. */
    sp_boss_cancel_bullets(game);
}

/* Boss 受伤：入场、转身、转场和死亡演出期间无敌；核心暴露 x1.5、破甲倍率
 * 叠乘；本阶段招式未放完时血量停在阶段线上，护盾吸收多余伤害。 */
static void sp_damage_boss(sp_game *game, sp_entity_slot *boss, uint16_t damage)
{
    uint32_t mult = game->boss_armor_q8;
    uint32_t actual;
    uint16_t floor;
    if (boss->boss_entry_ticks != 0u || boss->boss_turn_ticks != 0u ||
        game->boss_transition != 0u || (boss->view.flags & SP_ENTITY_DYING) != 0u)
        return;
    if (game->boss_attack == SP_BOSS_ATTACK_CORE)
        mult = mult * SP_BOSS_WEAK_Q8 / 256u;
    actual = ((uint32_t)damage * mult + 128u) >> 8;
    if (actual == 0u) actual = 1u;
    /* 血量最低只到本阶段的阶段线，转场由 sp_update_boss 在下一步发起，
     * 因此一发高伤害不会越过最终段直接击毁。 */
    floor = game->boss_stage == 1u ? (uint16_t)SP_BOSS_FLOOR_2 :
            game->boss_stage == 2u ? (uint16_t)SP_BOSS_FLOOR_3 :
            game->boss_stage == 3u ? (uint16_t)SP_BOSS_FLOOR_4 : 0u;
    if (floor != 0u && (uint32_t)boss->view.hp <= (uint32_t)floor + actual) {
        if (boss->view.hp > floor) boss->view.hp = floor;
        if (!game->boss_rotation_done) {
            /* 阶段线护盾：命中照样有反馈，但血量不再下降。 */
            game->boss_shielded = 1u;
            ++game->boss_shield_hits;
        }
        return;
    }
    if (actual >= boss->view.hp) {
        sp_boss_begin_defeat(game, boss);
        return;
    }
    boss->view.hp = (uint16_t)(boss->view.hp - actual);
    boss->hit_flash = 5u;
    boss->view.flags |= SP_ENTITY_HIT_FLASH;
}

static void sp_damage_enemy(sp_game *game, sp_entity_slot *enemy,
                            uint16_t damage)
{
    /* Boss 命中不计入 enemy_hit_events：弹幕战中持续命中会让顿帧每 14 步
     * 冻结 2 步，弹幕随之卡顿、打乱躲避节奏。Boss 自己的受击闪白照常。 */
    if (enemy->view.kind == SP_ENTITY_BOSS) {
        sp_damage_boss(game, enemy, damage);
        return;
    }
    /* A monotonic event sequence permits the Win32 adapter to add a tiny
     * visual hit pause without changing deterministic core time or replay. */
    ++game->enemy_hit_events;
    if ((enemy->view.flags & SP_ENTITY_SHIELDED) != 0) {
        damage = (uint16_t)((damage + 3u) / 4u);
    }
    enemy->hit_flash = 4;
    enemy->view.flags |= SP_ENTITY_HIT_FLASH;
    if (damage >= enemy->view.hp) {
        sp_spawn_pickup(game, enemy);
        sp_spawn_explosion(game, enemy);
        sp_spawn_score_popup(game, enemy);
        game->score += enemy->view.kind == SP_ENTITY_ARMORED ? 30u : 10u;
        ++game->enemy_kill_events;
        sp_mark_destroy(game, enemy);
    } else {
        enemy->view.hp = (uint16_t)(enemy->view.hp - damage);
        if (enemy->view.kind == SP_ENTITY_STEALTH && enemy->view.sprite_id != 3u &&
            (uint32_t)enemy->view.hp * 100u <= (uint32_t)enemy->view.max_hp * SP_STEALTH_REVEAL_PERCENT) {
            sp_spawn_stealth_fx_at(game, enemy->view.x, enemy->view.y, SP_SPRITE_STEALTH_CLOAK_OUT);
            enemy->view.sprite_id = 3u;
            enemy->behavior_timer = 0;
        }
    }
}

static sp_entity_slot *sp_grid_find_target(sp_game *game,
                                           const sp_entity_slot *origin,
                                           int64_t radius_squared, bool for_bolt)
{
    uint32_t center = sp_grid_cell_for_position(game, origin->view.x, origin->view.y);
    int32_t center_column = (int32_t)((center & (game->grid_columns - 1u)));
    int32_t center_row = (int32_t)((center >> game->grid_column_shift));
    uint16_t best_index = SP_INVALID_SLOT;
    int32_t row_offset;
    for (row_offset = -1; row_offset <= 1; ++row_offset) {
        int32_t row = center_row + row_offset;
        int32_t column_offset;
        if (row < 0 || row >= (int32_t)game->grid_rows) continue;
        for (column_offset = -1; column_offset <= 1; ++column_offset) {
            int32_t column = center_column + column_offset;
            uint16_t enemy_index;
            if (column < 0 || column >= (int32_t)game->grid_columns) continue;
            enemy_index = SP_GRID_HEADS(game)[((uint32_t)row << game->grid_column_shift) +
                                           (uint32_t)column];
            while (enemy_index != SP_INVALID_SLOT) {
                sp_entity_slot *enemy = &game->entities[enemy_index];
                if (enemy->alive != 0 && enemy->pending_destroy == 0 &&
                    enemy->view.kind >= SP_ENTITY_CHASER &&
                    sp_is_enemy_kind(enemy->view.kind) &&
                    (!for_bolt || sp_bolt_can_target(enemy)) &&
                    enemy_index < best_index &&
                    sp_distance_squared_pixels(origin, enemy) <= radius_squared) {
                    best_index = enemy_index;
                }
                enemy_index = SP_GRID_NEXT(game)[enemy_index];
            }
        }
    }
    return best_index == SP_INVALID_SLOT ? NULL : &game->entities[best_index];
}

static sp_entity_slot *sp_find_boss(sp_game *game);

static void sp_update_drone(sp_game *game, sp_entity_slot *drone)
{
    static const int16_t orbit_x[16] = {
        1024, 946, 724, 392, 0, -392, -724, -946,
        -1024, -946, -724, -392, 0, 392, 724, 946
    };
    static const int16_t orbit_y[16] = {
        0, 392, 724, 946, 1024, 946, 724, 392,
        0, -392, -724, -946, -1024, -946, -724, -392
    };
    const sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    uint32_t phase = (uint32_t)(game->tick / 4u) & 15u;
    sp_entity_slot *enemy;
    int32_t offset_x = (int32_t)(((int64_t)orbit_x[phase] * game->drone_radius) / 1024);
    int32_t offset_y = (int32_t)(((int64_t)orbit_y[phase] * game->drone_radius) / 1024);
    if (game->drone_mode == SP_DRONE_HUNT) {
        sp_entity_slot *target = sp_nearest_enemy(game, player, false);
        const sp_fixed orbit_x_pos = player->view.x + sp_fixed_from_int(offset_x);
        const sp_fixed orbit_y_pos = player->view.y + sp_fixed_from_int(offset_y);
        sp_fixed desired_x = orbit_x_pos, desired_y = orbit_y_pos;
        sp_fixed vx = 0, vy = 0;
        if (target != NULL && sp_distance_squared_pixels(player, target) <= INT64_C(36864)) {
            desired_x = target->view.x;
            desired_y = target->view.y;
        }
        if (sp_distance_squared_pixels(player, drone) > INT64_C(40000)) {
            desired_x = orbit_x_pos;
            desired_y = orbit_y_pos;
        }
        {
            sp_entity_slot destination = {0};
            destination.view.x = desired_x;
            destination.view.y = desired_y;
            if (sp_distance_squared_pixels(drone, &destination) <= 16) {
                drone->view.x = desired_x;
                drone->view.y = desired_y;
            } else {
                sp_normalized_velocity(drone, &destination, 4, &vx, &vy);
                drone->view.x += vx;
                drone->view.y += vy;
            }
        }
    } else {
        drone->view.x = player->view.x + sp_fixed_from_int(offset_x);
        drone->view.y = player->view.y + sp_fixed_from_int(offset_y);
    }
    drone->damage = (uint16_t)(game->drone_damage + (game->weapon_boost ? 2u : 0u));
    if (drone->cooldown > 0) --drone->cooldown;
    if (drone->cooldown != 0) return;
    enemy = sp_grid_find_target(game, drone, INT64_C(1024), false);
    if (!enemy) {
        sp_entity_slot *candidate = sp_find_boss(game);
        if (candidate != NULL && (candidate->view.flags & SP_ENTITY_DYING) == 0u &&
            sp_distance_squared_pixels(drone,candidate)<=INT64_C(1024))
            enemy=candidate;
    }
    if (enemy != NULL) {
        sp_damage_enemy(game, enemy, drone->damage);
        sp_spawn_attack_impact(game, enemy, SP_SPRITE_DRONE_IMPACT);
        drone->cooldown = 9;
    }
}

static void sp_update_shockwave(sp_game *game, sp_entity_slot *wave)
{
    uint32_t enemy_index;
    if (wave->spawn_tick == (uint32_t)game->tick) {
        uint32_t bj;
        for(bj=1u; bj<game->entity_limit; ++bj) {
            sp_entity_slot *boss=&game->entities[bj];
            if (boss->alive && !boss->pending_destroy &&
                boss->view.kind==SP_ENTITY_BOSS &&
                (boss->view.flags & SP_ENTITY_DYING) == 0u &&
                sp_distance_squared_pixels(wave,boss) <=
                   (int64_t)SP_BURST_RADIUS * SP_BURST_RADIUS) {
                sp_damage_enemy(game,boss,(uint16_t)(game->shockwave_damage + 3u));
                break;
            }
        }
        int64_t radius_squared = (int64_t)SP_BURST_RADIUS * SP_BURST_RADIUS;
        for (enemy_index = 1; enemy_index < game->entity_limit; ++enemy_index) {
            if (!sp_is_enemy_kind(sp_slot_kind(game, enemy_index))) continue;
            sp_entity_slot *enemy = &game->entities[enemy_index];
            if (enemy->alive != 0 && enemy->pending_destroy == 0 &&
                enemy->view.kind >= SP_ENTITY_CHASER &&
                sp_is_enemy_kind(enemy->view.kind) &&
                sp_distance_squared_pixels(wave, enemy) <= radius_squared) {
                sp_damage_enemy(game, enemy, wave->damage);
            }
        }
    }
    if (wave->lifetime > 0) --wave->lifetime;
    /* Fixed eight-frame burst from the same centered sprite sheet. */
    wave->view.animation_frame = (uint16_t)(((SP_BURST_LIFETIME_TICKS - wave->lifetime) * 8u) / SP_BURST_LIFETIME_TICKS);
    if (wave->view.animation_frame > 7u) wave->view.animation_frame = 7u;
    wave->view.alpha = (uint8_t)((uint32_t)wave->lifetime * 228u / SP_BURST_LIFETIME_TICKS);
    if (wave->lifetime == 0) sp_mark_destroy(game, wave);
}

/* A piercing shot must never damage the same generation of an enemy twice.
 * Keep only three (index, generation) pairs; no unbounded allocations. */
static bool sp_bolt_has_hit(const sp_entity_slot *bolt, const sp_entity_slot *enemy)
{
    uint8_t i;
    for (i = 0; i < bolt->piercing_hit_count; ++i) {
        if (bolt->piercing_indices[i] == enemy->view.handle.index &&
            bolt->piercing_generations[i] == enemy->view.handle.generation)
            return true;
    }
    return false;
}

static sp_entity_slot *sp_find_piercing_target(sp_game *game, const sp_entity_slot *bolt)
{
    uint32_t center = sp_grid_cell_for_position(game, bolt->view.x, bolt->view.y);
    int32_t cx = (int32_t)((center & (game->grid_columns - 1u)));
    int32_t cy = (int32_t)((center >> game->grid_column_shift));
    uint16_t best = SP_INVALID_SLOT;
    int32_t dy, dx;
    for (dy = -1; dy <= 1; ++dy) {
        int32_t row = cy + dy;
        if (row < 0 || row >= (int32_t)game->grid_rows) continue;
        for (dx = -1; dx <= 1; ++dx) {
            int32_t col = cx + dx;
            uint16_t index;
            if (col < 0 || col >= (int32_t)game->grid_columns) continue;
            index = SP_GRID_HEADS(game)[((uint32_t)row << game->grid_column_shift) + (uint32_t)col];
            while (index != SP_INVALID_SLOT) {
                sp_entity_slot *enemy = &game->entities[index];
                if (enemy->alive && !enemy->pending_destroy && index < best &&
                    sp_is_enemy_kind(enemy->view.kind) && sp_bolt_can_target(enemy) &&
                    !sp_bolt_has_hit(bolt, enemy) &&
                    sp_distance_squared_pixels(bolt, enemy) <= INT64_C(100))
                    best = index;
                index = SP_GRID_NEXT(game)[index];
            }
        }
    }
    return best == SP_INVALID_SLOT ? NULL : &game->entities[best];
}

static void sp_blast_at(sp_game *game, const sp_entity_slot *primary,
                        uint16_t projectile_damage)
{
    uint32_t cell = sp_grid_cell_for_position(game, primary->view.x, primary->view.y);
    int32_t cx = (int32_t)((cell & (game->grid_columns - 1u)));
    int32_t cy = (int32_t)((cell >> game->grid_column_shift));
    uint16_t splash = (uint16_t)((projectile_damage + 1u) / 2u);
    int32_t dy, dx;
    sp_entity_slot *effect = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (effect != NULL) {
        effect->view.x = primary->view.x;
        effect->view.y = primary->view.y;
        effect->view.alpha = UINT8_MAX;
        effect->lifetime = 12;
        sp_set_entity_shape(game, effect, 96, 96, 6, SP_SPRITE_BLAST_EXPLOSION); /* authored orange explosion atlas */
    }
    for (dy = -2; dy <= 2; ++dy) {
        int32_t row = cy + dy;
        if (row < 0 || row >= (int32_t)game->grid_rows) continue;
        for (dx = -2; dx <= 2; ++dx) {
            int32_t col = cx + dx;
            uint16_t index;
            if (col < 0 || col >= (int32_t)game->grid_columns) continue;
            index = SP_GRID_HEADS(game)[((uint32_t)row << game->grid_column_shift) + (uint32_t)col];
            while (index != SP_INVALID_SLOT) {
                sp_entity_slot *enemy = &game->entities[index];
                uint16_t next = SP_GRID_NEXT(game)[index];
                if (enemy->alive && !enemy->pending_destroy &&
                    enemy->view.kind >= SP_ENTITY_CHASER &&
                    sp_is_enemy_kind(enemy->view.kind) &&
                    (enemy->view.handle.index != primary->view.handle.index ||
                     enemy->view.handle.generation != primary->view.handle.generation) &&
                    sp_distance_squared_pixels(primary, enemy) <= INT64_C(2304)) {
                    sp_damage_enemy(game, enemy, splash);
                }
                index = next;
            }
        }
    }
}

/* Bounded late-game effects: no recursion, no extra projectile storm.
 * Splash scans grid cells; cluster adds at most three local hits, Nova one
 * follow-up circle only, and plasma pulses just four times. */
static void sp_blast_secondary(sp_game *game, const sp_entity_slot *center,
                               uint16_t damage, int64_t radius2, uint8_t max_hits)
{
    uint32_t i;
    uint8_t hit = 0;
    for (i = 1; i < game->entity_limit && hit < max_hits; ++i) {
        if (!sp_is_enemy_kind(sp_slot_kind(game, i))) continue;
        sp_entity_slot *enemy = &game->entities[i];
        if (!enemy->alive || enemy->pending_destroy || !sp_is_enemy_kind(enemy->view.kind) ||
            enemy->view.handle.index == center->view.handle.index ||
            sp_distance_squared_pixels(center, enemy) > radius2) continue;
        sp_damage_enemy(game, enemy, damage);
        ++hit;
    }
}

static void sp_spawn_plasma(sp_game *game, const sp_entity_slot *center, uint16_t damage)
{
    sp_entity_slot *field;
    uint32_t i;
    uint8_t active = 0u;
    for (i = 1u; i < game->entity_limit; ++i)
        if (sp_slot_kind(game, i) == SP_ENTITY_EXPLOSION &&
            game->entities[i].alive && !game->entities[i].pending_destroy &&
            game->entities[i].view.kind == SP_ENTITY_EXPLOSION &&
            game->entities[i].view.sprite_id == SP_SPRITE_PLASMA_FIELD && ++active >= 12u)
            return;
    field = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (!field) return;
    field->view.x = center->view.x;
    field->view.y = center->view.y;
    field->damage = damage;
    field->lifetime = 60u;
    field->view.alpha = 174u;
    sp_set_entity_shape(game, field, 64, 64, 6, SP_SPRITE_PLASMA_FIELD);
}

/* AEGIS-OMEGA：确定性的东方风格弹幕 Boss。
 * 角度用 256 份一圈的整数（弹体内部细分到 65536 份），0 向右、64 向下；
 * 速度为 Q8 像素/步。全部是整数运算，PC 与 RISC-V 逐步一致。 */
static const int16_t sp_sin256[256] = {
    0,402,804,1205,1606,2006,2404,2801,3196,3590,3981,4370,4756,5139,5520,5897,
    6270,6639,7005,7366,7723,8076,8423,8765,9102,9434,9760,10080,10394,10702,11003,11297,
    11585,11866,12140,12406,12665,12916,13160,13395,13623,13842,14053,14256,14449,14635,14811,14978,
    15137,15286,15426,15557,15679,15791,15893,15986,16069,16143,16207,16261,16305,16340,16364,16379,
    16384,16379,16364,16340,16305,16261,16207,16143,16069,15986,15893,15791,15679,15557,15426,15286,
    15137,14978,14811,14635,14449,14256,14053,13842,13623,13395,13160,12916,12665,12406,12140,11866,
    11585,11297,11003,10702,10394,10080,9760,9434,9102,8765,8423,8076,7723,7366,7005,6639,
    6270,5897,5520,5139,4756,4370,3981,3590,3196,2801,2404,2006,1606,1205,804,402,
    0,-402,-804,-1205,-1606,-2006,-2404,-2801,-3196,-3590,-3981,-4370,-4756,-5139,-5520,-5897,
    -6270,-6639,-7005,-7366,-7723,-8076,-8423,-8765,-9102,-9434,-9760,-10080,-10394,-10702,-11003,-11297,
    -11585,-11866,-12140,-12406,-12665,-12916,-13160,-13395,-13623,-13842,-14053,-14256,-14449,-14635,-14811,-14978,
    -15137,-15286,-15426,-15557,-15679,-15791,-15893,-15986,-16069,-16143,-16207,-16261,-16305,-16340,-16364,-16379,
    -16384,-16379,-16364,-16340,-16305,-16261,-16207,-16143,-16069,-15986,-15893,-15791,-15679,-15557,-15426,-15286,
    -15137,-14978,-14811,-14635,-14449,-14256,-14053,-13842,-13623,-13395,-13160,-12916,-12665,-12406,-12140,-11866,
    -11585,-11297,-11003,-10702,-10394,-10080,-9760,-9434,-9102,-8765,-8423,-8076,-7723,-7366,-7005,-6639,
    -6270,-5897,-5520,-5139,-4756,-4370,-3981,-3590,-3196,-2801,-2404,-2006,-1606,-1205,-804,-402,
};

/* 弹体运动标志 */
#define SP_BULLET_STEER 1u /* 每步按角度与速度重算速度向量（转向、加减速） */
#define SP_BULLET_HOLD 2u  /* 减速到下限后停留 hold 步，再重新瞄准玩家 */

/* 三门炮口相对 Boss 中心的偏移（正面朝下；背面朝向时 y 取反）。 */
enum { SP_BOSS_MUZZLE_CENTER = 0, SP_BOSS_MUZZLE_LEFT, SP_BOSS_MUZZLE_RIGHT };
static const int8_t sp_boss_muzzle_x[3] = {0, -30, 30};
static const int8_t sp_boss_muzzle_y[3] = {28, 4, 4};

/* 每个阶段的招式表，最后一项是核心暴露窗口。 */
static const uint8_t sp_boss_script[3][4] = {
    {SP_BOSS_ATTACK_LOCKDOWN, SP_BOSS_ATTACK_SNIPER, SP_BOSS_ATTACK_RAY, SP_BOSS_ATTACK_CORE},
    {SP_BOSS_ATTACK_HELIX, SP_BOSS_ATTACK_PULSE, SP_BOSS_ATTACK_TWIN_RAY, SP_BOSS_ATTACK_CORE},
    {SP_BOSS_ATTACK_CROSS, SP_BOSS_ATTACK_BLOOM, SP_BOSS_ATTACK_METEOR, SP_BOSS_ATTACK_CORE}
};
static const uint16_t sp_boss_attack_ticks[SP_BOSS_ATTACK_CORE + 1] = {
    0u, 210u, 190u, 140u, 240u, 200u, 160u, 170u, 240u, 230u, SP_BOSS_LAST_STAND_TICKS, 0u
};
static const uint16_t sp_boss_core_ticks[3] = {120u, 100u, 90u};
/* 各阶段预期时长，超过后破甲倍率开始上升。 */
static const uint32_t sp_boss_expected_ticks[3] = {1080u, 1200u, 1320u};

enum { SP_BOSS_MOVE_PATROL = 0, SP_BOSS_MOVE_TRACK, SP_BOSS_MOVE_HOLD, SP_BOSS_MOVE_HOVER };

static bool sp_boss_rear(const sp_entity_slot *boss)
{
    return boss->bolt_mode == 1u;
}

/* 编排角度按朝向换算：背面朝向时上下镜像。 */
static uint32_t sp_boss_face(const sp_entity_slot *boss, uint32_t angle8)
{
    return sp_boss_rear(boss) ? (256u - (angle8 & 255u)) & 255u : angle8 & 255u;
}

static int16_t sp_boss_face_turn(const sp_entity_slot *boss, int16_t turn)
{
    return sp_boss_rear(boss) ? (int16_t)-turn : turn;
}

static uint16_t sp_boss_floor(uint8_t stage)
{
    return stage == 1u ? (uint16_t)SP_BOSS_FLOOR_2 :
           stage == 2u ? (uint16_t)SP_BOSS_FLOOR_3 :
           stage == 3u ? (uint16_t)SP_BOSS_FLOOR_4 : 0u;
}

static void sp_boss_muzzle(const sp_entity_slot *boss, uint32_t muzzle,
                           sp_fixed *out_x, sp_fixed *out_y)
{
    int32_t oy = sp_boss_muzzle_y[muzzle];
    *out_x = boss->view.x + sp_fixed_from_int(sp_boss_muzzle_x[muzzle]);
    *out_y = boss->view.y + sp_fixed_from_int(sp_boss_rear(boss) ? -oy : oy);
}

/* 从 (x, y) 指向玩家的方向（256 份一圈）。逐个比较点积，不用除法和反三角；
 * 256 个方向的误差不超过 0.7 度，200px 外偏差不到 3 像素，小于 5px 判定半径。 */
static uint32_t sp_boss_aim8(sp_fixed from_x, sp_fixed from_y, const sp_entity_slot *player)
{
    int32_t dx = sp_fixed_to_int(player->view.x - from_x);
    int32_t dy = sp_fixed_to_int(player->view.y - from_y);
    int32_t best = INT32_MIN;
    uint32_t i, angle = 64u;
    if (dx > 4096) dx = 4096; else if (dx < -4096) dx = -4096;
    if (dy > 4096) dy = 4096; else if (dy < -4096) dy = -4096;
    if (dx == 0 && dy == 0) return angle;
    for (i = 0u; i < 256u; ++i) {
        int32_t dot = dx * sp_sin256[(i + 64u) & 255u] + dy * sp_sin256[i];
        if (dot > best) {best = dot; angle = i;}
    }
    return angle;
}

static void sp_boss_bullet_velocity(sp_entity_slot *b)
{
    uint32_t a = (uint32_t)(b->bullet.angle >> 8);
    /* Q14 x Q8 = Q22，除以 64 得 Q16；用除法而不依赖负数右移。 */
    b->view.vx = (sp_fixed)((int32_t)sp_sin256[(a + 64u) & 255u] * (int32_t)b->bullet.speed / 64);
    b->view.vy = (sp_fixed)((int32_t)sp_sin256[a] * (int32_t)b->bullet.speed / 64);
}

/* Boss 弹专用分配：数量用派生计数判断，空槽从本步上次的位置继续找，
 * 一圈 40 发不再各自全表扫描两遍。 */
static sp_entity_slot *sp_boss_alloc_bullet(sp_game *game)
{
    sp_entity_slot *b;
    if (game->boss_bullets_alive >= SP_BOSS_BULLET_LIMIT) return NULL;
    b = sp_claim_slot(game, SP_ENTITY_BOSS_BULLET, game->boss_alloc_hint);
    if (!b) {
        game->boss_alloc_hint = (uint16_t)SP_GAME_MAX_ENTITIES;
        return NULL;
    }
    game->boss_alloc_hint = (uint16_t)(b->view.handle.index + 1u);
    ++game->boss_bullets_alive;
    return b;
}

/* 在 (x, y) 以真实方向 angle8 发射。look 见 SP_BOSS_LOOK_*。 */
static sp_entity_slot *sp_boss_emit(sp_game *game, sp_fixed x, sp_fixed y,
                                    uint32_t angle8, uint16_t speed_q8, uint16_t look)
{
    sp_entity_slot *b = sp_boss_alloc_bullet(game);
    bool large = (look & SP_BOSS_LOOK_LARGE) != 0u;
    if (!b) return NULL;
    b->view.x = x;
    b->view.y = y;
    b->bullet.angle = (uint16_t)((angle8 & 255u) << 8);
    b->bullet.speed = speed_q8;
    sp_boss_bullet_velocity(b);
    b->view.alpha = 255u;
    b->damage = large ? 14u : game->boss_stage <= 1u ? 7u : game->boss_stage == 2u ? 8u : 9u;
    b->lifetime = SP_BOSS_BULLET_LIFETIME;
    sp_set_entity_shape(game, b, large ? 16u : 6u, large ? 16u : 6u, 4u, look);
    return b;
}

static sp_entity_slot *sp_boss_shoot(sp_game *game, const sp_entity_slot *boss, uint32_t muzzle,
                                     uint32_t angle8, uint16_t speed_q8, uint16_t look)
{
    sp_fixed x, y;
    sp_boss_muzzle(boss, muzzle, &x, &y);
    return sp_boss_emit(game, x, y, angle8, speed_q8, look);
}

/* 从炮口精确瞄准玩家当前位置（不追踪），count 发以 step8 张开。 */
static void sp_boss_fire_aimed(sp_game *game, const sp_entity_slot *boss,
                               const sp_entity_slot *player, uint32_t muzzle,
                               uint32_t count, uint32_t step8, uint16_t speed_q8, uint16_t look)
{
    sp_fixed x, y;
    uint32_t aim, i;
    sp_boss_muzzle(boss, muzzle, &x, &y);
    aim = sp_boss_aim8(x, y, player) + 256u - (count - 1u) * step8 / 2u;
    for (i = 0u; i < count; ++i)
        (void)sp_boss_emit(game, x, y, aim + i * step8, speed_q8, look);
}

/* 环形弹沿自身方向外推 r 像素再出现：几十发同点生成时暗色描边叠成一团，
 * 外推后一出膛就是环形。 */
static void sp_boss_push_out(sp_entity_slot *b, int32_t r)
{
    uint32_t a = (uint32_t)(b->bullet.angle >> 8);
    b->view.x += (sp_fixed)((int32_t)sp_sin256[(a + 64u) & 255u] * r * 4);
    b->view.y += (sp_fixed)((int32_t)sp_sin256[a] * r * 4);
}

/* 从炮口放一圈，可选加速：speed 起步，每步加 accel 直到 limit。 */
static void sp_boss_fire_ring(sp_game *game, const sp_entity_slot *boss, uint32_t count,
                              uint32_t offset8, uint16_t speed_q8, int16_t accel,
                              uint16_t limit_q8, uint16_t look)
{
    uint32_t i;
    for (i = 0u; i < count; ++i) {
        sp_entity_slot *b = sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_CENTER,
                                          offset8 + i * 256u / count, speed_q8, look);
        if (!b) return;
        sp_boss_push_out(b, 16);
        if (accel != 0) {
            b->bullet.motion = SP_BULLET_STEER;
            b->bullet.accel = accel;
            b->bullet.speed_limit = limit_q8;
        }
    }
}

static void sp_boss_steer_bullet(sp_entity_slot *b, const sp_entity_slot *player)
{
    if ((b->bullet.motion & SP_BULLET_HOLD) != 0u) {
        if (b->bullet.speed > b->bullet.speed_limit) {
            int32_t s = (int32_t)b->bullet.speed + b->bullet.accel;
            b->bullet.speed = (uint16_t)(s > (int32_t)b->bullet.speed_limit ? s : b->bullet.speed_limit);
        } else if (b->bullet.hold != 0u) {
            --b->bullet.hold;
        } else {
            /* 停留结束：对准玩家此刻位置直线射出，换成提示色。 */
            b->bullet.angle = (uint16_t)(sp_boss_aim8(b->view.x, b->view.y, player) << 8);
            b->bullet.speed = b->bullet.aim_speed;
            b->bullet.turn = 0;
            b->bullet.accel = 0;
            b->bullet.motion = 0u;
            b->view.sprite_id = b->bullet.aim_look;
        }
    } else {
        if (b->bullet.turn != 0) {
            b->bullet.angle = (uint16_t)(b->bullet.angle + (uint16_t)b->bullet.turn);
            if (b->bullet.turn_ticks != 0u && --b->bullet.turn_ticks == 0u) b->bullet.turn = 0;
        }
        if (b->bullet.accel != 0) {
            int32_t s = (int32_t)b->bullet.speed + b->bullet.accel;
            int32_t limit = (int32_t)b->bullet.speed_limit;
            if (b->bullet.accel > 0 ? s >= limit : s <= limit) {
                s = limit;
                b->bullet.accel = 0;
            }
            b->bullet.speed = (uint16_t)s;
        }
        /* 转向和加速都结束后改回直线弹，之后不再重算速度。 */
        if (b->bullet.turn == 0 && b->bullet.accel == 0) b->bullet.motion = 0u;
    }
    sp_boss_bullet_velocity(b);
}

/* Boss 至多一个：先查缓存槽号，失效时再全表扫描并更新缓存。 */
static sp_entity_slot *sp_find_boss(sp_game *game)
{
    uint32_t i = game->boss_slot_hint;
    if (i > 0u && i < game->entity_limit && sp_slot_kind(game, i) == SP_ENTITY_BOSS) {
        sp_entity_slot *b = &game->entities[i];
        if (b->alive && !b->pending_destroy && b->view.kind == SP_ENTITY_BOSS) return b;
    }
    for (i = 1u; i < game->entity_limit; ++i) {
        if (sp_slot_kind(game, i) != SP_ENTITY_BOSS) continue;
        sp_entity_slot *b = &game->entities[i];
        if (b->alive && !b->pending_destroy && b->view.kind == SP_ENTITY_BOSS) {
            game->boss_slot_hint = (uint16_t)i;
            return b;
        }
    }
    return NULL;
}

static void sp_boss_set_laser(sp_game *game, uint8_t mode, uint8_t state,
                              int16_t dx0, int16_t dx1)
{
    game->boss_laser_mode = mode;
    game->boss_laser_state = state;
    game->boss_laser_dx[0] = dx0;
    game->boss_laser_dx[1] = dx1;
}

static void sp_boss_start_attack(sp_game *game, uint8_t attack)
{
    game->boss_attack = attack;
    game->boss_attack_tick = 0u;
    game->boss_attack_length = attack == SP_BOSS_ATTACK_CORE ?
        sp_boss_core_ticks[game->boss_stage - 1u] : sp_boss_attack_ticks[attack];
    sp_boss_set_laser(game, SP_BOSS_LASER_NONE, 0u, 0, 0);
}

static void sp_boss_next_attack(sp_game *game)
{
    uint8_t index;
    if (game->boss_stage >= 4u) {
        sp_boss_start_attack(game, SP_BOSS_ATTACK_LAST_STAND);
        return;
    }
    /* 第三个招式放完即算完整一轮；核心窗口只是喘息，不计入。 */
    if (game->boss_script_index == 2u) game->boss_rotation_done = 1u;
    index = (uint8_t)((game->boss_script_index + 1u) & 3u);
    game->boss_script_index = index;
    sp_boss_start_attack(game, sp_boss_script[game->boss_stage - 1u][index]);
}

/* 进入新阶段：消弹计分、Boss 无敌并展示阶段标题，结束后从该阶段第一招开始。 */
static void sp_boss_begin_transition(sp_game *game, sp_entity_slot *boss, uint8_t stage)
{
    sp_boss_cancel_bullets(game);
    game->boss_stage = stage;
    game->boss_script_index = 0u;
    game->boss_rotation_done = 0u;
    game->boss_shielded = 0u;
    game->boss_attack = SP_BOSS_ATTACK_NONE;
    game->boss_attack_tick = 0u;
    game->boss_attack_length = 0u;
    game->boss_stage_ticks = 0u;
    game->boss_armor_q8 = 256u;
    game->boss_transition = stage >= 4u ? 90u : SP_BOSS_TRANSITION_TICKS;
    game->boss_overload_ticks = stage >= 4u ? SP_BOSS_LAST_STAND_TICKS : 0u;
    boss->hit_flash = 0u;
    boss->view.flags &= ~(uint32_t)SP_ENTITY_HIT_FLASH;
}

static void sp_boss_reset_state(sp_game *game)
{
    game->boss_stage = 0u;
    game->boss_script_index = 0u;
    game->boss_attack = SP_BOSS_ATTACK_NONE;
    game->boss_rotation_done = 0u;
    game->boss_shielded = 0u;
    sp_boss_set_laser(game, SP_BOSS_LASER_NONE, 0u, 0, 0);
    game->boss_attack_tick = 0u;
    game->boss_attack_length = 0u;
    game->boss_transition = 0u;
    game->boss_death_ticks = 0u;
    game->boss_overload_ticks = 0u;
    game->boss_armor_q8 = 256u;
    game->boss_stage_ticks = 0u;
}

sp_game_status sp_game_debug_boss_spawn(sp_game *game)
{
    sp_entity_slot *boss;
    const sp_entity_slot *player;
    int32_t x, y;
    if (!game) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    if (sp_count_group(game, SP_ENTITY_BOSS) > 0u) return SP_GAME_CAPACITY;
    boss = sp_allocate_entity(game, SP_ENTITY_BOSS);
    if (!boss) {
        /* Finale must be able to start under a crowded survivor swarm.
         * Reclaim ordinary enemies before declaring the arena full. */
        uint32_t j;
        for (j = 1u; j < game->entity_limit; ++j) {
            sp_entity_slot *old = &game->entities[j];
            if (old->alive && sp_is_enemy_kind(old->view.kind))
                sp_mark_destroy(game, old);
        }
        sp_flush_destroyed(game);
        boss = sp_allocate_entity(game, SP_ENTITY_BOSS);
    }
    if (!boss) return SP_GAME_CAPACITY;
    player = &game->entities[SP_PLAYER_SLOT];
    /* Spawn above the player in world space, then move independently.
     * The ordinary player-follow camera stays completely untouched. */
    x = sp_fixed_to_int(player->view.x);
    y = sp_fixed_to_int(player->view.y) - SP_BOSS_FORWARD_OFFSET_Y;
    if (x < sp_world_min_x(game) + 48) x = sp_world_min_x(game) + 48;
    if (x > sp_world_max_x(game) - 48) x = sp_world_max_x(game) - 48;
    /* If spawned with the player against the north wall, begin behind them. */
    if (sp_fixed_to_int(player->view.y) <= sp_world_min_y(game) + SP_BOSS_NORTH_ENTER_Y)
        y = sp_fixed_to_int(player->view.y) + SP_BOSS_REAR_OFFSET_Y;
    if (y < sp_world_min_y(game) + 48) y = sp_world_min_y(game) + 48;
    if (y > sp_world_max_y(game) - 48) y = sp_world_max_y(game) - 48;
    /* These fields are kept for backward-compatible snapshot layouts only;
     * they are no longer used to drive the camera or player collision. */
    game->boss_arena_x = x - 320;
    game->boss_arena_y = y - 60;
    /* Clear survivor mobs when the boss encounter starts so they cannot
     * conceal fine telegraphs and intentionally safe bullet-hell lanes. */
    {
        uint32_t j;
        for (j=1u; j<game->entity_limit; ++j)
            if (game->entities[j].alive && sp_is_enemy_kind(game->entities[j].view.kind))
                sp_mark_destroy(game, &game->entities[j]);
    }
    boss->view.x = sp_fixed_from_int(x);
    /* Enter from outside the normal visible combat lane, then settle into
     * world-space patrol. The camera remains controlled only by the player. */
    boss->bolt_mode = (uint8_t)(sp_fixed_to_int(player->view.y) <=
        sp_world_min_y(game) + SP_BOSS_NORTH_ENTER_Y ? 1u : 0u);
    boss->view.y = sp_fixed_from_int(y + (boss->bolt_mode ? 112 : -112));
    boss->boss_entry_ticks = SP_BOSS_ENTRY_TICKS;
    boss->view.reserved = (uint16_t)(1u | (boss->bolt_mode ? 0x80u : 0u) | (7u << 8));
    boss->view.alpha = 255u;
    boss->view.hp = SP_BOSS_MAX_HP;
    boss->view.max_hp = SP_BOSS_MAX_HP;
    boss->damage = 12u;
    sp_set_entity_shape(game, boss, 96u, 96u, 3u, 0u);
    boss->view.animation_frame = 0u;
    sp_boss_reset_state(game);
    game->boss_stage = 1u;
    game->boss_bullets_alive = 0u;
    /* No survivor mobs may remain during the isolated finale. */
    game->demo_active = 0u;
    /* Boss mode is opt-in: no normal enemy spawns obscure attack warnings. */
    game->boss_mode = 1u;
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_boss_mode(sp_game *game, bool enabled)
{
    if (!game) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    game->boss_mode = (uint8_t)(enabled ? 1u : 0u);
    if (!enabled) {
        uint32_t i;
        for (i = 1u; i < game->entity_limit; ++i) {
            sp_entity_slot *slot = &game->entities[i];
            if (slot->alive && (slot->view.kind == SP_ENTITY_BOSS ||
                                slot->view.kind == SP_ENTITY_BOSS_BULLET))
                sp_mark_destroy(game, slot);
        }
        sp_boss_reset_state(game);
        game->boss_bullets_alive = 0u;
    }
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_boss_phase(sp_game *game, uint8_t phase)
{
    sp_entity_slot *b;
    if (!game || phase < 1u || phase > 4u) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    b = sp_find_boss(game);
    if (!b || (b->view.flags & SP_ENTITY_DYING) != 0u) return SP_GAME_INVALID_HANDLE;
    b->view.hp = phase == 1u ? SP_BOSS_MAX_HP : phase == 2u ? (uint16_t)SP_BOSS_FLOOR_2 :
                 phase == 3u ? (uint16_t)SP_BOSS_FLOOR_3 : (uint16_t)SP_BOSS_FLOOR_4;
    b->boss_entry_ticks = 0u;
    b->boss_turn_ticks = 0u;
    sp_boss_begin_transition(game, b, phase);
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_boss_kill(sp_game *game)
{
    sp_entity_slot *b;
    if (!game) return SP_GAME_INVALID_ARGUMENT;
    b = sp_find_boss(game);
    if (!b || (b->view.flags & SP_ENTITY_DYING) != 0u) return SP_GAME_INVALID_HANDLE;
    sp_boss_begin_defeat(game, b);
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

/* 激光束上迸出的火花弹：沿光束随机位置向两侧（横束向上下）缓慢散开。 */
static void sp_boss_beam_sparks(sp_game *game, const sp_entity_slot *boss, int16_t dx,
                                bool horizontal)
{
    uint32_t r = sp_rng_next(&game->gameplay_rng);
    int32_t along = 40 + (int32_t)(r % 360u);
    sp_fixed x = boss->view.x, y = boss->view.y;
    if (horizontal) {
        x += sp_fixed_from_int((r & 0x400u) != 0u ? along : -along);
        (void)sp_boss_emit(game, x, y, 64u, 448u, 5u);
        (void)sp_boss_emit(game, x, y, 192u, 448u, 5u);
    } else {
        x += sp_fixed_from_int(dx);
        y += sp_fixed_from_int(sp_boss_rear(boss) ? -along : along);
        (void)sp_boss_emit(game, x, y, 0u, 448u, 5u);
        (void)sp_boss_emit(game, x, y, 128u, 448u, 5u);
    }
}

/* 执行当前招式的第 t 步，返回本步移动方式。各招式的数值见文档
 * docs/starport_boss.md；所有随机都取自 gameplay_rng，回放可复现。 */
static uint32_t sp_boss_run_attack(sp_game *game, const sp_entity_slot *boss,
                                   const sp_entity_slot *player, uint32_t t)
{
    uint32_t i;
    switch (game->boss_attack) {
    case SP_BOSS_ATTACK_LOCKDOWN:
        /* 左右侧炮交替 13 发扇形幕（张角同原 9 发），隔两轮错开半格；中炮精确五连瞄准。 */
        if (t < 180u && t % 18u == 0u) {
            uint32_t k = t / 18u;
            uint32_t muzzle = (k & 1u) ? SP_BOSS_MUZZLE_RIGHT : SP_BOSS_MUZZLE_LEFT;
            uint32_t skew = (k & 2u) ? 4u : 0u;
            for (i = 0u; i < 13u; ++i)
                (void)sp_boss_shoot(game, boss, muzzle,
                                    sp_boss_face(boss, 20u + i * 22u / 3u + skew), 576u, 0u);
        }
        if (t < 200u && t % 45u == 20u)
            sp_boss_fire_aimed(game, boss, player, SP_BOSS_MUZZLE_CENTER, 5u, 6u, 768u, 4u);
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_SNIPER:
        /* 24 发环形弹减速停住，依次（每发晚 1~2 步）转为对准玩家的青色直线弹。 */
        if (t == 0u || t == 60u || t == 120u) {
            uint32_t ring = t / 60u;
            for (i = 0u; i < 24u; ++i) {
                sp_entity_slot *b = sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_CENTER,
                                                  ring * 5u + i * 256u / 24u, 896u, 1u);
                if (!b) break;
                b->bullet.motion = SP_BULLET_STEER | SP_BULLET_HOLD;
                b->bullet.accel = -24;
                b->bullet.speed_limit = 0u;
                b->bullet.hold = (uint16_t)(18u + i * 4u / 3u);
                b->bullet.aim_speed = 832u;
                b->bullet.aim_look = 5u;
            }
        }
        if (t < 170u && t % 40u == 30u)
            sp_boss_fire_aimed(game, boss, player, ((t / 40u) & 1u) ? SP_BOSS_MUZZLE_LEFT :
                               SP_BOSS_MUZZLE_RIGHT, 1u, 0u, 640u, 0u);
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_RAY:
        /* 前 48 步追踪玩家横坐标，锁定后预警 36 步、照射 24 步。 */
        if (t < 48u) return SP_BOSS_MOVE_TRACK;
        if (t == 48u) sp_boss_set_laser(game, SP_BOSS_LASER_SINGLE, 1u, 0, 0);
        if (t < 84u) return SP_BOSS_MOVE_HOLD;
        if (t < 108u) {
            game->boss_laser_state = 2u;
            if (t % 4u == 0u) sp_boss_beam_sparks(game, boss, 0, false);
            return SP_BOSS_MOVE_HOLD;
        }
        if (t == 108u) sp_boss_set_laser(game, SP_BOSS_LASER_NONE, 0u, 0, 0);
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_HELIX:
        /* 六条弹流三三反向旋转，弹体出膛后再缓慢弯曲，形成星系状三臂双螺旋。 */
        if (t < 220u && t % 4u == 0u) {
            uint32_t theta = (t / 4u) * 5u;
            static const uint32_t base[6] = {0u, 85u, 171u, 0u, 85u, 171u};
            for (i = 0u; i < 6u; ++i) {
                bool cw = i < 3u;
                uint32_t a = cw ? theta + base[i] : base[i] + 256u - (theta & 255u);
                sp_entity_slot *b = sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_CENTER,
                                                  sp_boss_face(boss, a), 512u, cw ? 1u : 2u);
                if (!b) break;
                b->bullet.motion = SP_BULLET_STEER;
                b->bullet.turn = sp_boss_face_turn(boss, cw ? 48 : -48);
                b->bullet.turn_ticks = 120u;
            }
        }
        if (t % 50u == 25u)
            sp_boss_fire_aimed(game, boss, player, SP_BOSS_MUZZLE_CENTER, 1u, 0u, 768u, 4u);
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_PULSE:
        /* 56 发加速环，缺口交替开在玩家左右两侧约 25 度，必须横移进缺口。 */
        if (t < 180u && t % 30u == 0u) {
            uint32_t k = t / 30u, aim, gap;
            sp_fixed x, y;
            sp_boss_muzzle(boss, SP_BOSS_MUZZLE_CENTER, &x, &y);
            aim = sp_boss_aim8(x, y, player);
            gap = (aim + ((k & 1u) ? 18u : 238u)) & 255u;
            for (i = 0u; i < 56u; ++i) {
                uint32_t a = (i * 256u / 56u + ((k & 1u) ? 2u : 0u)) & 255u;
                uint32_t d = (a - gap) & 255u;
                sp_entity_slot *b;
                if (d > 128u) d = 256u - d;
                if (d <= 10u) continue;
                b = sp_boss_emit(game, x, y, a, 256u, (k & 1u) ? 5u : 1u);
                if (!b) break;
                sp_boss_push_out(b, 16);
                b->bullet.motion = SP_BULLET_STEER;
                b->bullet.accel = 6;
                b->bullet.speed_limit = 896u;
            }
        }
        if (t == 75u || t == 165u)
            sp_boss_fire_aimed(game, boss, player, SP_BOSS_MUZZLE_CENTER, 1u, 0u, 512u,
                               (uint16_t)(1u | SP_BOSS_LOOK_LARGE));
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_TWIN_RAY:
        /* 两束激光夹在 Boss 左右 64px，中炮沿走廊连续瞄准。 */
        if (t < 40u) return SP_BOSS_MOVE_TRACK;
        if (t == 40u) sp_boss_set_laser(game, SP_BOSS_LASER_TWIN, 1u, -64, 64);
        if (t < 106u) {
            if (t >= 70u) game->boss_laser_state = 2u;
            if (t >= 50u && t % 6u == 0u)
                sp_boss_fire_aimed(game, boss, player, SP_BOSS_MUZZLE_CENTER, 1u, 0u,
                                   t >= 70u ? 896u : 704u, 4u);
            return SP_BOSS_MOVE_HOLD;
        }
        if (t == 106u) sp_boss_set_laser(game, SP_BOSS_LASER_NONE, 0u, 0, 0);
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_CROSS:
        /* 十字激光预警期间放两圈留安全楔的密环，安全楔正对 Boss 下方，
         * 而竖直光束恰好穿过楔子中线，逼玩家在环里横移。 */
        if (t < 40u) return SP_BOSS_MOVE_TRACK;
        if (t == 40u) sp_boss_set_laser(game, SP_BOSS_LASER_CROSS, 1u, 0, 0);
        if (t == 44u || t == 64u) {
            for (i = 0u; i < 48u; ++i) {
                /* 安全楔与原 32 发版相同角度：40..88 与 168..200（256 制）。 */
                uint32_t a = i * 16u / 3u;
                if ((a >= 40u && a <= 88u) || (a >= 168u && a <= 200u)) continue;
                (void)sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_CENTER,
                                    sp_boss_face(boss, a + (t == 64u ? 3u : 0u)),
                                    (i & 1u) ? 768u : 512u, (uint16_t)(1u + (i & 1u)));
            }
        }
        if (t < 80u) return SP_BOSS_MOVE_HOLD;
        if (t < 110u) {
            game->boss_laser_state = 2u;
            if (t % 5u == 0u) {
                sp_boss_beam_sparks(game, boss, 0, false);
                sp_boss_beam_sparks(game, boss, 0, true);
            }
            return SP_BOSS_MOVE_HOLD;
        }
        if (t == 110u) sp_boss_set_laser(game, SP_BOSS_LASER_NONE, 0u, 0, 0);
        if (t == 125u) sp_boss_fire_ring(game, boss, 32u, 5u, 128u, 5, 832u, 2u);
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_BLOOM:
        /* 七瓣花：每 4 步七发，奇偶轮反向弯曲，颜色每 6 轮换一次；
         * 每秒一颗瞄准玩家的橙色大玉。 */
        if (t < 208u && t % 4u == 0u) {
            uint32_t v = t / 4u;
            uint32_t phi = v * 7u;
            uint32_t hue = (v / 6u) % 3u;
            uint16_t look = (uint16_t)(hue == 0u ? 1u : hue == 1u ? 2u : 5u);
            for (i = 0u; i < 7u; ++i) {
                sp_entity_slot *b = sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_CENTER,
                                                  sp_boss_face(boss, phi + i * 256u / 7u),
                                                  448u, look);
                if (!b) break;
                b->bullet.motion = SP_BULLET_STEER;
                b->bullet.turn = sp_boss_face_turn(boss, (v & 1u) ? 96 : -96);
                b->bullet.turn_ticks = 70u;
                b->lifetime = 240u;
            }
        }
        if (t % 60u == 30u)
            sp_boss_fire_aimed(game, boss, player, SP_BOSS_MUZZLE_CENTER, 1u, 0u, 576u,
                               (uint16_t)(0u | SP_BOSS_LOOK_LARGE));
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_METEOR:
        /* 侧炮向斜上方抛射，弹体边飞边转向并加速落下；中炮放加速环和瞄准弹。 */
        if (t < 200u && t % 6u == 0u) {
            uint32_t r = sp_rng_next(&game->gameplay_rng);
            sp_entity_slot *b = sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_LEFT,
                                              sp_boss_face(boss, 160u - (r & 15u)), 640u,
                                              (r & 0x10u) ? 0u : 4u);
            if (b) {
                b->bullet.motion = SP_BULLET_STEER;
                b->bullet.turn = sp_boss_face_turn(boss, -360);
                b->bullet.turn_ticks = 64u;
                b->bullet.accel = 3;
                b->bullet.speed_limit = 896u;
            }
            b = sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_RIGHT,
                              sp_boss_face(boss, 224u + ((r >> 8) & 15u)), 640u,
                              (r & 0x20u) ? 0u : 4u);
            if (b) {
                b->bullet.motion = SP_BULLET_STEER;
                b->bullet.turn = sp_boss_face_turn(boss, 360);
                b->bullet.turn_ticks = 64u;
                b->bullet.accel = 3;
                b->bullet.speed_limit = 896u;
            }
        }
        if (t == 30u || t == 90u || t == 150u)
            sp_boss_fire_ring(game, boss, 32u, (t / 60u) * 5u, 128u, 5, 832u, 2u);
        if (t < 210u && t % 40u == 20u)
            sp_boss_fire_aimed(game, boss, player, SP_BOSS_MUZZLE_CENTER, 1u, 0u, 768u, 4u);
        return SP_BOSS_MOVE_PATROL;
    case SP_BOSS_ATTACK_LAST_STAND:
        /* 四臂螺旋越转越快，每 50 步一颗金色大玉加一圈慢环。核心全程暴露。 */
        if (t % 3u == 0u) {
            uint32_t v = t / 3u;
            uint32_t theta = v * 3u + v * v / 160u;
            for (i = 0u; i < 4u; ++i) {
                sp_entity_slot *b = sp_boss_shoot(game, boss, SP_BOSS_MUZZLE_CENTER,
                                                  theta + i * 64u, 576u,
                                                  (uint16_t)(i == 0u || i == 2u ? 1u : i == 1u ? 2u : 0u));
                if (!b) break;
                b->bullet.motion = SP_BULLET_STEER;
                b->bullet.turn = (v & 1u) ? 32 : -32;
                b->bullet.turn_ticks = 90u;
                b->lifetime = 200u;
            }
        }
        if (t % 50u == 25u) {
            sp_boss_fire_aimed(game, boss, player, SP_BOSS_MUZZLE_CENTER, 1u, 0u, 640u,
                               (uint16_t)(4u | SP_BOSS_LOOK_LARGE));
            sp_boss_fire_ring(game, boss, 28u, t & 15u, 384u, 0, 0u, 5u);
        }
        return SP_BOSS_MOVE_HOVER;
    default:
        return SP_BOSS_MOVE_PATROL;
    }
}

/* 巡航：在玩家上方（背面朝向时下方）按正弦左右巡航并平滑追随；
 * TRACK 快速对准玩家横坐标，HOLD 原地不动，HOVER 缓慢悬停在玩家正上方。 */
static void sp_boss_move(sp_game *game, sp_entity_slot *boss, const sp_entity_slot *player,
                         uint32_t mode)
{
    int32_t target_x, target_y, current_x, current_y, diff_x, diff_y, cap;
    if (mode == SP_BOSS_MOVE_HOLD) return;
    target_x = sp_fixed_to_int(player->view.x);
    if (mode == SP_BOSS_MOVE_PATROL) {
        uint32_t phase8 = (uint32_t)(boss->behavior_timer % SP_BOSS_PATROL_PERIOD_TICKS) *
                          256u / SP_BOSS_PATROL_PERIOD_TICKS;
        ++boss->behavior_timer;
        target_x += (int32_t)sp_sin256[(phase8 + 64u) & 255u] * SP_BOSS_PATROL_RADIUS / 16384;
    }
    target_y = sp_fixed_to_int(player->view.y) +
        (sp_boss_rear(boss) ? SP_BOSS_REAR_OFFSET_Y : -SP_BOSS_FORWARD_OFFSET_Y);
    if (target_x < sp_world_min_x(game) + 48) target_x = sp_world_min_x(game) + 48;
    if (target_x > sp_world_max_x(game) - 48) target_x = sp_world_max_x(game) - 48;
    if (target_y < sp_world_min_y(game) + 48) target_y = sp_world_min_y(game) + 48;
    if (target_y > sp_world_max_y(game) - 48) target_y = sp_world_max_y(game) - 48;
    current_x = sp_fixed_to_int(boss->view.x);
    current_y = sp_fixed_to_int(boss->view.y);
    diff_x = (target_x - current_x) / (mode == SP_BOSS_MOVE_TRACK ? 3 : 6);
    diff_y = (target_y - current_y) / 6;
    if (diff_x == 0) diff_x = (target_x > current_x) - (target_x < current_x);
    if (diff_y == 0) diff_y = (target_y > current_y) - (target_y < current_y);
    cap = mode == SP_BOSS_MOVE_TRACK ? 5 : mode == SP_BOSS_MOVE_HOVER ? 2 : SP_BOSS_CHASE_SPEED_X;
    if (diff_x > cap) diff_x = cap;
    if (diff_x < -cap) diff_x = -cap;
    if (diff_y > SP_BOSS_CHASE_SPEED_Y) diff_y = SP_BOSS_CHASE_SPEED_Y;
    if (diff_y < -SP_BOSS_CHASE_SPEED_Y) diff_y = -SP_BOSS_CHASE_SPEED_Y;
    boss->view.x += sp_fixed_from_int(diff_x);
    boss->view.y += sp_fixed_from_int(diff_y);
}

/* 激光判定：光束从 Boss 向前方（背面朝向时向后方）延伸；十字另有一道横束。
 * 判定半宽 7px，比画面上最亮的内芯略窄；外侧 24px 内计擦弹。 */
static void sp_boss_laser_contact(sp_game *game, const sp_entity_slot *boss,
                                  const sp_entity_slot *player)
{
    int32_t bx = sp_fixed_to_int(boss->view.x), by = sp_fixed_to_int(boss->view.y);
    int32_t px = sp_fixed_to_int(player->view.x), py = sp_fixed_to_int(player->view.y);
    uint16_t damage = game->boss_stage <= 1u ? 14u : game->boss_stage == 2u ? 16u : 18u;
    bool ahead = sp_boss_rear(boss) ? py < by : py > by;
    bool hit = false, graze = false;
    uint32_t beams = game->boss_laser_mode == SP_BOSS_LASER_TWIN ? 2u : 1u, i;
    if (game->boss_laser_state != 2u) return;
    for (i = 0u; i < beams && ahead; ++i) {
        int32_t d = px - (bx + game->boss_laser_dx[i]);
        if (d < 0) d = -d;
        if (d <= SP_BOSS_LASER_HIT_HALF_WIDTH) hit = true;
        else if (d <= SP_BOSS_LASER_GRAZE_HALF_WIDTH) graze = true;
    }
    if (game->boss_laser_mode == SP_BOSS_LASER_CROSS) {
        int32_t d = py - by;
        if (d < 0) d = -d;
        if (d <= SP_BOSS_LASER_HIT_HALF_WIDTH) hit = true;
        else if (d <= SP_BOSS_LASER_GRAZE_HALF_WIDTH) graze = true;
    }
    if (hit) {
        sp_hurt_player(game, boss, damage, 0);
    } else if (graze && game->player_invincible == 0u && game->laser_graze_cooldown == 0u) {
        sp_award_graze(game);
        game->laser_graze_cooldown = SP_BOSS_LASER_GRAZE_COOLDOWN;
    }
}

/* 死亡演出 3 秒：前 2.2 秒船体闪烁、连环爆炸，随后一次大爆炸（画面白闪），
 * 最后 48 步播放原有的解体动画，然后进入结算。 */
static void sp_boss_update_death(sp_game *game, sp_entity_slot *boss)
{
    uint32_t left = game->boss_death_ticks;
    uint32_t elapsed = SP_BOSS_DEATH_TICKS - left;
    uint16_t base = (uint16_t)((boss->view.reserved & UINT16_C(0x00ff)));
    if (left > SP_BOSS_DEATH_COLLAPSE_TICKS) {
        boss->view.reserved = (uint16_t)(base | (4u << 8));
        boss->view.animation_frame = (uint16_t)((elapsed / 3u) % 3u);
        if (elapsed % 5u == 0u) {
            uint32_t r = sp_rng_next(&game->visual_rng);
            sp_entity_slot *fx = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
            if (fx) {
                bool big = (elapsed / 5u) % 3u == 0u;
                fx->view.x = boss->view.x + sp_fixed_from_int((int32_t)(r % 72u) - 36);
                fx->view.y = boss->view.y + sp_fixed_from_int((int32_t)((r >> 8) % 64u) - 32);
                fx->view.alpha = UINT8_MAX;
                fx->lifetime = big ? 12u : 14u;
                if (big) sp_set_entity_shape(game, fx, 96u, 96u, 6u, SP_SPRITE_BLAST_EXPLOSION);
                else sp_set_entity_shape(game, fx, 32u, 32u, 6u, 9u);
            }
        }
        if (left == SP_BOSS_DEATH_COLLAPSE_TICKS + 1u) {
            /* 终爆：中心一朵大爆炸加四周四朵，画面同步白闪。 */
            static const int8_t ox[5] = {0, -40, 40, -24, 24};
            static const int8_t oy[5] = {0, -20, -20, 30, 30};
            for (uint32_t i = 0u; i < 5u; ++i) {
                sp_entity_slot *fx = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
                if (!fx) break;
                fx->view.x = boss->view.x + sp_fixed_from_int(ox[i]);
                fx->view.y = boss->view.y + sp_fixed_from_int(oy[i]);
                fx->view.alpha = UINT8_MAX;
                fx->lifetime = 12u;
                sp_set_entity_shape(game, fx, 96u, 96u, 6u, SP_SPRITE_BLAST_EXPLOSION);
            }
            ++game->boss_cancel_events;
        }
    } else {
        boss->view.reserved = (uint16_t)(base | (5u << 8));
        boss->view.animation_frame = (uint16_t)((SP_BOSS_DEATH_COLLAPSE_TICKS - left) / 6u);
        if (boss->view.animation_frame > 7u) boss->view.animation_frame = 7u;
    }
    if (--game->boss_death_ticks == 0u) {
        sp_mark_destroy(game, boss);
        game->phase = SP_GAME_PHASE_SETTLEMENT;
    }
}

/* 船体动作行：0 待机、1 蓄力、2 开火、3 核心暴露、4 受击、5 解体；
 * sprite_id：0 常态、1 激光预警、2 激光照射、3 核心暴露、4 转场冲击。 */
static void sp_boss_pose(sp_game *game, sp_entity_slot *boss, uint32_t age)
{
    uint32_t t = game->boss_attack_tick;
    uint8_t state;
    uint16_t frame;
    uint8_t stage = game->boss_stage > 3u ? 3u : game->boss_stage;
    if (game->boss_transition != 0u) {
        state = 3u;
        frame = (uint16_t)((age / 4u) % 6u);
        boss->view.sprite_id = 4u;
    } else if (game->boss_attack == SP_BOSS_ATTACK_CORE ||
               game->boss_attack == SP_BOSS_ATTACK_LAST_STAND) {
        state = 3u;
        frame = (uint16_t)((t / 10u) % 6u);
        boss->view.sprite_id = 3u;
    } else if (game->boss_laser_state == 1u ||
               ((game->boss_attack == SP_BOSS_ATTACK_RAY ||
                 game->boss_attack == SP_BOSS_ATTACK_TWIN_RAY ||
                 game->boss_attack == SP_BOSS_ATTACK_CROSS) && game->boss_laser_mode == 0u &&
                t < 48u)) {
        state = 1u;
        frame = (uint16_t)((age / 4u) % 6u);
        boss->view.sprite_id = game->boss_laser_state == 1u ? 1u : 0u;
    } else if (game->boss_laser_state == 2u) {
        state = 2u;
        frame = (uint16_t)((age / 5u) % 4u);
        boss->view.sprite_id = 2u;
    } else if (boss->hit_flash > 0u) {
        /* 受击行只替换待机姿态：持续射击时蓄力、开火与核心动作仍然可见。 */
        state = 4u;
        frame = (uint16_t)((5u - boss->hit_flash) % 3u);
        boss->view.sprite_id = 0u;
    } else {
        state = 0u;
        frame = (uint16_t)((age / 7u) % 4u);
        boss->view.sprite_id = 0u;
    }
    boss->behavior_state = state;
    boss->view.animation_frame = frame;
    boss->view.reserved = (uint16_t)(stage | (sp_boss_rear(boss) ? 0x80u : 0u) |
                                     ((uint16_t)state << 8));
}

static void sp_update_boss(sp_game *game)
{
    uint32_t i, alive = 0u;
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    sp_entity_slot *boss;
    /* 普通生存阶段没有 Boss 也没有 Boss 弹，整段跳过（含两次全表遍历）。 */
    if (!game->boss_mode && game->boss_bullets_alive == 0u) return;
    game->boss_alloc_hint = 1u;
    boss = sp_find_boss(game);
    if (boss) {
        uint32_t age = (uint32_t)game->tick - boss->spawn_tick;
        if ((boss->view.flags & SP_ENTITY_DYING) != 0u) {
            sp_boss_update_death(game, boss);
            goto update_boss_projectiles;
        }
        if (boss->boss_entry_ticks != 0u) {
            int32_t player_y = sp_fixed_to_int(player->view.y);
            int32_t player_x = sp_fixed_to_int(player->view.x);
            int32_t dest_y = player_y + (boss->bolt_mode ?
                SP_BOSS_REAR_OFFSET_Y : -SP_BOSS_FORWARD_OFFSET_Y);
            int32_t dest_x = player_x;
            int32_t dx, dy;
            uint32_t elapsed = (uint32_t)(SP_BOSS_ENTRY_TICKS - boss->boss_entry_ticks);
            if (dest_y < sp_world_min_y(game) + 48) dest_y = sp_world_min_y(game) + 48;
            if (dest_y > sp_world_max_y(game) - 48) dest_y = sp_world_max_y(game) - 48;
            if (dest_x < sp_world_min_x(game) + 48) dest_x = sp_world_min_x(game) + 48;
            if (dest_x > sp_world_max_x(game) - 48) dest_x = sp_world_max_x(game) - 48;
            dx = dest_x - sp_fixed_to_int(boss->view.x);
            dy = dest_y - sp_fixed_to_int(boss->view.y);
            if (dx > 3) dx = 3; else if (dx < -3) dx = -3;
            if (dy > 3) dy = 3; else if (dy < -3) dy = -3;
            boss->view.x += sp_fixed_from_int(dx);
            boss->view.y += sp_fixed_from_int(dy);
            boss->view.animation_frame = (uint16_t)(elapsed / 12u);
            boss->view.reserved = (uint16_t)(1u | (boss->bolt_mode ? 0x80u : 0u) | (7u << 8));
            boss->view.sprite_id = 0u;
            --boss->boss_entry_ticks;
            if (boss->boss_entry_ticks == 0u) {
                boss->view.animation_frame = 7u;
                sp_boss_start_attack(game, sp_boss_script[0][0]);
            }
            goto update_boss_projectiles;
        }
        if (boss->hit_flash > 0u) --boss->hit_flash;
        if (!boss->hit_flash) boss->view.flags &= ~(uint32_t)SP_ENTITY_HIT_FLASH;
        /* 本阶段招式放完且血量已到阶段线：转入下一阶段。 */
        if (game->boss_transition == 0u && game->boss_stage < 4u && game->boss_rotation_done &&
            boss->view.hp <= sp_boss_floor(game->boss_stage))
            sp_boss_begin_transition(game, boss, (uint8_t)(game->boss_stage + 1u));
        if (game->boss_transition != 0u) {
            sp_boss_move(game, boss, player, SP_BOSS_MOVE_HOVER);
            sp_boss_pose(game, boss, age);
            if (--game->boss_transition == 0u)
                sp_boss_start_attack(game, game->boss_stage >= 4u ? SP_BOSS_ATTACK_LAST_STAND :
                                     sp_boss_script[game->boss_stage - 1u][0]);
            goto update_boss_projectiles;
        }
        /* 固定地图：玩家贴近北墙时 Boss 绕到玩家下方并转身。光束预警和照射
         * 期间朝向固定，避免判定与画面不一致；无限地图没有北墙，不会触发。 */
        if (game->boss_laser_state == 0u && boss->boss_turn_ticks == 0u) {
            int32_t player_y = sp_fixed_to_int(player->view.y);
            uint8_t previous_facing = boss->bolt_mode;
            if (boss->bolt_mode == 0u &&
                player_y <= sp_world_min_y(game) + SP_BOSS_NORTH_ENTER_Y)
                boss->bolt_mode = 1u;
            else if (boss->bolt_mode == 1u &&
                     player_y >= sp_world_min_y(game) + SP_BOSS_NORTH_EXIT_Y)
                boss->bolt_mode = 0u;
            if (previous_facing != boss->bolt_mode) {
                boss->boss_turn_from_rear = previous_facing;
                boss->boss_turn_ticks = SP_BOSS_TURN_TICKS;
            }
        }
        if (boss->boss_turn_ticks != 0u) {
            /* 8 帧转身动画期间不出招，招式时钟暂停，已有弹体照常飞行。 */
            uint32_t elapsed = (uint32_t)(SP_BOSS_TURN_TICKS - boss->boss_turn_ticks);
            sp_boss_move(game, boss, player, SP_BOSS_MOVE_PATROL);
            boss->view.animation_frame = (uint16_t)(elapsed / 4u);
            boss->view.reserved = (uint16_t)((game->boss_stage > 3u ? 3u : game->boss_stage) |
                (boss->bolt_mode ? 0x80u : 0u) |
                (boss->boss_turn_from_rear ? 0x40u : 0u) | (6u << 8));
            boss->view.sprite_id = 0u;
            --boss->boss_turn_ticks;
            goto update_boss_projectiles;
        }
        sp_boss_move(game, boss, player,
                     sp_boss_run_attack(game, boss, player, game->boss_attack_tick));
        sp_boss_laser_contact(game, boss, player);
        sp_boss_pose(game, boss, age);
        {
            int32_t bx = sp_fixed_to_int(boss->view.x), by = sp_fixed_to_int(boss->view.y);
            int32_t px = sp_fixed_to_int(player->view.x), py = sp_fixed_to_int(player->view.y);
            if ((px - bx <= 29 && bx - px <= 29) && (py - by <= 27 && by - py <= 27))
                sp_hurt_player(game, boss, 12u, 5);
        }
        if (++game->boss_attack_tick >= game->boss_attack_length) sp_boss_next_attack(game);
        if (game->boss_stage < 4u) {
            uint32_t expected = sp_boss_expected_ticks[game->boss_stage - 1u];
            ++game->boss_stage_ticks;
            if (game->boss_stage_ticks > expected &&
                (game->boss_stage_ticks - expected) % SP_BOSS_ARMOR_STEP_TICKS == 0u &&
                game->boss_armor_q8 < SP_BOSS_ARMOR_MAX_Q8)
                game->boss_armor_q8 = (uint16_t)(game->boss_armor_q8 + SP_BOSS_ARMOR_STEP_Q8);
        } else if (game->boss_overload_ticks != 0u && --game->boss_overload_ticks == 0u) {
            /* 最终段超时：核心过载自爆，同样算作击破，但没有时间奖励。 */
            sp_boss_begin_defeat(game, boss);
        }
    }
update_boss_projectiles:
    /* Boss 弹每步推进；判定只取弹心：小玉 5px、大玉 12px，留出擦弹空间。 */
    for (i = 1u; i < game->entity_limit; ++i) {
        if (sp_slot_kind(game, i) != SP_ENTITY_BOSS_BULLET) continue;
        sp_entity_slot *b = &game->entities[i];
        bool large;
        int64_t distance;
        if (!b->alive || b->pending_destroy || b->view.kind != SP_ENTITY_BOSS_BULLET) continue;
        if (b->bullet.motion != 0u) sp_boss_steer_bullet(b, player);
        b->view.x += b->view.vx;
        b->view.y += b->view.vy;
        if (b->lifetime) --b->lifetime;
        if (!b->lifetime || sp_projectile_out_of_world(game, b)) {
            sp_mark_destroy(game, b);
            continue;
        }
        large = (b->view.sprite_id & SP_BOSS_LOOK_LARGE) != 0u;
        distance = sp_distance_squared_pixels(b, player);
        if (distance <= (large ? SP_BOSS_LARGE_HIT_RADIUS2 : SP_BOSS_BULLET_HIT_RADIUS2)) {
            sp_hurt_player(game, b, b->damage, 0);
            sp_mark_destroy(game, b);
            continue;
        }
        if (b->behavior_state == 0u && game->player_invincible == 0u &&
            distance <= (large ? SP_BOSS_LARGE_GRAZE_RADIUS2 : SP_BOSS_BULLET_GRAZE_RADIUS2)) {
            b->behavior_state = 1u;
            sp_award_graze(game);
        }
        ++alive;
    }
    game->boss_bullets_alive = (uint16_t)alive;
}

/* 爆破弹打中 Boss。溅射、集束、等离子和新星原本只经普通敌人网格结算，
 * 打 Boss 时全部落空，实测同等级下爆破路线击破 Boss 要比穿刺慢 3～9 倍。
 * 这里按同样的伤害公式结算到 Boss 身上，并补上爆炸画面。 */
static void sp_blast_boss(sp_game *game, sp_entity_slot *boss, const sp_entity_slot *bolt)
{
    sp_entity_slot *effect = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (effect != NULL) {
        effect->view.x = bolt->view.x;
        effect->view.y = bolt->view.y;
        effect->view.alpha = UINT8_MAX;
        effect->lifetime = 12;
        sp_set_entity_shape(game, effect, 96, 96, 6, SP_SPRITE_BLAST_EXPLOSION);
    }
    sp_damage_enemy(game, boss, (uint16_t)((bolt->damage + 1u) / 2u));
    if (bolt->evolution_branch == 3u)
        sp_damage_enemy(game, boss, (uint16_t)(bolt->damage / 2u + 1u));
    if (bolt->evolution_branch == 4u)
        sp_spawn_plasma(game, boss, (uint16_t)(bolt->damage / 2u + 1u));
    if (game->upgrade_levels[SP_UPGRADE_NOVA_CHAIN - 1u] &&
        (game->last_nova_tick == 0u || game->tick - game->last_nova_tick >= 45u)) {
        game->last_nova_tick = (uint32_t)(game->tick ? game->tick : 1u);
        sp_damage_enemy(game, boss, (uint16_t)(bolt->damage / 2u + 1u));
        sp_spawn_explosion(game, boss);
    }
}

static void sp_update_projectiles_and_collisions(sp_game *game)
{
    uint32_t projectile_index;
    for (projectile_index = 1; projectile_index < game->entity_limit; ++projectile_index) {
        { sp_entity_kind fast = sp_slot_kind(game, projectile_index);
          if (fast != SP_ENTITY_BOLT && fast != SP_ENTITY_DRONE && fast != SP_ENTITY_SHOCKWAVE) continue; }
        sp_entity_slot *weapon = &game->entities[projectile_index];
        sp_entity_slot *enemy;
        if (weapon->alive == 0 || weapon->pending_destroy != 0) continue;
        if (weapon->view.kind == SP_ENTITY_DRONE) {
            sp_update_drone(game, weapon);
            continue;
        }
        if (weapon->view.kind == SP_ENTITY_SHOCKWAVE) {
            sp_update_shockwave(game, weapon);
            continue;
        }
        if (weapon->view.kind != SP_ENTITY_BOLT) continue;
        weapon->view.x += weapon->view.vx;
        weapon->view.y += weapon->view.vy;
        if (weapon->lifetime > 0) --weapon->lifetime;
        if (weapon->lifetime == 0 || sp_projectile_out_of_world(game, weapon)) {
            sp_mark_destroy(game, weapon);
            continue;
        }
        /* Direct core hit test, independent from 32px regular-enemy grid. */
        {
            /* Boss 至多一个，经缓存查找，不再每发子弹扫描全部槽。 */
            sp_entity_slot *boss = sp_find_boss(game);
            if (boss != NULL && (boss->view.flags & SP_ENTITY_DYING) == 0u) {
                if (sp_distance_squared_pixels(weapon, boss) <= INT64_C(900)) {
                    sp_damage_enemy(game, boss, weapon->damage);
                    if (weapon->bolt_mode == SP_BOLT_BLAST) sp_blast_boss(game, boss, weapon);
                    if (weapon->bolt_mode != SP_BOLT_PIERCE || weapon->piercing_hit_count >= 1u)
                        sp_mark_destroy(game, weapon);
                    else {
                        ++weapon->piercing_hit_count;
                        sp_mark_destroy(game, weapon);
                    }
                }
            }
            if (weapon->pending_destroy) continue;
        }
        enemy = weapon->bolt_mode == SP_BOLT_PIERCE ?
                sp_find_piercing_target(game, weapon) :
                sp_grid_find_target(game, weapon, INT64_C(100), true);
        if (enemy != NULL) {
            uint32_t kills_before = game->enemy_kill_events;
            if (weapon->bolt_mode == SP_BOLT_BLAST) {
                /* Splash first, then bounded additional branch effects. */
                sp_blast_at(game, enemy, weapon->damage);
                if (weapon->evolution_branch == 3u)
                    sp_blast_secondary(game, enemy, (uint16_t)(weapon->damage / 2u + 1u),
                                       INT64_C(4096), 3u);
                if (weapon->evolution_branch == 4u)
                    sp_spawn_plasma(game, enemy, (uint16_t)(weapon->damage / 2u + 1u));
            }
            if (weapon->bolt_mode == SP_BOLT_PIERCE) {
                uint8_t i = weapon->piercing_hit_count;
                weapon->piercing_indices[i] = enemy->view.handle.index;
                weapon->piercing_generations[i] = enemy->view.handle.generation;
                ++weapon->piercing_hit_count;
            }
            {
                uint16_t damage = weapon->damage;
                if (weapon->bolt_mode == SP_BOLT_PIERCE && weapon->evolution_branch == 2u &&
                    (enemy->view.flags & SP_ENTITY_SHIELDED) != 0u) {
                    damage = (uint16_t)(damage > UINT16_MAX / 3u ? UINT16_MAX : damage * 3u);
                }
                sp_damage_enemy(game, enemy, damage);
            }
            /* Include primary kills in Nova's trigger, not just splash kills.
             * The same shot can trigger at most one bounded extra ring. */
            if (weapon->bolt_mode == SP_BOLT_BLAST &&
                game->upgrade_levels[SP_UPGRADE_NOVA_CHAIN - 1u] &&
                game->enemy_kill_events != kills_before &&
                (game->last_nova_tick == 0u ||
                 game->tick - game->last_nova_tick >= 45u)) {
                game->last_nova_tick = (uint32_t)(game->tick ? game->tick : 1u);
                sp_blast_secondary(game, enemy, (uint16_t)(weapon->damage / 2u + 1u),
                                   INT64_C(2304), 6u);
                sp_spawn_explosion(game, enemy);
            }
            sp_spawn_attack_impact(game, enemy, SP_SPRITE_BOLT_IMPACT);
            if (weapon->bolt_mode != SP_BOLT_PIERCE || weapon->piercing_hit_count >= (weapon->piercing_capacity ? weapon->piercing_capacity : 3u))
                sp_mark_destroy(game, weapon);
        }
    }
}

/* Finite caps are needed so fully upgraded play can stay in RUNNING and
 * display a permanently full XP bar. No cap changes an upgrade effect until
 * that type has reached its documented final level. Drone/Wave begin at Lv1. */
static uint8_t sp_upgrade_level_cap(uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE: return 10u;
    case SP_UPGRADE_FIRE_RATE: return 6u;       /* 36 -> 12 tick */
    case SP_UPGRADE_BOLT_COUNT: return 2u;      /* 1 -> 3 bolts */
    case SP_UPGRADE_MAX_HP: return 10u;
    case SP_UPGRADE_MOVE_SPEED: return 4u;      /* 2 -> 6 pixels/tick */
    case SP_UPGRADE_PICKUP_RADIUS: return 10u;
    case SP_UPGRADE_DRONE: return 11u;          /* starts at level 1 */
    case SP_UPGRADE_SHOCKWAVE: return 11u;      /* starts at level 1 */
    case SP_UPGRADE_PIERCE: case SP_UPGRADE_BLAST: case SP_UPGRADE_HUNT_DRONE:
    case SP_UPGRADE_RAIL_SPIKE: case SP_UPGRADE_ARMOR_BREAKER:
    case SP_UPGRADE_CLUSTER_BURST: case SP_UPGRADE_PLASMA_FIELD:
    case SP_UPGRADE_RAIL_LANCE: case SP_UPGRADE_NOVA_CHAIN: return 1u;
    default: return 0u;
    }
}

static bool sp_upgrade_available(const sp_game *game, uint16_t id)
{
    if (id < SP_UPGRADE_BOLT_DAMAGE || id > SP_UPGRADE_COUNT ||
        game->upgrade_levels[id - 1u] >= sp_upgrade_level_cap(id)) return false;
    switch (id) {
    case SP_UPGRADE_FIRE_RATE: return game->fire_interval > 12u;
    case SP_UPGRADE_BOLT_COUNT: return game->projectile_count < 3u;
    case SP_UPGRADE_MOVE_SPEED: return game->player_speed < 6u;
    case SP_UPGRADE_BOLT_DAMAGE: return game->bolt_damage <= UINT16_MAX - 2u;
    case SP_UPGRADE_MAX_HP: return game->player_max_hp <= UINT16_MAX - 20u;
    case SP_UPGRADE_PICKUP_RADIUS: return game->pickup_radius <= UINT16_MAX - 24u;
    case SP_UPGRADE_DRONE: return game->drone_damage < UINT16_MAX;
    case SP_UPGRADE_SHOCKWAVE: return game->shockwave_damage < UINT16_MAX;
    case SP_UPGRADE_PIERCE: return game->player_level >= 3u &&
        !game->upgrade_levels[SP_UPGRADE_BLAST - 1u] &&
        !game->upgrade_levels[SP_UPGRADE_PIERCE - 1u] && game->bolt_mode == SP_BOLT_NORMAL;
    case SP_UPGRADE_BLAST: return game->player_level >= 3u &&
        !game->upgrade_levels[SP_UPGRADE_PIERCE - 1u] &&
        !game->upgrade_levels[SP_UPGRADE_BLAST - 1u] && game->bolt_mode == SP_BOLT_NORMAL;
    case SP_UPGRADE_HUNT_DRONE: return game->player_level >= 4u && game->drone_mode == SP_DRONE_ORBIT;
    case SP_UPGRADE_RAIL_SPIKE: case SP_UPGRADE_ARMOR_BREAKER:
        return game->player_level >= 6u && game->bolt_mode == SP_BOLT_PIERCE &&
               game->evolution_stage == 1u;
    case SP_UPGRADE_CLUSTER_BURST: case SP_UPGRADE_PLASMA_FIELD:
        return game->player_level >= 6u && game->bolt_mode == SP_BOLT_BLAST &&
               game->evolution_stage == 1u;
    case SP_UPGRADE_RAIL_LANCE: return game->player_level >= 10u &&
        game->bolt_mode == SP_BOLT_PIERCE && game->evolution_stage == 2u;
    case SP_UPGRADE_NOVA_CHAIN: return game->player_level >= 10u &&
        game->bolt_mode == SP_BOLT_BLAST && game->evolution_stage == 2u;
    default: return false;
    }
}

static bool sp_all_upgrades_maxed(const sp_game *game)
{
    uint16_t id;
    for (id = 1u; id <= SP_UPGRADE_COUNT; ++id) {
        if (sp_upgrade_available(game, id)) return false;
    }
    return true;
}

static void sp_sync_maxed_xp(sp_game *game)
{
    if (!game->demo_active && sp_all_upgrades_maxed(game))
        game->experience = game->experience_to_next;
}

static void sp_prepare_upgrade_options(sp_game *game)
{
    uint32_t used = 0u;
    uint16_t count = 0u;
    uint16_t available_count = 0u;
    uint16_t id;
    for (id = 1u; id <= SP_UPGRADE_COUNT; ++id)
        if (sp_upgrade_available(game, id)) ++available_count;
    game->upgrade_count = 0u;
    game->selected_upgrade = 0u;
    if (available_count == 0u) {
        sp_sync_maxed_xp(game);
        return; /* remain RUNNING; no empty upgrade selection */
    }
    /* Keep the historical level-2 Drone + Wave offer where still eligible. */
    if (game->player_level == 2u) {
        const uint16_t priority[2] = {SP_UPGRADE_DRONE, SP_UPGRADE_SHOCKWAVE};
        uint16_t i;
        for (i = 0; i < 2u; ++i) {
            id = priority[i];
            if (!sp_upgrade_available(game, id)) continue;
            used |= (uint16_t)(1u << (id - 1u));
            game->upgrade_options[count].id = id;
            game->upgrade_options[count].level_before = game->upgrade_levels[id - 1u];
            game->upgrade_options[count].level_after = (uint8_t)(game->upgrade_levels[id - 1u] + 1u);
            game->upgrade_options[count].magnitude = id == SP_UPGRADE_DRONE ?
                (uint16_t)(game->drone_damage + 1u) :
                (uint16_t)(game->shockwave_interval > SP_BURST_MIN_COOLDOWN_TICKS ?
                    game->shockwave_interval - SP_BURST_COOLDOWN_UPGRADE_TICKS : SP_BURST_MIN_COOLDOWN_TICKS);
            ++count;
        }
    }
    /* Guaranteed milestones. Still three optional cards, never forced.
     * Lv3 routes; Lv4 hunter; Lv5 routes are offered again as insurance;
     * Lv6 second-stage branches; Lv10 ultimate. */
    if (game->player_level == 3u || game->player_level == 5u ||
        game->player_level == 6u || game->player_level == 10u ||
        game->player_level == 4u) {
        const uint16_t milestone[] = {
            SP_UPGRADE_PIERCE, SP_UPGRADE_BLAST, SP_UPGRADE_HUNT_DRONE,
            SP_UPGRADE_RAIL_SPIKE, SP_UPGRADE_ARMOR_BREAKER,
            SP_UPGRADE_CLUSTER_BURST, SP_UPGRADE_PLASMA_FIELD,
            SP_UPGRADE_RAIL_LANCE, SP_UPGRADE_NOVA_CHAIN
        };
        size_t i;
        for (i = 0u; i < sizeof(milestone)/sizeof(milestone[0]) &&
             count < SP_GAME_UPGRADE_CHOICES; ++i) {
            id = milestone[i];
            if (game->player_level == 4u && id != SP_UPGRADE_HUNT_DRONE) continue;
            if (game->player_level == 10u && id < SP_UPGRADE_RAIL_LANCE) continue;
            if (!sp_upgrade_available(game, id)) continue;
            used |= UINT32_C(1) << (id - 1u);
            game->upgrade_options[count].id = id;
            game->upgrade_options[count].level_before = 0u;
            game->upgrade_options[count].level_after = 1u;
            game->upgrade_options[count].magnitude = 1u;
            ++count;
        }
    }
    /* Filter fully upgraded types BEFORE drawing. Never retry forever when
     * fewer than three choices remain; draw only from eligible types. */
    while (count < SP_GAME_UPGRADE_CHOICES && count < available_count) {
        uint32_t bit;
        uint8_t before;
        id = (uint16_t)(1u + sp_rng_next(&game->gameplay_rng) % (game->player_level < 3u ? 8u : SP_UPGRADE_COUNT));
        bit = UINT32_C(1) << (id - 1u);
        if ((used & bit) != 0u || !sp_upgrade_available(game, id)) continue;
        used |= bit;
        before = game->upgrade_levels[id - 1u];
        game->upgrade_options[count].id = id;
        game->upgrade_options[count].level_before = before;
        game->upgrade_options[count].level_after = (uint8_t)(before + 1u);
        game->upgrade_options[count].magnitude =
            id == SP_UPGRADE_FIRE_RATE ?
                (uint16_t)(game->fire_interval > 12u ? game->fire_interval - 4u : 12u) :
            id == SP_UPGRADE_MAX_HP ? (uint16_t)(game->player_max_hp + 20u) :
            id == SP_UPGRADE_DRONE ? (uint16_t)(game->drone_damage + 1u) :
            id == SP_UPGRADE_SHOCKWAVE ? (uint16_t)(game->shockwave_interval > SP_BURST_MIN_COOLDOWN_TICKS ?
                game->shockwave_interval - SP_BURST_COOLDOWN_UPGRADE_TICKS : SP_BURST_MIN_COOLDOWN_TICKS) :
            (uint16_t)(before + 1u);
        ++count;
    }
    game->upgrade_count = (uint8_t)count;
    game->phase = SP_GAME_PHASE_UPGRADE;
}

static void sp_collect_pickups(sp_game *game)
{
    uint32_t index;
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    int64_t radius_squared = INT64_C(14) * INT64_C(14);
    int64_t attract_radius = game->pickup_radius;
    int64_t attract_squared = attract_radius * attract_radius;
    for (index = 1; index < game->entity_limit; ++index) {
        if (sp_slot_kind(game, index) != SP_ENTITY_XP_ORB) continue;
        sp_entity_slot *pickup = &game->entities[index];
        int64_t distance;
        if (pickup->alive == 0 || pickup->pending_destroy != 0 ||
            pickup->view.kind != SP_ENTITY_XP_ORB) continue;
        distance = sp_distance_squared_pixels(player, pickup);
        if (distance <= attract_squared && distance > radius_squared) {
            sp_normalized_velocity(pickup, player, 3,
                                   &pickup->view.vx, &pickup->view.vy);
            pickup->view.x += pickup->view.vx;
            pickup->view.y += pickup->view.vy;
            distance = sp_distance_squared_pixels(player, pickup);
        }
        if (distance <= radius_squared) {
            if (!game->demo_active && !sp_all_upgrades_maxed(game))
                game->experience += pickup->damage;
            sp_mark_destroy(game, pickup);
        }
    }
    if (game->demo_active) return; /* Demo never earns XP or triggers level-up. */
    if (sp_all_upgrades_maxed(game)) {
        sp_sync_maxed_xp(game);
        return;
    }
    if (game->experience >= game->experience_to_next) {
        game->experience -= game->experience_to_next;
        ++game->player_level;
        game->experience_to_next = 4u + (uint32_t)game->player_level * 3u;
        sp_prepare_upgrade_options(game);
    }
}

static void sp_update_effects(sp_game *game)
{
    uint32_t index;
    for (index = 1; index < game->entity_limit; ++index) {
        if (sp_slot_kind(game, index) != SP_ENTITY_EXPLOSION) continue;
        sp_entity_slot *slot = &game->entities[index];
        if (slot->alive != 0 && slot->pending_destroy == 0 &&
            slot->view.kind == SP_ENTITY_EXPLOSION) {
            if (slot->view.sprite_id == SP_SPRITE_PLASMA_FIELD &&
                slot->lifetime > 0u && slot->lifetime % 15u == 0u) {
                sp_blast_secondary(game, slot, slot->damage, INT64_C(1024), 8u);
                if (game->boss_mode) {
                    /* Boss 不在敌人网格里，等离子场单独判定 48px 内的 Boss。 */
                    sp_entity_slot *boss = sp_find_boss(game);
                    if (boss && sp_distance_squared_pixels(slot, boss) <= INT64_C(2304))
                        sp_damage_enemy(game, boss, slot->damage);
                }
            }
            if (slot->lifetime > 0) --slot->lifetime;
            if (slot->view.sprite_id == SP_SPRITE_KILL_10 ||
                slot->view.sprite_id == SP_SPRITE_KILL_30) {
                slot->view.animation_frame = (uint16_t)(36u - slot->lifetime);
            } else if (slot->view.sprite_id == SP_SPRITE_BOSS_SPARK) {
                /* 消弹火花：8 帧爆散，边播边上飘。 */
                slot->view.x += slot->view.vx;
                slot->view.y += slot->view.vy;
                slot->view.animation_frame = (uint16_t)((16u - slot->lifetime) / 2u);
                if (slot->view.animation_frame > 7u) slot->view.animation_frame = 7u;
            } else if (slot->view.sprite_id == SP_SPRITE_PLASMA_FIELD) {
                slot->view.animation_frame = (uint16_t)(((60u - slot->lifetime) / 5u) % 6u);
            } else {
                /* Impact and stealth-FX sprites use six frames over 12 ticks; kill explosion lasts 14. */
                uint32_t age = (uint32_t)game->tick - slot->spawn_tick;
                slot->view.animation_frame = (uint16_t)(age / 2u);
                if (slot->view.animation_frame > 5u) slot->view.animation_frame = 5u;
            }
            if (slot->lifetime == 0) sp_mark_destroy(game, slot);
        }
    }
}

void sp_game_config_default(sp_game_config *out_config)
{
    if (out_config == NULL) return;
    memset(out_config, 0, sizeof(*out_config));
    out_config->schema_version = SP_GAME_SCHEMA_VERSION;
    out_config->gameplay_seed = UINT32_C(0x12345678);
    out_config->visual_seed = UINT32_C(0x87654321);
    out_config->run_ticks = SP_DEFAULT_RUN_TICKS;
    /* Keep historical default replay world unchanged. PC V1 explicitly selects
     * 1024x768; legacy hashes and smaller hardware builds stay comparable. */
    out_config->world_width = SP_GAME_LEGACY_WORLD_WIDTH;
    out_config->world_height = SP_GAME_LEGACY_WORLD_HEIGHT;
    out_config->max_enemies = (uint16_t)SP_GAME_MAX_ENEMIES;
    out_config->max_projectiles = (uint16_t)SP_GAME_MAX_PROJECTILES;
    out_config->max_pickups = (uint16_t)SP_GAME_MAX_PICKUPS;
    out_config->max_effects = (uint16_t)SP_GAME_MAX_EFFECTS;
}

size_t sp_game_storage_size(void)
{
    return sizeof(sp_game);
}

size_t sp_game_storage_alignment(void)
{
    return alignof(sp_game);
}

static int sp_validate_config(const sp_game_config *config)
{
    return config != NULL &&
           config->schema_version == SP_GAME_SCHEMA_VERSION &&
           config->world_width > 0 && config->world_width <= SP_GAME_WORLD_WIDTH &&
           config->world_height > 0 && config->world_height <= SP_GAME_WORLD_HEIGHT &&
           config->run_ticks > 0 &&
           config->max_enemies <= SP_GAME_MAX_ENEMIES &&
           config->max_projectiles <= SP_GAME_MAX_PROJECTILES &&
           config->max_pickups <= SP_GAME_MAX_PICKUPS &&
           config->max_effects <= SP_GAME_MAX_EFFECTS &&
           config->infinite_map <= 1u;
}

sp_game_status sp_game_init(void *storage, size_t storage_size,
                            const sp_game_config *config, sp_game **out_game)
{
    sp_game_config normalized;
    sp_game *game;
    uint32_t index;
    if (storage == NULL || out_game == NULL || config == NULL) {
        return SP_GAME_INVALID_ARGUMENT;
    }
    normalized = *config;
    if (normalized.run_ticks == 0) normalized.run_ticks = SP_DEFAULT_RUN_TICKS;
    if (normalized.max_enemies == 0) normalized.max_enemies = (uint16_t)SP_GAME_MAX_ENEMIES;
    if (normalized.max_projectiles == 0) normalized.max_projectiles = (uint16_t)SP_GAME_MAX_PROJECTILES;
    if (normalized.max_pickups == 0) normalized.max_pickups = (uint16_t)SP_GAME_MAX_PICKUPS;
    if (normalized.max_effects == 0) normalized.max_effects = (uint16_t)SP_GAME_MAX_EFFECTS;
    if (!sp_validate_config(&normalized)) return SP_GAME_BAD_CONFIG;
    if (storage_size < sizeof(sp_game)) return SP_GAME_STORAGE_TOO_SMALL;
    if (((uintptr_t)storage % alignof(sp_game)) != 0) return SP_GAME_STORAGE_MISALIGNED;
    game = (sp_game *)storage;
    memset(game, 0, sizeof(*game));
    game->config = normalized;
    sp_grid_clear(game);
    game->phase = SP_GAME_PHASE_TITLE;
    game->paused_from = SP_GAME_PHASE_RUNNING;
    game->remaining_ticks = normalized.run_ticks;
    game->gameplay_rng = normalized.gameplay_seed;
    game->visual_rng = normalized.visual_seed;
    game->experience_to_next = 4;
    game->generation_epoch = 1;
    for (index = 0; index < SP_GAME_MAX_ENTITIES; ++index) {
        game->entities[index].generation = 1;
    }
    sp_refresh_hash(game);
    *out_game = game;
    return SP_GAME_OK;
}

void sp_game_reset(sp_game *game)
{
    sp_game_config config;
    uint32_t index;
    uint16_t generation_epoch;
    if (game == NULL) return;
    config = game->config;
    generation_epoch = (uint16_t)(game->generation_epoch + 1u);
    if (generation_epoch == 0) generation_epoch = 1;
    memset(game, 0, sizeof(*game));
    game->config = config;
    sp_grid_clear(game);
    game->phase = SP_GAME_PHASE_TITLE;
    game->paused_from = SP_GAME_PHASE_RUNNING;
    game->remaining_ticks = config.run_ticks;
    game->gameplay_rng = config.gameplay_seed;
    game->visual_rng = config.visual_seed;
    game->experience_to_next = 4;
    game->generation_epoch = generation_epoch;
    for (index = 0; index < SP_GAME_MAX_ENTITIES; ++index) {
        game->entities[index].generation = generation_epoch;
    }
    sp_refresh_hash(game);
}

#ifdef SP_SLOT_STATE_CHECK
/* 调试构建：核对槽状态字节与实体槽一致，以及 entity_limit 之后没有存活槽。 */
static void sp_check_slot_state(const sp_game *game)
{
    uint32_t i;
    for (i = 0; i < SP_GAME_MAX_ENTITIES; ++i) {
        const sp_entity_slot *slot = &game->entities[i];
        uint8_t expect = slot->alive ? (uint8_t)((uint8_t)slot->view.kind |
                         (slot->pending_destroy ? SP_SLOT_PENDING : 0u)) : 0u;
        if (game->slot_state[i] != expect || (slot->alive && i >= game->entity_limit) ||
            (slot->alive && game->slot_layer[i] != slot->view.layer)) abort();
    }
}
#endif

sp_game_status sp_game_update(sp_game *game, const sp_input *input)
{
    if (game == NULL || input == NULL) return SP_GAME_INVALID_ARGUMENT;
    game->feedback_events = 0;
    if (((input->held | input->pressed | input->released) & ~SP_KNOWN_INPUT_MASK) != 0) {
        return SP_GAME_BAD_INPUT;
    }
    if (game->phase == SP_GAME_PHASE_TITLE) {
        if ((input->pressed & SP_INPUT_CONFIRM) != 0) {
            sp_begin_run(game);
            game->feedback_events = SP_FEEDBACK_CONFIRM;
        }
        return SP_GAME_OK;
    }
    if (game->phase == SP_GAME_PHASE_SETTLEMENT) {
        if ((input->pressed & SP_INPUT_RESTART) != 0) {
            sp_game_reset(game);
            game->feedback_events = SP_FEEDBACK_CONFIRM;
        }
        return SP_GAME_OK;
    }
    if (game->phase == SP_GAME_PHASE_PAUSED) {
        if ((input->pressed & (SP_INPUT_PAUSE | SP_INPUT_CANCEL)) != 0) {
            game->phase = game->paused_from;
            game->feedback_events = SP_FEEDBACK_CONFIRM;
            sp_refresh_hash(game);
        }
        return SP_GAME_OK;
    }
    if (game->phase == SP_GAME_PHASE_UPGRADE) {
        if ((input->pressed & SP_INPUT_MOVE_LEFT) != 0) {
            game->selected_upgrade = game->selected_upgrade == 0 ?
                (uint8_t)(game->upgrade_count - 1u) :
                (uint8_t)(game->selected_upgrade - 1u);
        }
        if ((input->pressed & SP_INPUT_MOVE_RIGHT) != 0) {
            game->selected_upgrade = (uint8_t)((game->selected_upgrade + 1u) %
                                                game->upgrade_count);
        }
        if ((input->pressed & SP_INPUT_CONFIRM) != 0) {
            sp_game_status selected = sp_game_select_upgrade(game, game->selected_upgrade);
            if (selected == SP_GAME_OK) game->feedback_events = SP_FEEDBACK_CONFIRM;
            return selected;
        }
        sp_refresh_hash(game);
        return SP_GAME_OK;
    }
    if ((input->pressed & SP_INPUT_PAUSE) != 0) {
        game->paused_from = game->phase;
        game->phase = SP_GAME_PHASE_PAUSED;
        game->feedback_events = SP_FEEDBACK_CONFIRM;
        sp_refresh_hash(game);
        return SP_GAME_OK;
    }

    /* Ghost demo does not end from the normal five-minute run timer. */
    if (game->remaining_ticks > 0 && game->demo_ghost_mode == 0) --game->remaining_ticks;
    if (game->graze_flash > 0u) --game->graze_flash;
    if (game->laser_graze_cooldown > 0u) --game->laser_graze_cooldown;
    /* The five-minute survivor timer now leads into AEGIS-Ω, not directly
     * into settlement. Explicit 'boss mode on' still permits early debugging.
     * Once the encounter starts, no ordinary enemies may spawn again. */
    if (!game->boss_mode && !game->boss_victory && game->remaining_ticks == 0u &&
        game->demo_ghost_mode == 0u)
        (void)sp_game_debug_boss_spawn(game);
    if (game->boss_mode && !game->boss_victory && game->remaining_ticks != 0u &&
        game->remaining_ticks <= 90u * SP_GAME_TICK_HZ &&
        sp_count_group(game, SP_ENTITY_BOSS) == 0u)
        (void)sp_game_debug_boss_spawn(game);
    /* 演示模式的敌人数只由补怪维持在目标值，不叠加自然刷怪。 */
    if (!game->boss_mode && !game->demo_active && (game->tick % sp_spawn_interval(game)) == 0)
        sp_spawn_enemy(game);
    sp_update_player(game, input);
    sp_infinite_rebase(game);
    sp_infinite_cull_distant(game);
    if (game->fire_cooldown > 0) --game->fire_cooldown;
    if (game->fire_cooldown == 0) {
        sp_fire_bolt(game);
        game->fire_cooldown = game->weapon_boost && game->fire_interval > 10u ?
                              (uint16_t)(game->fire_interval / 2u) : game->fire_interval;
    }
    if (game->shockwave_cooldown > 0) --game->shockwave_cooldown;
    /* Never auto-cast. Must press SPACE after cooldown reaches zero. */
    if ((input->pressed & SP_INPUT_BURST) != 0 && game->shockwave_cooldown == 0 &&
        sp_spawn_shockwave(game)) {
        game->shockwave_cooldown = game->shockwave_interval;
        game->feedback_events |= SP_FEEDBACK_BURST;
    }
    sp_grid_rebuild_enemies(game);
    sp_update_enemies(game);
    sp_update_boss(game);
    sp_update_projectiles_and_collisions(game);
    sp_regenerate_player(game);
    sp_collect_pickups(game);
    sp_update_effects(game);
    ++game->tick;
    if (game->player_hp == 0 || (game->remaining_ticks == 0u && !game->boss_mode)) {
        game->phase = SP_GAME_PHASE_SETTLEMENT;
    }
    if (game->phase == SP_GAME_PHASE_SETTLEMENT) {
        game->feedback_events |= game->player_hp == 0 ? SP_FEEDBACK_DEFEAT : SP_FEEDBACK_VICTORY;
    }
    sp_flush_destroyed(game);
    if (game->demo_active && !game->boss_mode) {
        uint32_t i;
        uint16_t alive = 0;
        /* slot_state 已区分存活/待销毁与类型，计数不读实体槽。 */
        for (i = 0; i < game->entity_limit; ++i)
            if (sp_is_enemy_kind(sp_slot_kind(game, i))) ++alive;
        if (alive < game->demo_target) {
            uint16_t needed = (uint16_t)(game->demo_target - alive);
            if (needed > 12) needed = 12; /* no huge single-tick stalls */
            while (needed > 0) {
                uint16_t added = 0;
                uint32_t random = sp_rng_next(&game->gameplay_rng);
                sp_entity_kind kind = (random % 100u) < 42u ? SP_ENTITY_CHASER :
                                      (random % 100u) < 67u ? SP_ENTITY_SPRINTER :
                                      (random % 100u) < 84u ? SP_ENTITY_ARMORED : SP_ENTITY_STEALTH;
                /* Publish the complete tick's hash once below. No consumer
                 * observes intermediate refill states inside this update. */
                (void)sp_debug_spawn_enemies(game, kind, 1, &added);
                if (added == 0) break;
                --needed;
            }
        }
        if ((game->tick % (10u * SP_GAME_TICK_HZ)) == 0u) {
            uint16_t wave_count = 6u + (uint16_t)((sp_rng_next(&game->gameplay_rng) >> 3) % 5u);
            uint16_t added = 0;
            (void)sp_debug_spawn_enemies(game, SP_ENTITY_STEALTH, wave_count, &added);
        }
    }
    sp_refresh_hash(game);
#ifdef SP_SLOT_STATE_CHECK
    sp_check_slot_state(game);
#endif
    return SP_GAME_OK;
}

sp_game_phase sp_game_get_phase(const sp_game *game)
{
    return game->phase;
}

uint8_t sp_game_get_feedback(const sp_game *game)
{
    return game->feedback_events;
}

uint16_t sp_game_get_enemy_limit(const sp_game *game)
{
    return game ? game->config.max_enemies : 0;
}

sp_game_status sp_game_get_snapshot(const sp_game *game,
                                    sp_game_snapshot *out_snapshot)
{
    uint32_t index;
    if (game == NULL || out_snapshot == NULL) return SP_GAME_INVALID_ARGUMENT;
    memset(out_snapshot, 0, sizeof(*out_snapshot));
    out_snapshot->tick = game->tick;
    out_snapshot->phase = game->phase;
    out_snapshot->selected_upgrade = game->selected_upgrade;
    out_snapshot->upgrade_count = game->upgrade_count;
    out_snapshot->player_level = game->player_level;
    out_snapshot->score = game->score;
    out_snapshot->experience = game->experience;
    out_snapshot->experience_to_next = game->experience_to_next;
    out_snapshot->graze_count = game->graze_count;
    out_snapshot->dash_fx_ticks = game->dash_fx_ticks;
    out_snapshot->dash_fx_dir = game->dash_fx_dir;
    out_snapshot->dash_fx_from_x = game->dash_fx_from_x;
    out_snapshot->dash_fx_from_y = game->dash_fx_from_y;
    out_snapshot->dash_fx_to_x = game->dash_fx_to_x;
    out_snapshot->dash_fx_to_y = game->dash_fx_to_y;
    out_snapshot->player_blood_ticks = game->player_blood_ticks;
    out_snapshot->player_hp = game->player_hp;
    out_snapshot->player_max_hp = game->player_max_hp;
    out_snapshot->remaining_ticks = game->remaining_ticks;
    out_snapshot->state_hash = game->state_hash;
    out_snapshot->enemy_hit_events = game->enemy_hit_events;
    out_snapshot->enemy_kill_events = game->enemy_kill_events;
    out_snapshot->burst_cooldown = game->shockwave_cooldown;
    out_snapshot->burst_cooldown_total = game->shockwave_interval;
    out_snapshot->demo_ghost_mode = game->demo_ghost_mode;
    out_snapshot->demo_active = game->demo_active;
    out_snapshot->demo_target = game->demo_target;
    out_snapshot->bolt_mode = game->bolt_mode;
    out_snapshot->drone_mode = game->drone_mode;
    out_snapshot->weapon_boost = game->weapon_boost;
    out_snapshot->evolution_stage = game->evolution_stage;
    out_snapshot->evolution_branch = game->evolution_branch;
    out_snapshot->boss_mode = game->boss_mode;
    out_snapshot->boss_victory = game->boss_victory;
    out_snapshot->boss_cancel_events = game->boss_cancel_events;
    out_snapshot->boss_shield_hits = game->boss_shield_hits;
    /* 计数只看槽状态字节里的类型，不读实体槽；只有 Boss 需要读槽内字段。 */
    for (index = 0; index < game->entity_limit; ++index) {
        sp_entity_kind kind = sp_slot_kind(game, index);
        if (kind == SP_ENTITY_NONE) continue;
        ++out_snapshot->active_entities;
        if (kind >= SP_ENTITY_CHASER && sp_is_enemy_kind(kind))
            ++out_snapshot->active_enemies;
        if (kind >= SP_ENTITY_BOLT && kind <= SP_ENTITY_SHOCKWAVE)
            ++out_snapshot->active_projectiles;
        if (kind == SP_ENTITY_XP_ORB || kind == SP_ENTITY_HEALTH)
            ++out_snapshot->active_pickups;
        if (kind == SP_ENTITY_EXPLOSION || kind == SP_ENTITY_SHIELD)
            ++out_snapshot->active_effects;
        if (kind == SP_ENTITY_BOSS) {
            const sp_entity_slot *b = &game->entities[index];
            out_snapshot->boss_phase = game->boss_stage;
            out_snapshot->boss_arena_x = game->boss_arena_x;
            out_snapshot->boss_arena_y = game->boss_arena_y;
            out_snapshot->boss_hp = b->view.hp;
            out_snapshot->boss_max_hp = b->view.max_hp;
            out_snapshot->boss_transition_ticks = (uint8_t)game->boss_transition;
            out_snapshot->boss_entry_ticks = b->boss_entry_ticks;
            out_snapshot->boss_shielded = game->boss_shielded;
            out_snapshot->boss_armor_q8 = game->boss_armor_q8;
            out_snapshot->boss_death_ticks = game->boss_death_ticks;
            out_snapshot->boss_overload_ticks = game->boss_overload_ticks;
            /* 入场、转身、转场和死亡演出期间没有招式；画面与船体动作一致。 */
            /* 转身最后一步计时已归零但船体仍停在转身帧（动作行 6/7），按演出处理。 */
            if ((b->view.flags & SP_ENTITY_DYING) == 0u && game->boss_transition == 0u &&
                b->boss_entry_ticks == 0u && b->boss_turn_ticks == 0u &&
                (b->view.reserved >> 8) < 6u) {
                out_snapshot->boss_attack = game->boss_attack;
                out_snapshot->boss_attack_ticks = game->boss_attack_tick;
                out_snapshot->boss_attack_length = game->boss_attack_length;
                out_snapshot->boss_weakpoint = game->boss_attack == SP_BOSS_ATTACK_CORE;
                out_snapshot->boss_laser_mode = game->boss_laser_mode;
                out_snapshot->boss_laser_state = game->boss_laser_state;
                out_snapshot->boss_laser_dx[0] = game->boss_laser_dx[0];
                out_snapshot->boss_laser_dx[1] = game->boss_laser_dx[1];
            }
        } else if (kind == SP_ENTITY_BOSS_BULLET) {
            ++out_snapshot->boss_bullet_count;
        }
    }
    return SP_GAME_OK;
}

sp_game_status sp_game_visit_entities(const sp_game *game,
                                      sp_entity_visitor visitor, void *user)
{
    uint32_t index;
    if (game == NULL || visitor == NULL) return SP_GAME_INVALID_ARGUMENT;
    for (index = 0; index < game->entity_limit; ++index) {
        if (sp_slot_kind(game, index) == SP_ENTITY_NONE) continue;
        const sp_entity_slot *slot = &game->entities[index];
        if (slot->alive != 0 && slot->pending_destroy == 0 &&
            (slot->view.flags & SP_ENTITY_HIDDEN) == 0 &&
            !visitor(&slot->view, user)) {
            break;
        }
    }
    return SP_GAME_OK;
}

/* 按 (图层 0..7 升序, 槽号升序) 访问，图层 >= 8 的实体不访问。排序只读紧凑的
 * slot_state/slot_layer 字节（计数排序），每个实体槽只在调用 visitor 时读一次。 */
sp_game_status sp_game_visit_entities_by_layer(const sp_game *game,
                                               sp_entity_visitor visitor, void *user)
{
    static uint16_t order[SP_GAME_MAX_ENTITIES];
    uint16_t start[9] = {0};
    uint32_t index, n;
    if (game == NULL || visitor == NULL) return SP_GAME_INVALID_ARGUMENT;
    for (index = 0; index < game->entity_limit; ++index)
        if (sp_slot_kind(game, index) != SP_ENTITY_NONE && game->slot_layer[index] < 8u)
            ++start[game->slot_layer[index] + 1u];
    for (n = 1; n < 9u; ++n) start[n] = (uint16_t)(start[n] + start[n - 1u]);
    for (index = 0; index < game->entity_limit; ++index)
        if (sp_slot_kind(game, index) != SP_ENTITY_NONE && game->slot_layer[index] < 8u)
            order[start[game->slot_layer[index]]++] = (uint16_t)index;
    /* 此时 start[l] 为第 l 层末尾，start[7] 即总数。 */
    for (n = 0; n < start[7]; ++n) {
        const sp_entity_slot *slot = &game->entities[order[n]];
        if ((slot->view.flags & SP_ENTITY_HIDDEN) == 0 && !visitor(&slot->view, user)) break;
    }
    return SP_GAME_OK;
}

sp_game_status sp_game_get_upgrade_options(const sp_game *game,
                                            sp_upgrade_option *out_options,
                                            size_t capacity, size_t *out_count)
{
    if (game == NULL || out_count == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_UPGRADE) return SP_GAME_WRONG_PHASE;
    *out_count = game->upgrade_count;
    if (capacity == 0) return SP_GAME_OK;
    if (out_options == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (capacity < game->upgrade_count) return SP_GAME_CAPACITY;
    memcpy(out_options, game->upgrade_options,
           game->upgrade_count * sizeof(*out_options));
    return SP_GAME_OK;
}

/* The same upgrade effects are shared by normal three-choice leveling and
 * developer console leveling, preventing their gameplay numbers from drifting.
 * Saturated effects return false, so debug upgrades can stop at the real cap. */
static bool sp_apply_upgrade_effect(sp_game *game, uint16_t id)
{
    switch (id) {
    case SP_UPGRADE_BOLT_DAMAGE:
        game->bolt_damage = (uint16_t)(game->bolt_damage + 2u);
        return true;
    case SP_UPGRADE_FIRE_RATE:
        if (game->fire_interval <= 12u) return false;
        game->fire_interval = (uint16_t)(game->fire_interval - 4u);
        return true;
    case SP_UPGRADE_BOLT_COUNT:
        if (game->projectile_count >= 3u) return false;
        ++game->projectile_count;
        return true;
    case SP_UPGRADE_MAX_HP:
        game->player_max_hp = (uint16_t)(game->player_max_hp + 20u);
        game->player_hp = game->player_max_hp;
        game->player_regen_fraction = 0;
        game->entities[SP_PLAYER_SLOT].view.hp = game->player_hp;
        game->entities[SP_PLAYER_SLOT].view.max_hp = game->player_max_hp;
        return true;
    case SP_UPGRADE_MOVE_SPEED:
        if (game->player_speed >= 6u) return false;
        ++game->player_speed;
        return true;
    case SP_UPGRADE_PICKUP_RADIUS:
        game->pickup_radius = (uint16_t)(game->pickup_radius + 24u);
        return true;
    case SP_UPGRADE_DRONE:
        game->drone_damage = (uint16_t)(game->drone_damage + 1u);
        return true;
    case SP_UPGRADE_PIERCE:
        if (game->bolt_mode != SP_BOLT_NORMAL) return false;
        game->bolt_mode = SP_BOLT_PIERCE; game->evolution_stage = 1u;
        return true;
    case SP_UPGRADE_BLAST:
        if (game->bolt_mode != SP_BOLT_NORMAL) return false;
        game->bolt_mode = SP_BOLT_BLAST; game->evolution_stage = 1u;
        return true;
    case SP_UPGRADE_HUNT_DRONE:
        game->drone_mode = SP_DRONE_HUNT;
        return true;
    case SP_UPGRADE_RAIL_SPIKE:
        game->evolution_stage = 2u; game->evolution_branch = 1u; return true;
    case SP_UPGRADE_ARMOR_BREAKER:
        game->evolution_stage = 2u; game->evolution_branch = 2u; return true;
    case SP_UPGRADE_CLUSTER_BURST:
        game->evolution_stage = 2u; game->evolution_branch = 3u; return true;
    case SP_UPGRADE_PLASMA_FIELD:
        game->evolution_stage = 2u; game->evolution_branch = 4u; return true;
    case SP_UPGRADE_RAIL_LANCE: case SP_UPGRADE_NOVA_CHAIN:
        game->evolution_stage = 3u; return true;
    case SP_UPGRADE_SHOCKWAVE:
        game->shockwave_damage = (uint16_t)(game->shockwave_damage + 2u);
        /* Shockwave radius stays unchanged. Only damage/recharge improve. */
        if (game->shockwave_interval > SP_BURST_MIN_COOLDOWN_TICKS)
            game->shockwave_interval = (uint16_t)(game->shockwave_interval - SP_BURST_COOLDOWN_UPGRADE_TICKS);
        if (game->shockwave_cooldown > game->shockwave_interval)
            game->shockwave_cooldown = game->shockwave_interval;
        return true;
    default:
        return false;
    }
}

sp_game_status sp_game_debug_get_upgrade_stats(const sp_game *game,
                                                sp_game_debug_upgrade_stats *out_stats)
{
    if (game == NULL || out_stats == NULL) return SP_GAME_INVALID_ARGUMENT;
    memset(out_stats, 0, sizeof(*out_stats));
    memcpy(out_stats->levels, game->upgrade_levels, sizeof(out_stats->levels));
    out_stats->bolt_damage = game->bolt_damage;
    out_stats->fire_interval = game->fire_interval;
    out_stats->projectile_count = game->projectile_count;
    out_stats->player_hp = game->player_hp;
    out_stats->player_max_hp = game->player_max_hp;
    out_stats->player_speed = game->player_speed;
    out_stats->pickup_radius = game->pickup_radius;
    out_stats->drone_damage = game->drone_damage;
    out_stats->shockwave_damage = game->shockwave_damage;
    out_stats->shockwave_interval = game->shockwave_interval;
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_upgrade(sp_game *game, sp_upgrade_id id,
                                     uint8_t requested, uint8_t *out_applied)
{
    uint8_t applied = 0;
    if (out_applied != NULL) *out_applied = 0;
    if (game == NULL || out_applied == NULL || requested == 0 || requested > 20u ||
        (int)id < (int)SP_UPGRADE_BOLT_DAMAGE || (int)id > (int)SP_UPGRADE_SHOCKWAVE)
        return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    while (applied < requested && sp_upgrade_available(game, (uint16_t)id)) {
        if (!sp_apply_upgrade_effect(game, (uint16_t)id)) break;
        ++game->upgrade_levels[id - 1u];
        ++applied;
    }
    *out_applied = applied;
    if (applied != 0) {
        sp_sync_maxed_xp(game);
        sp_refresh_hash(game);
    }
    return applied == requested ? SP_GAME_OK : SP_GAME_CAPACITY;
}

/* Console evolution actions bypass only the level milestones; they retain
 * the same combat effects and mutually exclusive branching as normal play. */
static bool sp_debug_evolve_one(sp_game *game, sp_upgrade_id id)
{
    if (id < SP_UPGRADE_PIERCE || id > SP_UPGRADE_NOVA_CHAIN ||
        game->upgrade_levels[id - 1u] != 0u) return false;
    switch (id) {
    case SP_UPGRADE_PIERCE:
    case SP_UPGRADE_BLAST:
        if (game->bolt_mode != SP_BOLT_NORMAL || game->evolution_stage != 0u ||
            game->upgrade_levels[SP_UPGRADE_PIERCE - 1u] ||
            game->upgrade_levels[SP_UPGRADE_BLAST - 1u]) return false;
        break;
    case SP_UPGRADE_HUNT_DRONE:
        if (game->drone_mode != SP_DRONE_ORBIT) return false;
        break;
    case SP_UPGRADE_RAIL_SPIKE:
    case SP_UPGRADE_ARMOR_BREAKER:
        if (game->bolt_mode != SP_BOLT_PIERCE || game->evolution_stage != 1u ||
            !game->upgrade_levels[SP_UPGRADE_PIERCE - 1u]) return false;
        break;
    case SP_UPGRADE_CLUSTER_BURST:
    case SP_UPGRADE_PLASMA_FIELD:
        if (game->bolt_mode != SP_BOLT_BLAST || game->evolution_stage != 1u ||
            !game->upgrade_levels[SP_UPGRADE_BLAST - 1u]) return false;
        break;
    case SP_UPGRADE_RAIL_LANCE:
        if (game->bolt_mode != SP_BOLT_PIERCE || game->evolution_stage != 2u ||
            (game->evolution_branch != 1u && game->evolution_branch != 2u)) return false;
        break;
    case SP_UPGRADE_NOVA_CHAIN:
        if (game->bolt_mode != SP_BOLT_BLAST || game->evolution_stage != 2u ||
            (game->evolution_branch != 3u && game->evolution_branch != 4u)) return false;
        break;
    default: return false;
    }
    if (!sp_apply_upgrade_effect(game, (uint16_t)id)) return false;
    game->upgrade_levels[id - 1u] = 1u;
    return true;
}

sp_game_status sp_game_debug_evolve(sp_game *game, sp_upgrade_id id,
                                    bool preset, uint8_t *out_unlocked)
{
    sp_upgrade_id steps[3];
    uint8_t count = 0u, done = 0u, i;
    uint8_t saved_levels[9];
    uint8_t saved_mode, saved_drone, saved_stage, saved_branch;
    if (out_unlocked) *out_unlocked = 0u;
    if (!game || !out_unlocked || id < SP_UPGRADE_PIERCE ||
        id > SP_UPGRADE_NOVA_CHAIN) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    /* Do not silently override an already selected opposite weapon path. */
    if (preset) {
        bool pierce = id == SP_UPGRADE_PIERCE || id == SP_UPGRADE_RAIL_SPIKE ||
                      id == SP_UPGRADE_ARMOR_BREAKER || id == SP_UPGRADE_RAIL_LANCE;
        bool blast = id == SP_UPGRADE_BLAST || id == SP_UPGRADE_CLUSTER_BURST ||
                     id == SP_UPGRADE_PLASMA_FIELD || id == SP_UPGRADE_NOVA_CHAIN;
        if ((pierce && (game->bolt_mode == SP_BOLT_BLAST ||
                        game->upgrade_levels[SP_UPGRADE_BLAST - 1u])) ||
            (blast && (game->bolt_mode == SP_BOLT_PIERCE ||
                       game->upgrade_levels[SP_UPGRADE_PIERCE - 1u]))) return SP_GAME_CAPACITY;
        if (pierce && !game->upgrade_levels[SP_UPGRADE_PIERCE - 1u])
            steps[count++] = SP_UPGRADE_PIERCE;
        if (blast && !game->upgrade_levels[SP_UPGRADE_BLAST - 1u])
            steps[count++] = SP_UPGRADE_BLAST;
        if (id == SP_UPGRADE_RAIL_LANCE && game->evolution_stage < 2u)
            steps[count++] = SP_UPGRADE_RAIL_SPIKE;
        if (id == SP_UPGRADE_NOVA_CHAIN && game->evolution_stage < 2u)
            steps[count++] = SP_UPGRADE_CLUSTER_BURST;
    }
    steps[count++] = id;
    for (i = 0u; i < 9u; ++i) saved_levels[i] = game->upgrade_levels[SP_UPGRADE_PIERCE - 1u + i];
    saved_mode = game->bolt_mode; saved_drone = game->drone_mode;
    saved_stage = game->evolution_stage; saved_branch = game->evolution_branch;
    for (i = 0u; i < count; ++i) {
        if (game->upgrade_levels[steps[i] - 1u] && preset && steps[i] != id)
            continue;
        if (!sp_debug_evolve_one(game, steps[i])) {
            uint8_t j;
            for (j = 0u; j < 9u; ++j) game->upgrade_levels[SP_UPGRADE_PIERCE - 1u + j] = saved_levels[j];
            game->bolt_mode = saved_mode; game->drone_mode = saved_drone;
            game->evolution_stage = saved_stage; game->evolution_branch = saved_branch;
            return SP_GAME_CAPACITY;
        }
        ++done;
    }
    *out_unlocked = done;
    sp_sync_maxed_xp(game);
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_evolve_reset(sp_game *game)
{
    uint16_t id;
    if (!game) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    for (id = SP_UPGRADE_PIERCE; id <= SP_UPGRADE_NOVA_CHAIN; ++id)
        game->upgrade_levels[id - 1u] = 0u;
    game->bolt_mode = SP_BOLT_NORMAL;
    game->drone_mode = SP_DRONE_ORBIT;
    game->evolution_stage = 0u;
    game->evolution_branch = 0u;
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_select_upgrade(sp_game *game, size_t choice_index)
{
    sp_upgrade_option option;
    if (game == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_UPGRADE) return SP_GAME_WRONG_PHASE;
    if (choice_index >= game->upgrade_count) return SP_GAME_INVALID_CHOICE;
    option = game->upgrade_options[choice_index];
    if (option.id < SP_UPGRADE_BOLT_DAMAGE || option.id > SP_UPGRADE_COUNT)
        return SP_GAME_CORRUPT_STATE;
    if (!sp_upgrade_available(game, option.id) ||
        !sp_apply_upgrade_effect(game, option.id)) return SP_GAME_CORRUPT_STATE;
    game->upgrade_levels[option.id - 1u] = option.level_after;
    game->upgrade_count = 0;
    game->selected_upgrade = 0;
    game->phase = SP_GAME_PHASE_RUNNING;
    sp_sync_maxed_xp(game);
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_get_entity(const sp_game *game,
                                  sp_entity_handle handle,
                                  sp_entity_view *out_view)
{
    const sp_entity_slot *slot;
    if (game == NULL || out_view == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (handle.index >= SP_GAME_MAX_ENTITIES) return SP_GAME_INVALID_HANDLE;
    slot = &game->entities[handle.index];
    if (slot->alive == 0 || slot->pending_destroy != 0 ||
        slot->generation != handle.generation) {
        return SP_GAME_INVALID_HANDLE;
    }
    *out_view = slot->view;
    return SP_GAME_OK;
}

sp_game_status sp_game_get_world_size(const sp_game *game,
                                      uint16_t *out_width, uint16_t *out_height)
{
    if (game == NULL || out_width == NULL || out_height == NULL)
        return SP_GAME_INVALID_ARGUMENT;
    *out_width = game->config.world_width;
    *out_height = game->config.world_height;
    return SP_GAME_OK;
}

sp_game_status sp_game_get_player_position(const sp_game *game,
                                           sp_fixed *out_x, sp_fixed *out_y)
{
    if (game == NULL || out_x == NULL || out_y == NULL) return SP_GAME_INVALID_ARGUMENT;
    if (game->entities[SP_PLAYER_SLOT].alive == 0) return SP_GAME_CORRUPT_STATE;
    *out_x = game->entities[SP_PLAYER_SLOT].view.x;
    *out_y = game->entities[SP_PLAYER_SLOT].view.y;
    return SP_GAME_OK;
}

sp_game_status sp_game_get_world_origin(const sp_game *game,
                                        int64_t *out_x, int64_t *out_y)
{
    if (game == NULL || out_x == NULL || out_y == NULL) return SP_GAME_INVALID_ARGUMENT;
    *out_x = game->map_origin_x;
    *out_y = game->map_origin_y;
    return SP_GAME_OK;
}
