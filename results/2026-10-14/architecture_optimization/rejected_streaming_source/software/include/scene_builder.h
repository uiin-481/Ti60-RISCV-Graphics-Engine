#ifndef ENGINE_SCENE_BUILDER_H
#define ENGINE_SCENE_BUILDER_H
/* Included by scene.h after its types. Keep the hot producer/clip path visible
 * to the compiler: a per-object out-of-line call spills builder state and the
 * temporary instance to write-through DDR on Sapphire. */
static inline __attribute__((always_inline)) int engine_tile_bounds(const engine_asset_t *assets, uint32_t asset_count,
                  const engine_instance_t *in, uint32_t width, uint32_t height,
                  uint32_t *x0, uint32_t *y0, uint32_t *x1, uint32_t *y1, uint32_t *work) {
    if (in->asset >= asset_count || (in->flags & ~1u)) return -2;
    const engine_asset_t *a = assets + in->asset;
    if (!a->width || !a->height || a->mode > ENGINE_ASSET_MODE_KEY_ALPHA ||
        (a->address & 127u) || (a->stride & 15u) || a->stride < a->width * 2u ||
        a->reserved[0] || a->reserved[1] || a->reserved[2]) return -2;
    int32_t left = in->x, top = in->y;
    int32_t right = left + a->width, bottom = top + a->height;
    if (left < 0) left = 0;
    if (top < 0) top = 0;
    if (right > (int32_t)width) right = (int32_t)width;
    if (bottom > (int32_t)height) bottom = (int32_t)height;
    if(right>left && bottom>top) {
        uint32_t area=(uint32_t)(right-left)*(uint32_t)(bottom-top);
        *work=area>UINT32_MAX-*work ? UINT32_MAX : *work+area;
    }
    uint8_t alpha = (in->flags & 1u) ? in->alpha : a->alpha;
    if (right <= left || bottom <= top || ((a->mode & 2u) && !alpha)) return 0;
    *x0 = (uint32_t)left / ENGINE_LAYOUT_TILE_SIZE;
    *y0 = (uint32_t)top / ENGINE_LAYOUT_TILE_SIZE;
    *x1 = (uint32_t)(right - 1) / ENGINE_LAYOUT_TILE_SIZE;
    *y1 = (uint32_t)(bottom - 1) / ENGINE_LAYOUT_TILE_SIZE;
    return 1;
}

static inline __attribute__((always_inline)) int engine_tiles_add(engine_tile_builder_t *b, const engine_instance_t *in) {
    if(!b || !in) return -2;
    if(b->error) return b->error;
    if(b->count>=b->capacity || (b->count && in->draw_order<b->previous_order)) return b->error=-2;
    uint32_t x0,y0,x1,y1;
    int visible=engine_tile_bounds(b->assets,b->asset_count,in,b->width,b->height,&x0,&y0,&x1,&y1,&b->work);
    if(visible<0) return b->error=visible;
    uint32_t i=b->count++; b->previous_order=in->draw_order; b->clipped[i*2u]=UINT32_MAX;
    if(!visible) return 0;
    uint32_t added=(x1-x0+1u)*(y1-y0+1u);
    if(added>b->reference_capacity-b->total) return b->error=-4;
    b->total+=added;
    b->clipped[i*2u]=x0|(x1<<16); b->clipped[i*2u+1u]=y0|(y1<<16);
    for(uint32_t y=y0;y<=y1;y++) for(uint32_t x=x0;x<=x1;x++) ++b->scratch[y*b->columns+x];
    return 0;
}
#endif
