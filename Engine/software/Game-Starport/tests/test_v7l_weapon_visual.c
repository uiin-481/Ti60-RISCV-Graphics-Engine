/* V7L visual integration: actual RGB565 software renderer with authored assets.
 * With a PPM path argument, export a deterministic comparison preview. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "sp/render.h"
#include "sp/game_view.h"
#include "../platform/pc/attack_fx.h"
#include "../src/view/game_view.c"

#define W 528u
#define H 384u
static uint8_t pixels[W * H * 2u];
static sp_render_command commands[128];
static sp_render_list list;

static bool append_view(const sp_render_command *cmd, void *user)
{
    return sp_render_list_append((sp_render_list *)user, cmd) == SP_RENDER_OK;
}
static sp_texture texture(const uint8_t *pixels_in, uint32_t width, uint32_t height)
{
    sp_texture t;
    t.pixels = pixels_in;
    t.width = width; t.height = height;
    t.pitch_bytes = width * 2u; t.byte_size = (size_t)width * height * 2u;
    return t;
}
static int sprite(sp_view_emit_context *ctx, uint16_t kind, uint16_t id,
                  uint8_t layer, int x, int y, int frame)
{
    sp_entity_view v;
    memset(&v, 0, sizeof(v));
    v.kind = (sp_entity_kind)kind;
    v.sprite_id = id;
    v.layer = layer;
    v.x = x * SP_GAME_FIXED_ONE;
    v.y = y * SP_GAME_FIXED_ONE;
    v.width = 6;
    v.height = 6;
    v.alpha = 255;
    v.vx = SP_GAME_FIXED_ONE;
    v.animation_frame = (uint16_t)frame;
    v.handle.index = (uint16_t)frame; /* offset tick gives frame 0..5 */
    ctx->layer = layer;
    return sp_emit_entity(&v, ctx);
}
int main(int argc, char **argv)
{
    sp_texture textures[5];
    sp_asset_registry assets = { textures, 5u };
    sp_surface canvas = { pixels, W, H, W*2u, sizeof(pixels) };
    sp_view_config cfg;
    sp_view_emit_context ctx;
    sp_render_command fill;
    uint32_t frame, x, y;
    size_t visible[3] = {0,0,0};
    textures[0] = texture(sp_fx_bolt, 96u, 64u);
    textures[1] = texture(sp_fx_bolt_pierce, 144u, 96u);
    textures[2] = texture(sp_fx_bolt_blast, 144u, 96u);
    textures[3] = texture(sp_fx_blast_explosion, 576u, 96u);
    textures[4] = texture(sp_fx_plasma_field, 384u, 64u);
    memset(&cfg,0,sizeof(cfg));
    cfg.world_width=W;cfg.world_height=H;
    cfg.framebuffer_width=W;cfg.framebuffer_height=H;
    cfg.assets.bolt_asset=0u;
    cfg.assets.bolt_pierce_asset=1u;
    cfg.assets.bolt_blast_asset=2u;
    cfg.assets.blast_explosion_asset=3u;
    cfg.assets.plasma_field_asset=4u;
    cfg.assets.color_key=0xf81f;
    memset(&ctx,0,sizeof(ctx));
    ctx.config=&cfg;ctx.status=SP_VIEW_OK;
    ctx.sink=append_view;ctx.user=&list;ctx.run_animation=true;
    if (sp_render_list_init(&list,commands,128u)!=SP_RENDER_OK) return 1;
    memset(&fill,0,sizeof(fill));fill.op=SP_RENDER_FILL;
    fill.width=W;fill.height=H;fill.fill_color=0x0842;
    if (sp_render_list_append(&list,&fill)!=SP_RENDER_OK) return 2;
    for (frame=0;frame<6u;++frame) {
        /* Tick and per-entity seed sum to 'frame' in view.cpp modulo 6. */
        ctx.tick = 0u;
        if (!sprite(&ctx, SP_ENTITY_BOLT, SP_BOLT_PIERCE,4u,64+(int)frame*80,48, (int)frame)) return 3;
        if (!sprite(&ctx, SP_ENTITY_BOLT, SP_BOLT_BLAST,4u,64+(int)frame*80,126,(int)frame)) return 4;
        if (!sprite(&ctx, SP_ENTITY_EXPLOSION, SP_SPRITE_BLAST_EXPLOSION,6u,64+(int)frame*80,215,(int)frame)) return 5;
        if (!sprite(&ctx, SP_ENTITY_EXPLOSION, SP_SPRITE_PLASMA_FIELD,6u,64+(int)frame*80,330,(int)frame)) return 6;
    }
    if (sp_sw_execute(&canvas,&assets,&list)!=SP_RENDER_OK) {
        fprintf(stderr,"RGB565 renderer rejected sprite commands\n"); return 7;
    }
    for (y=0u;y<H;++y) for (x=0u;x<W;++x) {
        size_t ix=(size_t)(y*W+x)*2u;
        uint16_t pixel=(uint16_t)(pixels[ix]|((uint16_t)pixels[ix+1u]<<8));
        if (pixel!=0x0842) visible[y<100u?0u:y<290u?1u:2u]++;
    }
    if (visible[0]<50u || visible[1]<150u || visible[2]<50u) {
        fprintf(stderr,"RGB565 rendering produced too few visible pixels\n");return 8;
    }
    if (argc>1) {
        FILE *file=fopen(argv[1],"wb");
        if (!file) return 9;
        fprintf(file,"P6\n%u %u\n255\n",W,H);
        for (y=0u;y<H;++y) for (x=0u;x<W;++x) {
            size_t i=(size_t)(y*W+x)*2u;
            uint16_t p=(uint16_t)(pixels[i]|((uint16_t)pixels[i+1u]<<8));
            unsigned char rgb[3]={(unsigned char)(((p>>11)&31u)*255u/31u),
                (unsigned char)(((p>>5)&63u)*255u/63u),
                (unsigned char)((p&31u)*255u/31u)};
            fwrite(rgb,1u,3u,file);
        }
        fclose(file);
    }
    printf("V7L RGB565 projectile visual: %zu commands, colored pixels %zu/%zu/%zu\n",
           list.count,visible[0],visible[1],visible[2]);
    return 0;
}
