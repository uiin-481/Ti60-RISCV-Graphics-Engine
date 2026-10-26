#include <stdio.h>
#include <string.h>
#include "../src/view/game_view.c"

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #c); return 1; } } while (0)

typedef struct fx_capture {
    sp_render_command cmds[16];
    unsigned count;
} fx_capture;
static bool collect(const sp_render_command *cmd, void *arg)
{
    fx_capture *cap = (fx_capture *)arg;
    if (cap->count >= 16u) return false;
    cap->cmds[cap->count++] = *cmd;
    return true;
}
static sp_view_config config(void)
{
    sp_view_config c;
    memset(&c, 0, sizeof(c));
    c.hud_height = 32;
    c.assets.bolt_asset = 5;
    c.assets.drone_asset = 6;
    c.assets.shockwave_asset = 7;
    c.assets.explosion_asset = 9;
    c.assets.shockwave_64_asset = 11;
    c.assets.shockwave_80_asset = 12;
    c.assets.shockwave_96_asset = 13;
    c.assets.shockwave_112_asset = 14;
    c.assets.bolt_impact_asset = 15;
    c.assets.drone_impact_asset = 16;
    c.assets.burst_wave_asset = 17;
    c.assets.bolt_pierce_asset = 18;
    c.assets.bolt_blast_asset = 19;
    c.assets.blast_explosion_asset = 20;
    c.assets.plasma_field_asset = 21;
    c.assets.stealth_cloak_in_asset = 22;
    c.assets.stealth_cloak_out_asset = 23;
    c.assets.hud_font_asset = 24;
    c.assets.color_key = 0xf81f;
    return c;
}
static int render_single(sp_entity_view *v, uint64_t tick, sp_render_command *output)
{
    sp_view_config cfg=config();
    fx_capture cap;
    sp_view_emit_context ctx;
    memset(&cap, 0, sizeof(cap));
    memset(&ctx, 0, sizeof(ctx));
    ctx.config=&cfg;
    ctx.layer=v->layer;
    ctx.tick=tick;
    ctx.run_animation=true;
    ctx.sink=collect;
    ctx.user=&cap;
    ctx.status=SP_VIEW_OK;
    if (!sp_emit_entity(v, &ctx)) return 0;
    if (cap.count == 0u) return 0;
    *output = cap.cmds[cap.count - 1u]; /* last emitted sprite command */
    return 1;
}
typedef struct score_view_capture {
    unsigned count;
    int32_t top_y;
    uint16_t color;
    int bad_op;
} score_view_capture;
/* 得分弹字改用资源包字库：每个字符一条 KEY 复制，颜色由字库颜色行（src_y）决定。 */
static bool score_sink(const sp_render_command *cmd, void *user)
{
    static const uint16_t colors[] = SP_FONT_COLORS;
    score_view_capture *capture = (score_view_capture *)user;
    const int32_t base = (int32_t)(SP_FONT_DEBUG_HEIGHT + 7u * 2u * (2u - 1u) / 2u);
    const int32_t row = (cmd->src_y - base) / (int32_t)SP_FONT_COLOR_HEIGHT;
    if (cmd->op != SP_RENDER_KEY || cmd->src_asset_id != 24u || cmd->width != 10u ||
        cmd->height != 14u || cmd->src_y < base ||
        (cmd->src_y - base) % (int32_t)SP_FONT_COLOR_HEIGHT != 0 ||
        row >= (int32_t)(sizeof(colors) / sizeof(colors[0]))) {
        capture->bad_op = 1;
    } else {
        capture->color = colors[row];
    }
    if (cmd->dst_y < capture->top_y) capture->top_y = cmd->dst_y;
    ++capture->count;
    return capture->count < 128u;
}
static int test_score_popup_glyphs(void)
{
    sp_entity_view view;
    sp_view_config cfg = config();
    sp_view_emit_context ctx;
    score_view_capture early, late, bonus;
    memset(&view, 0, sizeof(view));
    view.kind = SP_ENTITY_EXPLOSION;
    view.sprite_id = SP_SPRITE_KILL_10;
    view.layer = 7;
    view.x = 160 * SP_GAME_FIXED_ONE;
    view.y = 150 * SP_GAME_FIXED_ONE;
    memset(&ctx, 0, sizeof(ctx));
    ctx.config = &cfg;
    ctx.layer = 7;
    ctx.status = SP_VIEW_OK;
    ctx.sink = score_sink;
    memset(&early, 0, sizeof(early));
    early.top_y = INT32_MAX;
    ctx.user = &early;
    CHECK(sp_emit_entity(&view, &ctx));
    CHECK(early.count == 3u && !early.bad_op && early.color == SP_COLOR_YELLOW);
    view.animation_frame = 28;
    memset(&late, 0, sizeof(late));
    late.top_y = INT32_MAX;
    ctx.user = &late;
    CHECK(sp_emit_entity(&view, &ctx));
    CHECK(!late.bad_op && late.top_y < early.top_y && late.color != early.color);
    view.sprite_id = SP_SPRITE_KILL_30;
    view.animation_frame = 0;
    memset(&bonus, 0, sizeof(bonus));
    bonus.top_y = INT32_MAX;
    ctx.user = &bonus;
    CHECK(sp_emit_entity(&view, &ctx));
    CHECK(bonus.count == 3u && !bonus.bad_op && bonus.color == SP_COLOR_WHITE);
    return 0;
}

typedef struct hud_test_capture {
    uint32_t partial_fill, ready_fill, score_glyphs;
} hud_test_capture;
static bool hud_test_sink(const sp_render_command *command, void *arg)
{
    hud_test_capture *capture=(hud_test_capture *)arg;
    if (command->op==SP_RENDER_FILL && command->dst_y==45 &&
        command->dst_x==420 && command->height==10) {
        if (command->fill_color==UINT16_C(0x3492)) capture->partial_fill=command->width;
        if (command->fill_color==UINT16_C(0xad91)) capture->ready_fill=command->width;
    }
    /* 分数文字为字库 KEY 复制（"%08u" 共 8 字）。 */
    if (command->op==SP_RENDER_KEY && command->src_asset_id==24u && command->dst_x>=113 &&
        command->dst_x<=220 && command->dst_y>=41 && command->dst_y<=54)
        ++capture->score_glyphs;
    return true;
}
static int test_score_and_skill_hud(void)
{
    sp_view_config cfg=config();
    sp_view_emit_context ctx;
    sp_game_snapshot snap;
    hud_test_capture capture;
    memset(&ctx,0,sizeof(ctx));
    memset(&snap,0,sizeof(snap));
    memset(&capture,0,sizeof(capture));
    cfg.framebuffer_width=640;
    cfg.framebuffer_height=480;
    ctx.config=&cfg;
    ctx.sink=hud_test_sink;
    ctx.user=&capture;
    ctx.status=SP_VIEW_OK;
    snap.player_max_hp=100;
    snap.player_hp=80;
    snap.experience_to_next=10;
    snap.experience=5;
    snap.score=12345;
    snap.burst_cooldown_total=SP_BURST_COOLDOWN_TICKS;
    snap.burst_cooldown=SP_BURST_COOLDOWN_TICKS/2;
    CHECK(sp_emit_hud(&ctx,&snap));
    CHECK(capture.partial_fill==62);
    CHECK(capture.score_glyphs==8u);
    memset(&capture,0,sizeof(capture));
    snap.burst_cooldown=0;
    CHECK(sp_emit_hud(&ctx,&snap));
    CHECK(capture.ready_fill==124);
    return 0;
}

int main(void)
{
    sp_entity_view view;
    sp_render_command cmd;
    unsigned n;
    const uint32_t sizes[]={48,64,80,96,112};
    memset(&view, 0, sizeof(view));
    view.layer=4;
    view.x=150*SP_GAME_FIXED_ONE;
    view.y=160*SP_GAME_FIXED_ONE;
    view.alpha=UINT8_MAX;
    view.handle.index=1;
    view.kind=SP_ENTITY_BOLT;
    view.width=6; view.height=6;
    view.vx=SP_GAME_FIXED_ONE;
    CHECK(render_single(&view,0,&cmd));
    CHECK(cmd.op==SP_RENDER_KEY && cmd.src_asset_id==5 && cmd.width==16);
    CHECK(cmd.src_x==16 && cmd.src_y==0);
    view.sprite_id = SP_BOLT_PIERCE;
    CHECK(render_single(&view,0,&cmd));
    CHECK(cmd.src_asset_id==18 && cmd.src_x==24 && cmd.src_y==0 && cmd.width==24);
    view.sprite_id = SP_BOLT_BLAST;
    CHECK(render_single(&view,0,&cmd));
    CHECK(cmd.src_asset_id==19 && cmd.src_x==24 && cmd.src_y==0 && cmd.width==24);
    view.sprite_id = 0;
    view.vx=-SP_GAME_FIXED_ONE;
    CHECK(render_single(&view,0,&cmd) && cmd.src_y==32);
    view.vx=0; view.vy=SP_GAME_FIXED_ONE;
    CHECK(render_single(&view,0,&cmd) && cmd.src_y==16);
    view.vy=-SP_GAME_FIXED_ONE;
    CHECK(render_single(&view,0,&cmd) && cmd.src_y==48);
    view.kind=SP_ENTITY_DRONE;view.vx=view.vy=0;
    CHECK(render_single(&view,9,&cmd));
    CHECK(cmd.src_asset_id==6 && cmd.width==24 && cmd.src_x==96);
    view.kind=SP_ENTITY_SHOCKWAVE;
    for (n=0;n<5;n++) {
        view.width=view.height=(uint16_t)sizes[n];
        view.animation_frame=5;
        view.alpha=176;
        CHECK(render_single(&view,24,&cmd));
        CHECK(cmd.op==SP_RENDER_ALPHA);
        CHECK(cmd.src_asset_id==17);
        CHECK(cmd.src_x==(int32_t)(SP_BURST_DIAMETER*5u));
        CHECK(cmd.width==SP_BURST_DIAMETER && cmd.height==SP_BURST_DIAMETER);
    }
    view.kind=SP_ENTITY_EXPLOSION;
    view.layer=6;
    view.alpha=UINT8_MAX;
    view.animation_frame=3;
    view.sprite_id=SP_SPRITE_BOLT_IMPACT;
    CHECK(render_single(&view,12,&cmd));
    CHECK(cmd.src_asset_id==15 && cmd.src_x==72 && cmd.width==24);
    view.sprite_id=SP_SPRITE_DRONE_IMPACT;
    CHECK(render_single(&view,12,&cmd));
    CHECK(cmd.src_asset_id==16 && cmd.src_x==72);
    view.sprite_id=9;
    CHECK(render_single(&view,12,&cmd));
    CHECK(cmd.src_asset_id==9 && cmd.src_x==96 && cmd.width==32);
    view.sprite_id=SP_SPRITE_BLAST_EXPLOSION;
    CHECK(render_single(&view,12,&cmd));
    CHECK(cmd.src_asset_id==20 && cmd.src_x==288 && cmd.width==96);
    view.sprite_id=SP_SPRITE_PLASMA_FIELD;
    CHECK(render_single(&view,12,&cmd));
    CHECK(cmd.src_asset_id==21 && cmd.src_x==192 && cmd.width==64 && cmd.height==64);
    /* V7M/V7N accidentally drew the 288x48 legacy spider FX as 64px cells.
     * Restore the precise six-frame 48x48 asset and assert frame 5 is in-bounds. */
    view.sprite_id=SP_SPRITE_STEALTH_CLOAK_IN;
    view.animation_frame=5;
    CHECK(render_single(&view,12,&cmd));
    CHECK(cmd.src_asset_id==22 && cmd.src_x==240 && cmd.width==48 && cmd.height==48);
    view.sprite_id=SP_SPRITE_STEALTH_CLOAK_OUT;
    CHECK(render_single(&view,12,&cmd));
    CHECK(cmd.src_asset_id==23 && cmd.src_x==240 && cmd.width==48 && cmd.height==48);
    CHECK(test_score_popup_glyphs() == 0);
    CHECK(test_score_and_skill_hud() == 0);
    puts("attack fx spritesheet contract: OK");
    return 0;
}
