#include "scene.h"
#include <limits.h>

static int bounds(const engine_asset_t *assets, uint32_t asset_count,
                  const engine_instance_t *in, uint32_t width, uint32_t height,
                  uint32_t *x0, uint32_t *y0, uint32_t *x1, uint32_t *y1, uint64_t *work) {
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
    if(work && right>left && bottom>top) *work+=(uint64_t)(right-left)*(uint32_t)(bottom-top);
    uint8_t alpha = (in->flags & 1u) ? in->alpha : a->alpha;
    if (right <= left || bottom <= top || ((a->mode & 2u) && !alpha)) return 0;
    *x0 = (uint32_t)left / ENGINE_LAYOUT_TILE_SIZE;
    *y0 = (uint32_t)top / ENGINE_LAYOUT_TILE_SIZE;
    *x1 = (uint32_t)(right - 1) / ENGINE_LAYOUT_TILE_SIZE;
    *y1 = (uint32_t)(bottom - 1) / ENGINE_LAYOUT_TILE_SIZE;
    return 1;
}

int engine_tiles_begin(engine_tile_builder_t *b, const engine_asset_t *assets, uint32_t asset_count,
                       uint32_t capacity, uint32_t width, uint32_t height,
                       engine_tile_t *tiles, uint32_t tile_capacity,
                       uint32_t *references, uint32_t reference_capacity,
                       uint32_t *scratch, uint32_t scratch_words) {
    if (!b) return -2;
    b->error=-2; b->count=0; b->previous_order=0; b->total=0;
    if (!width || !height || width>65535 || height>65535 || (capacity && !assets) ||
        !tiles || !scratch || (reference_capacity && !references)) return -2;
    uint32_t columns=(width+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE;
    uint32_t ntiles=columns*((height+ENGINE_LAYOUT_TILE_SIZE-1)/ENGINE_LAYOUT_TILE_SIZE);
    if(ntiles>tile_capacity || scratch_words<ntiles || capacity>(scratch_words-ntiles)/2u) return -2;
    b->assets=assets; b->asset_count=asset_count; b->capacity=capacity;
    b->width=width; b->height=height; b->columns=columns; b->ntiles=ntiles;
    b->tiles=tiles; b->references=references; b->reference_capacity=reference_capacity;
    b->scratch=scratch; b->clipped=scratch+ntiles; b->work=(uint64_t)width*height; b->error=0;
    for(uint32_t t=0;t<ntiles;t++) scratch[t]=0;
    return 0;
}
int engine_tiles_add(engine_tile_builder_t *b, const engine_instance_t *in) {
    if(!b || !in) return -2;
    if(b->error) return b->error;
    if(b->count>=b->capacity || (b->count && in->draw_order<b->previous_order)) return b->error=-2;
    uint32_t x0,y0,x1,y1;
    int visible=bounds(b->assets,b->asset_count,in,b->width,b->height,&x0,&y0,&x1,&y1,&b->work);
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
int engine_tiles_finish(engine_tile_builder_t *b, uint32_t *reference_count, uint32_t *work_pixels,
                        engine_scene_progress_t progress, void *context) {
    if(!reference_count) return -2;
    *reference_count=0; if(work_pixels) *work_pixels=0;
    if(!b) return -2;
    if(b->error) return b->error;
    uint32_t offset=0;
    for(uint32_t t=0;t<b->ntiles;t++) {
        uint32_t count=b->scratch[t];
        b->tiles[t]=(engine_tile_t){offset,count}; b->scratch[t]=offset; offset+=count;
        if(progress && (t&31u)==31u) progress(context);
    }
    for(uint32_t i=0;i<b->count;i++) {
        uint32_t px=b->clipped[i*2u];
        if(px!=UINT32_MAX) {
            uint32_t py=b->clipped[i*2u+1u], x0=px&65535u,x1=px>>16,y0=py&65535u,y1=py>>16;
            for(uint32_t y=y0;y<=y1;y++) for(uint32_t x=x0;x<=x1;x++) b->references[b->scratch[y*b->columns+x]++]=i;
        }
        if(progress && (i&31u)==31u) progress(context);
    }
    *reference_count=offset;
    if(work_pixels) *work_pixels=b->work>UINT32_MAX ? UINT32_MAX : (uint32_t)b->work;
    return 0;
}
int engine_build_tiles(const engine_asset_t *assets, uint32_t asset_count,
                       const engine_instance_t *instances, uint32_t count,
                       uint32_t width, uint32_t height,
                       engine_tile_t *tiles, uint32_t tile_capacity,
                       uint32_t *references, uint32_t reference_capacity,
                       uint32_t *scratch, uint32_t scratch_words, uint32_t *reference_count, uint32_t *work_pixels,
                       engine_scene_progress_t progress, void *context) {
    if(!reference_count) return -2;
    *reference_count=0; if(work_pixels) *work_pixels=0;
    if(count && !instances) return -2;
    engine_tile_builder_t b;
    int error=engine_tiles_begin(&b,assets,asset_count,count,width,height,tiles,tile_capacity,
                                references,reference_capacity,scratch,scratch_words);
    if(error) return error;
    for(uint32_t i=0;i<count;i++) {
        error=engine_tiles_add(&b,instances+i);
        if(error) return error;
        if(progress && (i&31u)==31u) progress(context);
    }
    return engine_tiles_finish(&b,reference_count,work_pixels,progress,context);
}
