#include "sp/game.h"
#include "sp/armored_ray.h"

#include <stdalign.h>
#include <string.h>
#ifdef SP_GRID_POSITION_CHECK
#include <stdlib.h>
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
#define SP_BOSS_PHASE_INTRO_TICKS UINT16_C(72)
#define SP_BOSS_CHASE_SPEED_X 3
#define SP_BOSS_CHASE_SPEED_Y 3
#define SP_BOSS_DEATH_TICKS UINT16_C(48)
#define SP_BOSS_ENTRY_TICKS UINT8_C(96)
#define SP_BOSS_TURN_TICKS UINT8_C(32)
#define SP_BOSS_BULLET_HIT_RADIUS2 INT64_C(25)
#define SP_BOSS_BULLET_GRAZE_RADIUS2 INT64_C(196)
#define SP_BOSS_LASER_GRAZE_HALF_WIDTH 22
#define SP_BOSS_LASER_GRAZE_HALF_WIDTH_WIDE 34
#define SP_BOSS_LASER_GRAZE_COOLDOWN UINT8_C(6)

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
    uint8_t bolt_mode;           /* latched at fire time */
    uint8_t piercing_hit_count;
    uint16_t piercing_indices[6];
    uint16_t piercing_generations[6];
    uint8_t piercing_capacity;
    uint8_t evolution_branch;
    uint8_t boss_entry_ticks;
    uint8_t boss_turn_ticks;
    uint8_t boss_turn_from_rear;
    int8_t steering_side;       /* persistent tie-break for ordinary movement */
} sp_entity_slot;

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
    sp_entity_slot entities[SP_GAME_MAX_ENTITIES];
};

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
static sp_product128 sp_multiply_wide(uint64_t a, uint64_t b)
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
    sp_product128 radius_product;
} sp_enemy_sweep;

static sp_enemy_sweep sp_enemy_prepare_sweep(int64_t mx, int64_t my)
{
    const uint64_t r2 = (uint64_t)SP_ENEMY_DIAMETER * SP_ENEMY_DIAMETER;
    sp_enemy_sweep sweep = {mx, my, mx * mx + my * my,
        SP_ENEMY_DIAMETER + (mx < 0 ? -mx : 0), -SP_ENEMY_DIAMETER - (mx > 0 ? mx : 0),
        SP_ENEMY_DIAMETER + (my < 0 ? -my : 0), -SP_ENEMY_DIAMETER - (my > 0 ? my : 0), {0, 0}};
    sweep.radius_product = sp_multiply_wide(r2, (uint64_t)sweep.length_squared);
    return sweep;
}

static bool sp_enemy_segment_blocked(int64_t dx, int64_t dy,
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

static uint32_t sp_grid_cell_for_position(const sp_game *game, sp_fixed x, sp_fixed y)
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

static void sp_grid_remove(sp_game *game, uint16_t index)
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

static void sp_grid_insert(sp_game *game, sp_entity_slot *enemy)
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
    for (i = 1; i < game->entity_limit; ++i) {
        sp_entity_slot *enemy = &game->entities[i];
        if (enemy->alive && !enemy->pending_destroy && sp_is_enemy_kind(enemy->view.kind))
            sp_grid_insert(game, enemy);
    }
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
    dx = (int64_t)x - SP_GRID_POS(game)[j][0]; dy = (int64_t)y - SP_GRID_POS(game)[j][1];
    if (!sp_enemy_segment_blocked(dx, dy, sweep)) return;
    d2 = dx * dx + dy * dy;
    if (d2 < b->best_distance || (d2 == b->best_distance &&
        (dx < b->best_dx || (dx == b->best_dx && dy < b->best_dy)))) {
        b->best = j; b->best_distance = d2; b->best_dx = dx; b->best_dy = dy;
    }
}

static uint16_t sp_enemy_path_blocker(const sp_game *game, uint16_t self,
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

static bool sp_enemy_gather_near(const sp_game *game, uint16_t self, sp_fixed x, sp_fixed y,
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

static uint16_t sp_enemy_path_blocker_near(const sp_game *game, const sp_enemy_near *near,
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

static void sp_enemy_clamp_position(const sp_game *game, sp_fixed *x, sp_fixed *y)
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

static void sp_enemy_commit_position(sp_game *game, sp_entity_slot *enemy,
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

static void sp_enemy_move(sp_game *game, sp_entity_slot *enemy, bool allow_turn)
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
    dx = (int64_t)x - game->entities[blocker].view.x;
    dy = (int64_t)y - game->entities[blocker].view.y;
    ax = dx < 0 ? -dx : dx; ay = dy < 0 ? -dy : dy;
    norm = ax > ay ? ax : ay;
    if (!norm) return;
    /* Match Starport's max-axis speed normalization, not survivor's Q8
     * octagonal metric. Round tangent components away from the obstacle:
     * truncation then cannot point into it or exceed the max-axis speed. */
    tx = -dy * speed / norm; ty = dx * speed / norm;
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
    case SP_ENTITY_BOSS_BULLET: return 220u;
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
    for (index = 0; index < game->entity_limit; ++index) {
        if (game->entities[index].alive != 0 &&
            game->entities[index].pending_destroy == 0 &&
            sp_kind_group_matches(game->entities[index].view.kind, kind)) {
            ++count;
        }
    }
    return count;
}

static sp_entity_slot *sp_allocate_entity(sp_game *game, sp_entity_kind kind)
{
    uint32_t index;
    if (sp_count_group(game, kind) >= sp_kind_limit(game, kind)) {
        return NULL;
    }
    for (index = 1; index < SP_GAME_MAX_ENTITIES; ++index) {
        sp_entity_slot *slot = &game->entities[index];
        if (slot->alive == 0) {
            uint16_t generation = slot->generation;
            memset(slot, 0, sizeof(*slot));
            slot->generation = generation == 0 ? UINT16_C(1) : generation;
            slot->alive = 1;
            slot->view.handle.index = (uint16_t)index;
            slot->view.handle.generation = slot->generation;
            slot->view.kind = kind;
            slot->view.flags = SP_ENTITY_ALIVE;
            slot->view.alpha = UINT8_MAX;
            slot->spawn_tick = (uint32_t)game->tick;
            if (game->entity_limit<=index) game->entity_limit=index+1u;
            return slot;
        }
    }
    return NULL;
}

static void sp_mark_destroy(sp_game *game, sp_entity_slot *slot)
{
    sp_grid_remove(game, slot->view.handle.index);
    slot->pending_destroy = 1;
    slot->view.flags |= SP_ENTITY_DYING;
}

static void sp_flush_destroyed(sp_game *game)
{
    uint32_t index;
    for (index = 1; index < game->entity_limit; ++index) {
        sp_entity_slot *slot = &game->entities[index];
        if (slot->alive != 0 && slot->pending_destroy != 0) {
            uint16_t next_generation = (uint16_t)(slot->generation + 1u);
            if (next_generation == 0) {
                next_generation = 1;
            }
            memset(slot, 0, sizeof(*slot));
            slot->generation = next_generation;
        }
    }
    while (game->entity_limit>1u && !game->entities[game->entity_limit-1u].alive)
        --game->entity_limit;

}

static void sp_set_entity_shape(sp_entity_slot *slot, uint16_t width,
                                uint16_t height, uint8_t layer,
                                uint16_t sprite_id)
{
    slot->view.width = width;
    slot->view.height = height;
    slot->view.layer = layer;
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
    if (!game->entity_limit) game->entity_limit=1;
    slot->view.flags = SP_ENTITY_ALIVE;
    slot->view.x = sp_fixed_from_int((int32_t)game->config.world_width / 2);
    slot->view.y = sp_fixed_from_int((int32_t)game->config.world_height / 2);
    slot->view.hp = game->player_hp;
    slot->view.max_hp = game->player_max_hp;
    slot->view.alpha = UINT8_MAX;
    sp_set_entity_shape(slot, 18, 18, 5, 0);
}

static void sp_spawn_drone(sp_game *game)
{
    sp_entity_slot *drone = sp_allocate_entity(game, SP_ENTITY_DRONE);
    const sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    if (drone == NULL) return;
    drone->view.x = player->view.x + sp_fixed_from_int((int32_t)game->drone_radius);
    drone->view.y = player->view.y;
    drone->damage = game->drone_damage;
    sp_set_entity_shape(drone, 10, 10, 4, 6);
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
    if (elapsed > UINT32_C(4) * UINT32_C(60) * SP_GAME_TICK_HZ) {
        return 8;
    }
    if (elapsed > UINT32_C(150) * SP_GAME_TICK_HZ) {
        return 12;
    }
    if (elapsed > UINT32_C(60) * SP_GAME_TICK_HZ) {
        return 20;
    }
    return 30;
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
        sp_set_entity_shape(slot, 24, 24, 4, 6);
        slot->view.sprite_id = 0;
        slot->behavior_timer = SP_STEALTH_VISIBLE_TICKS;
    } else if (kind == SP_ENTITY_SPRINTER) {
        slot->view.hp = slot->view.max_hp = 4;
        slot->damage = 8;
        slot->behavior_timer = (uint16_t)(60u + (random % 61u));
        sp_set_entity_shape(slot, 12, 12, 3, 3);
    } else if (kind == SP_ENTITY_ARMORED) {
        slot->view.hp = slot->view.max_hp = 18;
        slot->damage = 15;
        sp_set_entity_shape(slot, 24, 24, 3, 4);
        slot->view.sprite_id = 4;
        slot->view.animation_frame = 0;
        slot->behavior_state = SP_ARMORED_STATE_MOVE;
        slot->cooldown = 45;
    } else {
        slot->view.hp = slot->view.max_hp = 8;
        slot->damage = 10;
        sp_set_entity_shape(slot, 16, 16, 3, 2);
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
        elapsed >= UINT32_C(150) * SP_GAME_TICK_HZ && (random % 5u) == 0u) {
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
            x = px + (int32_t)((random >> 5) % 601u) - 300;
            y = py + (int32_t)((sp_rng_next(&game->gameplay_rng) >> 5) % 381u) - 190;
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
        if (game->demo_target == 0) game->demo_target = game->config.max_enemies<300u ? game->config.max_enemies : 300u;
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
    if (game == NULL || target < 1 || target > 600 || target>game->config.max_enemies) return SP_GAME_INVALID_ARGUMENT;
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

static int64_t sp_distance_squared_pixels(const sp_entity_slot *a,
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

static void sp_normalized_velocity(const sp_entity_slot *from,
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

static uint16_t sp_direction8_from_delta(int32_t dx, int32_t dy)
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
        sp_set_entity_shape(bolt, 6, 6, 4, 5);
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
    sp_set_entity_shape(wave, SP_BURST_DIAMETER, SP_BURST_DIAMETER, 4, 7);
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

static void sp_update_sprinter(sp_entity_slot *enemy,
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

static void sp_update_enemies(sp_game *game)
{
    uint32_t index;
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    /* Keep behavior/velocity decisions separate from movement. Actual moves
     * commit sequentially against the live grid in deterministic slot order. */
    for (index = 1; index < game->entity_limit; ++index) {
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
    for (index = 1; index < game->entity_limit; ++index) {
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

static bool sp_boss_laser_grazes_player(const sp_entity_slot *boss,
                                        const sp_entity_slot *player, bool wide)
{
    int32_t bx = sp_fixed_to_int(boss->view.x);
    int32_t by = sp_fixed_to_int(boss->view.y);
    int32_t px = sp_fixed_to_int(player->view.x);
    int32_t py = sp_fixed_to_int(player->view.y);
    int32_t dx = px - bx;
    int32_t dy = py - by;
    int32_t abs_dx = dx >= 0 ? dx : -dx;
    int32_t abs_dy = dy >= 0 ? dy : -dy;
    int32_t hit_half = wide ? 8 : 2;
    int32_t graze_half = wide ? SP_BOSS_LASER_GRAZE_HALF_WIDTH_WIDE :
                                SP_BOSS_LASER_GRAZE_HALF_WIDTH;
    if (abs_dx <= graze_half && abs_dx > hit_half &&
        (boss->bolt_mode ? py < by : py > by)) return true;
    if ((boss->view.reserved & UINT16_C(0x007f)) == 3u &&
        abs_dy <= graze_half && abs_dy > hit_half) return true;
    return false;
}

static void sp_spawn_pickup(sp_game *game, const sp_entity_slot *enemy)
{
    sp_entity_slot *pickup = sp_allocate_entity(game, SP_ENTITY_XP_ORB);
    if (pickup == NULL) return;
    pickup->view.x = enemy->view.x;
    pickup->view.y = enemy->view.y;
    pickup->damage = enemy->view.kind == SP_ENTITY_ARMORED ? 3 : 1;
    sp_set_entity_shape(pickup, 8, 8, 2, 8);
}

static void sp_spawn_explosion(sp_game *game, const sp_entity_slot *enemy)
{
    sp_entity_slot *effect = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (effect == NULL) return;
    effect->view.x = enemy->view.x;
    effect->view.y = enemy->view.y;
    effect->view.alpha = 240;
    effect->lifetime = 14;
    sp_set_entity_shape(effect, 32, 32, 6, 9);
}

static void sp_spawn_stealth_fx_at(sp_game *game, sp_fixed x, sp_fixed y, uint16_t sprite_id)
{
    sp_entity_slot *effect = sp_allocate_entity(game, SP_ENTITY_EXPLOSION);
    if (effect == NULL) return;
    effect->view.x = x;
    effect->view.y = y;
    effect->view.alpha = UINT8_MAX;
    effect->lifetime = 12;
    sp_set_entity_shape(effect, 48, 48, 6, sprite_id);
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
    sp_set_entity_shape(effect, 24, 24, 6, sprite_id);
}

static void sp_spawn_score_popup(sp_game *game, const sp_entity_slot *enemy)
{
    uint32_t i;
    unsigned popup_count = 0;
    sp_entity_slot *popup;
    /* Bound the number of text commands during large AoE kill streaks. */
    for (i = 1; i < game->entity_limit; ++i) {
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
    sp_set_entity_shape(popup, 1, 1, 7,
                        enemy->view.kind == SP_ENTITY_ARMORED ?
                        SP_SPRITE_KILL_30 : SP_SPRITE_KILL_10);
}

static void sp_boss_begin_defeat(sp_game *game, sp_entity_slot *boss)
{
    uint32_t i;
    boss->view.hp = 0u;
    boss->view.flags |= SP_ENTITY_DYING;
    boss->view.sprite_id = 0u;
    boss->view.animation_frame = 0u;
    boss->lifetime = SP_BOSS_DEATH_TICKS;
    boss->boss_entry_ticks = 0u;
    boss->boss_turn_ticks = 0u;
    game->boss_victory = 1u;
    game->score += 5000u;
    /* Clear live bullets: death is a presentation sequence, not an attack. */
    for (i = 1u; i < game->entity_limit; ++i) {
        if (game->entities[i].alive &&
            game->entities[i].view.kind == SP_ENTITY_BOSS_BULLET)
            sp_mark_destroy(game, &game->entities[i]);
    }
}

static void sp_damage_enemy(sp_game *game, sp_entity_slot *enemy,
                            uint16_t damage)
{
    /* The cinematic is protected: do not generate fake hit flashes or
     * Windows hit-stop from projectiles touching the incoming/turning hull. */
    if (enemy->view.kind == SP_ENTITY_BOSS &&
        (enemy->boss_entry_ticks != 0u || enemy->boss_turn_ticks != 0u)) return;
    /* A monotonic event sequence permits the Win32 adapter to add a tiny
     * visual hit pause without changing deterministic core time or replay. */
    ++game->enemy_hit_events;
    if (enemy->view.kind == SP_ENTITY_BOSS) {
        uint32_t actual = damage;
        uint32_t age = (uint32_t)game->tick - enemy->spawn_tick;
        if (age % 400u >= 245u) actual = (actual * 7u + 4u) / 5u;
        if ((enemy->view.flags & SP_ENTITY_DYING) != 0u) return;
        if (actual >= enemy->view.hp) {
            sp_boss_begin_defeat(game, enemy);
        } else {
            enemy->view.hp = (uint16_t)(enemy->view.hp - actual);
            enemy->hit_flash = 5u;
            enemy->view.flags |= SP_ENTITY_HIT_FLASH;
        }
        return;
    }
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
        uint32_t j;
        for (j=1u;j<game->entity_limit;++j) {
            sp_entity_slot *candidate = &game->entities[j];
            if (candidate->alive && !candidate->pending_destroy &&
                candidate->view.kind==SP_ENTITY_BOSS &&
                (candidate->view.flags & SP_ENTITY_DYING) == 0u &&
                sp_distance_squared_pixels(drone,candidate)<=INT64_C(1024)) {
                enemy=candidate;break;
            }
        }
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
        sp_set_entity_shape(effect, 96, 96, 6, SP_SPRITE_BLAST_EXPLOSION); /* authored orange explosion atlas */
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
        if (game->entities[i].alive && !game->entities[i].pending_destroy &&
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
    sp_set_entity_shape(field, 64, 64, 6, SP_SPRITE_PLASMA_FIELD);
}

/* V7T AEGIS-Omega: bounded, deterministic Touhou-style boss patterns.
 * All angles are prequantized to 32 fixed-point directions. Each attack
 * travels predictably; there is no frame-rate-dependent or random aim. */
static const int16_t sp_boss_ux[32] = {1024,1004,946,851,724,569,392,200,0,-200,-392,-569,-724,-851,-946,-1004,-1024,-1004,-946,-851,-724,-569,-392,-200,0,200,392,569,724,851,946,1004};
static const int16_t sp_boss_uy[32] = {0,200,392,569,724,851,946,1004,1024,1004,946,851,724,569,392,200,0,-200,-392,-569,-724,-851,-946,-1004,-1024,-1004,-946,-851,-724,-569,-392,-200};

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
    if (sp_fixed_to_int(player->view.y) <= sp_world_min_y(game) + SP_BOSS_NORTH_ENTER_Y) {
        boss->bolt_mode = 1u; /* Boss-only: rear view / shoots north. */
        y = sp_fixed_to_int(player->view.y) + SP_BOSS_REAR_OFFSET_Y;
    }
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
    boss->view.hp = 1600u;
    boss->view.max_hp = 1600u;
    boss->damage = 12u;
    sp_set_entity_shape(boss, 96u, 96u, 3u, 0u);
    boss->view.animation_frame = 0u;
    boss->evolution_branch = 1u; /* Boss-only: last entered phase */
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
    }
    sp_refresh_hash(game);
    return SP_GAME_OK;
}

sp_game_status sp_game_debug_boss_phase(sp_game *game, uint8_t phase)
{
    uint32_t i;
    if (!game || phase < 1u || phase > 3u) return SP_GAME_INVALID_ARGUMENT;
    if (game->phase != SP_GAME_PHASE_RUNNING && game->phase != SP_GAME_PHASE_PAUSED)
        return SP_GAME_WRONG_PHASE;
    for (i = 1u; i < game->entity_limit; ++i) {
        sp_entity_slot *b = &game->entities[i];
        if (!b->alive || b->pending_destroy || b->view.kind != SP_ENTITY_BOSS ||
            (b->view.flags & SP_ENTITY_DYING) != 0u) continue;
        b->view.hp = phase == 1u ? 1600u : phase == 2u ? 1000u : 460u;
        b->spawn_tick = (uint32_t)game->tick;
        sp_refresh_hash(game);
        return SP_GAME_OK;
    }
    return SP_GAME_INVALID_HANDLE;
}

sp_game_status sp_game_debug_boss_kill(sp_game *game)
{
    uint32_t i;
    if (!game) return SP_GAME_INVALID_ARGUMENT;
    for (i = 1u; i < game->entity_limit; ++i) {
        sp_entity_slot *b = &game->entities[i];
        if (!b->alive || b->pending_destroy || b->view.kind != SP_ENTITY_BOSS ||
            (b->view.flags & SP_ENTITY_DYING) != 0u) continue;
        sp_boss_begin_defeat(game, b);
        sp_refresh_hash(game);
        return SP_GAME_OK;
    }
    return SP_GAME_INVALID_HANDLE;
}

static void sp_boss_fire(sp_game *game, const sp_entity_slot *boss,
                         uint8_t angle, uint8_t speed, uint8_t palette)
{
    sp_entity_slot *b = sp_allocate_entity(game, SP_ENTITY_BOSS_BULLET);
    if (!b) return;
    /* Reflect authored southward patterns toward the north when the Boss is
     * behind the player; the hit test and sprite use the same facing bit. */
    uint8_t bearing = boss->bolt_mode == 1u ? (uint8_t)((32u - angle) & 31u) : (uint8_t)(angle & 31u);
    b->view.x = boss->view.x + (palette == 0u ?
        sp_fixed_from_int((angle & 31u) < 8u ? 28 : -28) : 0);
    b->view.y = boss->view.y + sp_fixed_from_int(boss->bolt_mode == 1u ? -27 : 27);
    b->view.vx = (sp_fixed)(((int64_t)sp_boss_ux[bearing] * speed * SP_GAME_FIXED_ONE) / 1024);
    b->view.vy = (sp_fixed)(((int64_t)sp_boss_uy[bearing] * speed * SP_GAME_FIXED_ONE) / 1024);
    b->view.alpha = 255u;
    b->damage = palette == 0u ? 7u : 9u;
    b->lifetime = 200u;
    sp_set_entity_shape(b, 6u, 6u, 4u, palette);
}

/* Fixed-point aimed accent: one dart periodically tracks the player's LAST
 * position. It is not homing; movement after launch is a reliable dodge. */
static void sp_boss_fire_aimed(sp_game *game, const sp_entity_slot *boss,
                               const sp_entity_slot *player)
{
    int32_t dx = sp_fixed_to_int(player->view.x - boss->view.x);
    int32_t dy = sp_fixed_to_int(player->view.y - boss->view.y);
    int64_t best = INT64_MIN;
    uint8_t bearing = 8u;
    uint32_t i;
    if (dx == 0 && dy == 0) return;
    for (i = 0u; i < 32u; ++i) {
        int64_t dot = (int64_t)dx * sp_boss_ux[i] + (int64_t)dy * sp_boss_uy[i];
        if (dot > best) {best = dot; bearing = (uint8_t)i;}
    }
    /* sp_boss_fire() reflects logical directions in rear mode. */
    sp_boss_fire(game, boss, boss->bolt_mode == 1u ?
                 (uint8_t)((32u - bearing) & 31u) : bearing, 3u, 0u);
}

static void sp_update_boss(sp_game *game)
{
    uint32_t i, j;
    sp_entity_slot *boss = NULL;
    sp_entity_slot *player = &game->entities[SP_PLAYER_SLOT];
    uint32_t age, cycle, stage;
    int32_t bx, by, px, py;
    for (i = 1u; i < game->entity_limit; ++i) {
        sp_entity_slot *b = &game->entities[i];
        if (b->alive && !b->pending_destroy && b->view.kind == SP_ENTITY_BOSS) {
            boss = b; break;
        }
    }
    if (boss) {
        age = (uint32_t)game->tick - boss->spawn_tick;
        cycle = age % 400u;
        if ((boss->view.flags & SP_ENTITY_DYING) != 0u) {
            uint32_t elapsed = SP_BOSS_DEATH_TICKS - boss->lifetime;
            boss->view.reserved = (uint16_t)(boss->view.reserved & 0x00FFu) | UINT16_C(0x0500);
            boss->view.animation_frame = (uint16_t)(elapsed / 6u);
            if (boss->view.animation_frame > 7u) boss->view.animation_frame = 7u;
            if (boss->lifetime > 0u) --boss->lifetime;
            if (boss->lifetime == 0u) {
                sp_mark_destroy(game, boss);
                game->phase = SP_GAME_PHASE_SETTLEMENT;
            }
            return;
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
                /* Pattern clock begins only after the fly-in is finished. */
                boss->spawn_tick = (uint32_t)game->tick + 1u;
                boss->view.animation_frame = 7u;
            }
            goto update_boss_projectiles;
        }
        stage = (uint32_t)boss->view.hp * 100u / boss->view.max_hp;
        stage = stage > 70u ? 1u : stage > 35u ? 2u : 3u;
        if (boss->evolution_branch != (uint8_t)stage) {
            /* One transition per stage: explicit visual tell and a short
             * safe interval. Discard old bullets rather than stacking two
             * phase patterns during a slow camera-follow movement. */
            for (j = 1u; j < game->entity_limit; ++j) {
                sp_entity_slot *old = &game->entities[j];
                if (old->alive && old->view.kind == SP_ENTITY_BOSS_BULLET)
                    sp_mark_destroy(game, old);
            }
            boss->evolution_branch = (uint8_t)stage;
            boss->cooldown = SP_BOSS_PHASE_INTRO_TICKS;
            boss->spawn_tick = (uint32_t)game->tick;
            cycle = 0u;
        }
        if (boss->cooldown > 0u) --boss->cooldown;
        {
            /* Deterministic sinusoidal horizontal patrol with a capped,
             * smoothed pursuit of the player's WORLD position. The view can
             * scroll freely and no player-position constraints are applied.
             * Freeze while laser is warning/firing to preserve telegraphs. */
            uint32_t phase_q16, idx, frac;
            int32_t v0, v1, sine_q16;
            int32_t target_x, target_y, current_x, current_y, diff_x, diff_y;
            uint32_t motion_age;
            if (cycle < 200u || cycle >= 245u) ++boss->behavior_timer;
            motion_age = (uint32_t)boss->behavior_timer;
            phase_q16 = (uint32_t)(((uint64_t)(motion_age % SP_BOSS_PATROL_PERIOD_TICKS)
                * 32u * SP_GAME_FIXED_ONE) / SP_BOSS_PATROL_PERIOD_TICKS);
            idx = (phase_q16 / SP_GAME_FIXED_ONE) & 31u;
            frac = phase_q16 % SP_GAME_FIXED_ONE;
            v0 = sp_boss_uy[idx];
            v1 = sp_boss_uy[(idx + 1u) & 31u];
            sine_q16 = v0 * SP_GAME_FIXED_ONE + (v1 - v0) * (int32_t)frac;
            /* Hysteretic north-wall reroute. Player and camera NEVER clamp:
             * switch the Boss's own flight lane instead. Keep facing fixed
             * throughout the warning + beam window to prevent mismatched hits. */
            if ((cycle < 200u || cycle >= 245u) && boss->cooldown == 0u) {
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
            target_x = sp_fixed_to_int(player->view.x) +
                (int32_t)(((int64_t)sine_q16 * SP_BOSS_PATROL_RADIUS) /
                          (1024 * SP_GAME_FIXED_ONE));
            target_y = sp_fixed_to_int(player->view.y) +
                (boss->bolt_mode == 1u ? SP_BOSS_REAR_OFFSET_Y : -SP_BOSS_FORWARD_OFFSET_Y);
            if (target_x < sp_world_min_x(game) + 48) target_x = sp_world_min_x(game) + 48;
            if (target_x > sp_world_max_x(game) - 48) target_x = sp_world_max_x(game) - 48;
            if (target_y < sp_world_min_y(game) + 48) target_y = sp_world_min_y(game) + 48;
            if (target_y > sp_world_max_y(game) - 48) target_y = sp_world_max_y(game) - 48;
            if ((cycle < 200u || cycle >= 245u) && boss->cooldown == 0u) {
                current_x = sp_fixed_to_int(boss->view.x);
                current_y = sp_fixed_to_int(boss->view.y);
                diff_x = (target_x - current_x) / 6;
                diff_y = (target_y - current_y) / 6;
                if (diff_x == 0) diff_x = (target_x > current_x) - (target_x < current_x);
                if (diff_y == 0) diff_y = (target_y > current_y) - (target_y < current_y);
                if (diff_x > SP_BOSS_CHASE_SPEED_X) diff_x = SP_BOSS_CHASE_SPEED_X;
                if (diff_x < -SP_BOSS_CHASE_SPEED_X) diff_x = -SP_BOSS_CHASE_SPEED_X;
                if (diff_y > SP_BOSS_CHASE_SPEED_Y) diff_y = SP_BOSS_CHASE_SPEED_Y;
                if (diff_y < -SP_BOSS_CHASE_SPEED_Y) diff_y = -SP_BOSS_CHASE_SPEED_Y;
                boss->view.x += sp_fixed_from_int(diff_x);
                boss->view.y += sp_fixed_from_int(diff_y);
            }
        }
        /* A true 8-frame rotational bridge. No shooting or telegraphs may
         * start while the hull is turning; existing bullets still advance. */
        if (boss->boss_turn_ticks != 0u) {
            uint32_t elapsed = (uint32_t)(SP_BOSS_TURN_TICKS - boss->boss_turn_ticks);
            boss->view.animation_frame = (uint16_t)(elapsed / 4u);
            boss->view.reserved = (uint16_t)(stage | (boss->bolt_mode ? 0x80u : 0u) |
                (boss->boss_turn_from_rear ? 0x40u : 0u) | (6u << 8));
            boss->view.sprite_id = 0u;
            --boss->boss_turn_ticks;
            /* The phase clock pauses during the turn: no instant laser with
             * a truncated warning when the new facing becomes active. */
            ++boss->spawn_tick;
            goto update_boss_projectiles;
        }
        /* Sprite action: 0 idle, 1 charge, 2 fire, 3 exposed core, 4 hit, 5 death.
         * During phase transitions reuse the existing exposed-core art, plus
         * a separate procedural concentric ring effect; no PNGs are changed. */
        if (boss->cooldown > 0u) {
            boss->behavior_state = 3u;
            boss->view.animation_frame = (uint16_t)(((SP_BOSS_PHASE_INTRO_TICKS -
                boss->cooldown) / 4u) % 6u);
        } else if (boss->hit_flash > 0u) {
            boss->view.animation_frame = (uint16_t)((5u - boss->hit_flash) % 3u);
            boss->behavior_state = 4u;
        } else if (cycle >= 200u && cycle < 224u) {
            boss->behavior_state = 1u;
            boss->view.animation_frame = (uint16_t)(((cycle - 200u) * 6u) / 24u);
        } else if (cycle >= 224u && cycle < 245u) {
            boss->behavior_state = 2u;
            boss->view.animation_frame = (uint16_t)(((cycle - 224u) / 5u) % 4u);
        } else if (cycle >= 245u) {
            boss->behavior_state = 3u;
            boss->view.animation_frame = (uint16_t)(((cycle - 245u) / 10u) % 6u);
        } else {
            boss->behavior_state = 0u;
            boss->view.animation_frame = (uint16_t)((age / 7u) % 4u);
        }
        /* Low-byte bit 7 carries rear-facing direction to the renderer. */
        boss->view.reserved = (uint16_t)(stage | (boss->bolt_mode ? 0x80u : 0u) |
                                         ((uint16_t)boss->behavior_state << 8));
        if (boss->hit_flash > 0u) --boss->hit_flash;
        if (!boss->hit_flash) boss->view.flags &= ~(uint32_t)SP_ENTITY_HIT_FLASH;
        /* V7X fan opener: denser orange-red curtains, but still leaves broad lanes.
         * Seven angles, fired faster, with alternating offset volleys. */
        if (boss->cooldown == 0u && cycle < 96u && cycle % 15u == 0u) {
            static const uint8_t fan_a[] = {2u, 4u, 6u, 8u, 10u, 12u, 14u};
            static const uint8_t fan_b[] = {3u, 5u, 7u, 9u, 11u, 13u};
            const uint8_t *fan = ((cycle / 15u) & 1u) == 0u ? fan_a : fan_b;
            uint32_t fan_count = ((cycle / 15u) & 1u) == 0u ?
                (uint32_t)(sizeof(fan_a) / sizeof(fan_a[0])) :
                (uint32_t)(sizeof(fan_b) / sizeof(fan_b[0]));
            for (j = 0u; j < fan_count; ++j)
                sp_boss_fire(game, boss, fan[j], 3u, 0u);
        }
        /* One directed dart every 30 ticks: no homing and still dodgeable.
         * This prevents every fixed-angle fan from missing a player who
         * deliberately approaches the map wall on an off-axis lane. */
        if (boss->cooldown == 0u && cycle < 96u && cycle % 30u == 0u)
            sp_boss_fire_aimed(game, boss, player);
        /* Denser dual spirals for phase two and beyond: faster cadence plus
         * two intertwined streams per side, using blue and violet bullets. */
        if (boss->cooldown == 0u && stage >= 2u && cycle >= 96u && cycle < 176u && cycle % 5u == 0u) {
            uint8_t phi = (uint8_t)((cycle / 5u * 2u) % 32u);
            uint8_t mirror = (uint8_t)((16u - phi) & 31u);
            sp_boss_fire(game, boss, phi, 2u, 1u);
            sp_boss_fire(game, boss, (uint8_t)((phi + 2u) & 31u), 2u, 1u);
            sp_boss_fire(game, boss, mirror, 2u, 2u);
            sp_boss_fire(game, boss, (uint8_t)((mirror + 30u) & 31u), 2u, 2u);
        }
        /* Third stage: much denser rings. Keep two safe wedges so the player
         * can route through the curtain instead of eating an unfair wall. */
        if (boss->cooldown == 0u && stage == 3u && (cycle == 178u || cycle == 198u)) {
            for (j = 0u; j < 32u; ++j) {
                if ((j >= 5u && j <= 9u) || (j >= 21u && j <= 25u)) continue;
                sp_boss_fire(game, boss, (uint8_t)j, (uint8_t)(j & 1u ? 3u : 2u),
                             (uint8_t)(1u + (j & 1u)));
            }
        }
        /* Strongly telegraphed fixed-lane laser. Warning 200..223,
         * live beam 224..240; never changes aim after warning starts. */
        boss->view.sprite_id = boss->cooldown != 0u ? 4u :
                               cycle >= 200u && cycle < 224u ? 1u :
                               cycle >= 224u && cycle < 241u ? 2u :
                               cycle >= 245u ? 3u : 0u;
        bx = sp_fixed_to_int(boss->view.x);
        by = sp_fixed_to_int(boss->view.y);
        px = sp_fixed_to_int(player->view.x);
        py = sp_fixed_to_int(player->view.y);
        if (boss->cooldown == 0u && cycle >= 224u && cycle < 241u &&
            (px - bx <= 8 && bx - px <= 8) &&
            (boss->bolt_mode ? py < by : py > by))
            sp_hurt_player(game, boss, stage == 3u ? 18u : 14u, 0);
        if (boss->cooldown == 0u && stage == 3u && cycle >= 224u && cycle < 241u &&
            py - by <= 8 && by - py <= 8)
            sp_hurt_player(game, boss, 18u, 0);
        if (boss->cooldown == 0u && cycle >= 224u && cycle < 241u &&
            game->player_invincible == 0u && game->laser_graze_cooldown == 0u &&
            sp_boss_laser_grazes_player(boss, player, stage == 3u)) {
            sp_award_graze(game);
            game->laser_graze_cooldown = SP_BOSS_LASER_GRAZE_COOLDOWN;
        }
        if ((px - bx <= 29 && bx - px <= 29) &&
            (py - by <= 27 && by - py <= 27))
            sp_hurt_player(game, boss, 12u, 5);
    }
update_boss_projectiles:
    /* Enemy bullets: deterministic 60 Hz and strict 220 projectile bound.
     * Boss bullets hit a tiny center, preserving room for skillful dodging. */
    for (i = 1u; i < game->entity_limit; ++i) {
        sp_entity_slot *b = &game->entities[i];
        if (!b->alive || b->pending_destroy || b->view.kind != SP_ENTITY_BOSS_BULLET) continue;
        b->view.x += b->view.vx;
        b->view.y += b->view.vy;
        if (b->lifetime) --b->lifetime;
        if (!b->lifetime || sp_projectile_out_of_world(game, b)) {
            sp_mark_destroy(game, b); continue;
        }
        if (sp_distance_squared_pixels(b, player) <= SP_BOSS_BULLET_HIT_RADIUS2) {
            sp_hurt_player(game, b, b->damage, 0);
            sp_mark_destroy(game, b);
        } else if (b->behavior_state == 0u && game->player_invincible == 0u &&
                   sp_distance_squared_pixels(b, player) <= SP_BOSS_BULLET_GRAZE_RADIUS2) {
            b->behavior_state = 1u;
            sp_award_graze(game);
        }
    }
}

static void sp_update_projectiles_and_collisions(sp_game *game)
{
    uint32_t projectile_index;
    for (projectile_index = 1; projectile_index < game->entity_limit; ++projectile_index) {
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
            uint32_t j;
            for (j = 1; j < game->entity_limit; ++j) {
                sp_entity_slot *boss = &game->entities[j];
                if (!boss->alive || boss->pending_destroy || boss->view.kind != SP_ENTITY_BOSS ||
                    (boss->view.flags & SP_ENTITY_DYING) != 0u) continue;
                if (sp_distance_squared_pixels(weapon, boss) <= INT64_C(900)) {
                    sp_damage_enemy(game, boss, weapon->damage);
                    if (weapon->bolt_mode != SP_BOLT_PIERCE || weapon->piercing_hit_count >= 1u)
                        sp_mark_destroy(game, weapon);
                    else {
                        ++weapon->piercing_hit_count;
                        sp_mark_destroy(game, weapon);
                    }
                    break;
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
        sp_entity_slot *slot = &game->entities[index];
        if (slot->alive != 0 && slot->pending_destroy == 0 &&
            slot->view.kind == SP_ENTITY_EXPLOSION) {
            if (slot->view.sprite_id == SP_SPRITE_PLASMA_FIELD &&
                slot->lifetime > 0u && slot->lifetime % 15u == 0u) {
                sp_blast_secondary(game, slot, slot->damage, INT64_C(1024), 8u);
            }
            if (slot->lifetime > 0) --slot->lifetime;
            if (slot->view.sprite_id == SP_SPRITE_KILL_10 ||
                slot->view.sprite_id == SP_SPRITE_KILL_30) {
                slot->view.animation_frame = (uint16_t)(36u - slot->lifetime);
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
    if (!game->boss_mode && (game->tick % sp_spawn_interval(game)) == 0)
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
        for (i = 0; i < game->entity_limit; ++i) {
            const sp_entity_slot *e = &game->entities[i];
            if (e->alive && !e->pending_destroy &&
                e->view.kind >= SP_ENTITY_CHASER && sp_is_enemy_kind(e->view.kind))
                ++alive;
        }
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
    for (index = 0; index < game->entity_limit; ++index) {
        const sp_entity_slot *b = &game->entities[index];
        if (!b->alive || b->pending_destroy) continue;
        ++out_snapshot->active_entities;
        if (b->view.kind >= SP_ENTITY_CHASER && sp_is_enemy_kind(b->view.kind))
            ++out_snapshot->active_enemies;
        if (b->view.kind >= SP_ENTITY_BOLT && b->view.kind <= SP_ENTITY_SHOCKWAVE)
            ++out_snapshot->active_projectiles;
        if (b->view.kind == SP_ENTITY_XP_ORB || b->view.kind == SP_ENTITY_HEALTH)
            ++out_snapshot->active_pickups;
        if (b->view.kind == SP_ENTITY_EXPLOSION || b->view.kind == SP_ENTITY_SHIELD)
            ++out_snapshot->active_effects;
        if (b->view.kind == SP_ENTITY_BOSS) {
            uint32_t age = (uint32_t)game->tick - b->spawn_tick;
            uint32_t local = age % 400u;
            uint32_t percentage = (uint32_t)b->view.hp * 100u / b->view.max_hp;
            out_snapshot->boss_phase = percentage > 70u ? 1u : percentage > 35u ? 2u : 3u;
            out_snapshot->boss_arena_x = game->boss_arena_x;
            out_snapshot->boss_arena_y = game->boss_arena_y;
            out_snapshot->boss_hp = b->view.hp;
            out_snapshot->boss_max_hp = b->view.max_hp;
            out_snapshot->boss_transition_ticks = (uint8_t)b->cooldown;
            /* Entry/turn keep their cinematic action through its last frame,
             * after the countdown reaches zero. Match the displayed hull;
             * its pattern clock does not describe an active attack then. */
            if ((b->view.flags & SP_ENTITY_DYING) == 0u && b->cooldown == 0u &&
                (b->view.reserved >> 8) < 6u) {
                out_snapshot->boss_weakpoint = local >= 245u;
                out_snapshot->boss_attack = local < 90u ? 1u : local < 160u ? 2u :
                    local < 200u ? 3u : local < 224u ? 4u : local < 245u ? 5u : 0u;
            }
        } else if (b->view.kind == SP_ENTITY_BOSS_BULLET) {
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
        const sp_entity_slot *slot = &game->entities[index];
        if (slot->alive != 0 && slot->pending_destroy == 0 &&
            (slot->view.flags & SP_ENTITY_HIDDEN) == 0 &&
            !visitor(&slot->view, user)) {
            break;
        }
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
