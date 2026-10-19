#include "game_visual.h"
static int32_t pixel(int32_t q,unsigned scale) {
    int64_t d=(int64_t)GAME_Q*scale;
    return (int32_t)(q>=0 ? q/d : -((-(int64_t)q+d-1)/d));
}
void game_visual_init(game_visual_history_t *h,game_visual_snapshot_t *a,game_visual_snapshot_t *b) {
    h->previous=a; h->current=b; h->valid=0;
}
void game_visual_capture(game_visual_history_t *h,const game_t *g) {
    game_visual_snapshot_t *next=h->previous; h->previous=h->current; h->current=next;
    next->input_tick=g->input_tick; next->logic_tick=g->logic_tick;
    for(unsigned slot=0;slot<GAME_CAPACITY;slot++) next->objects[slot].alive=0;
    for(unsigned i=0;i<g->count;i++) {
        unsigned slot=g->active[i]&GAME_SLOT_MASK;
        const game_bullet_t *b=&g->bullets[i]; game_visual_object_t *o=&next->objects[slot];
        o->x=b->x; o->y=b->y; o->vx=b->vx; o->vy=b->vy;
        o->handle=game_handle_at(g,i); o->alive=1; o->kind=b->kind;
        o->predictable=b->behavior==GAME_LINEAR && b->kind==GAME_SHOT;
    }
    if(h->valid<2) h->valid++;
}
int game_visual_apply(const game_visual_history_t *h,const game_t *g,const engine_asset_t *assets,
    engine_instance_t *out,uint32_t count,uint32_t kind,uint32_t fraction,unsigned scale,game_visual_stats_t *stats) {
    if(!h || !g || !assets || !out || !stats || (scale!=1 && scale!=4) || fraction>65536u || kind>FRAME_PREDICTED) return -2;
    stats->changed=0; stats->max_error_q8=0;
    if(kind==FRAME_NATIVE) return 0;
    if(h->valid<2) return -1;
    uint32_t steps=h->current->logic_tick-h->previous->logic_tick;
    if(g->paused || g->status!=GAME_PLAYING ||
       h->current->input_tick!=g->input_tick || h->current->logic_tick!=g->logic_tick ||
       !steps || steps>(kind==FRAME_INTERPOLATED ? 2u : 1u) ||
       h->current->input_tick!=h->previous->input_tick+steps) return -1;
    for(uint32_t i=0;i<count;i++) {
        engine_instance_t *v=&out[i];
        if(v->asset!=GAME_ASSET_SHOT) continue;
        unsigned slot=v->object_handle&GAME_SLOT_MASK;
        const game_visual_object_t *a=&h->previous->objects[slot],*b=&h->current->objects[slot];
        if(!a->alive || !b->alive || a->handle!=b->handle || b->handle!=v->object_handle ||
           !a->predictable || !b->predictable || a->vx!=b->vx || a->vy!=b->vy ||
           (int64_t)b->x-a->x!=(int64_t)b->vx*steps || (int64_t)b->y-a->y!=(int64_t)b->vy*steps) continue;
        int64_t x,y;
        if(kind==FRAME_INTERPOLATED) {
            x=a->x+((int64_t)b->x-a->x)*fraction/65536;
            y=a->y+((int64_t)b->y-a->y)*fraction/65536;
        } else {
            x=b->x+(int64_t)b->vx*fraction/65536;
            y=b->y+(int64_t)b->vy*fraction/65536;
        }
        if(x<INT32_MIN || x>INT32_MAX || y<INT32_MIN || y>INT32_MAX) continue;
        int32_t px=pixel((int32_t)x,scale)-assets[v->asset].width/2;
        int32_t py=pixel((int32_t)y,scale)-assets[v->asset].height/2;
        if(px<INT16_MIN || px>INT16_MAX || py<INT16_MIN || py>INT16_MAX) continue;
        uint32_t dx=(uint32_t)(x>b->x ? x-b->x : b->x-x),dy=(uint32_t)(y>b->y ? y-b->y : b->y-y);
        uint32_t error=dx>dy ? dx : dy; /* L-infinity display/authority distance */
        if(error>stats->max_error_q8) stats->max_error_q8=error;
        if(v->x!=px || v->y!=py) { v->x=(int16_t)px; v->y=(int16_t)py; stats->changed++; }
    }
    return 0;
}
