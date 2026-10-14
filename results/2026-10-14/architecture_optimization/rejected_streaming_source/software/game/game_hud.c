#include "game_hud.h"
#include "platform.h"

/* Original 5x7 lettering. Textures are generated once and remain immutable. */
static unsigned glyph(char c,unsigned row) {
    static const uint8_t font[26][7]={
        ['A'-'A']={14,17,17,31,17,17,17}, ['B'-'A']={30,17,17,30,17,17,30},
        ['C'-'A']={14,17,16,16,16,17,14}, ['D'-'A']={30,17,17,17,17,17,30},
        ['E'-'A']={31,16,16,30,16,16,31}, ['F'-'A']={31,16,16,30,16,16,16},
        ['J'-'A']={7,2,2,2,18,18,12}, ['L'-'A']={16,16,16,16,16,16,31},
        ['M'-'A']={17,27,21,21,17,17,17}, ['N'-'A']={17,25,25,21,19,19,17},
        ['O'-'A']={14,17,17,17,17,17,14}, ['P'-'A']={30,17,17,30,16,16,16},
        ['R'-'A']={30,17,17,30,20,18,17}, ['S'-'A']={15,16,16,14,1,1,30},
        ['T'-'A']={31,4,4,4,4,4,4}, ['U'-'A']={17,17,17,17,17,17,14},
        ['W'-'A']={17,17,17,21,21,21,10}
    };
    return c>='A' && c<='Z' && row<7 ? font[c-'A'][row] : 0;
}
int game_hud_assets(engine_asset_t *assets, void *pixels, uint32_t address,
                    uint32_t capacity, unsigned scale) {
    static const char *const labels[GAME_HUD_LABELS]={
        "RENDER FPS","PRESENT FPS","FRAMES","OBJECTS","UNDERFLOW","READ ERR"};
    if(!assets || !pixels || (scale!=1 && scale!=4) || (address&127u)) return -2;
    uint32_t used=0;
    for(unsigned row=0;row<GAME_HUD_LABELS;row++) {
        unsigned length=0; while(labels[row][length]) length++;
        unsigned w=(length*12u)/scale,h=16u/scale;
        unsigned stride=(w*2u+15u)&~15u,bytes=(stride*h+127u)&~127u;
        if(used+bytes>capacity || (uint64_t)address+used+bytes>0x10000000u) return -4;
        engine_asset_t *a=&assets[GAME_ASSET_COUNT+row];
        *a=(engine_asset_t){address+used,stride,(uint16_t)w,(uint16_t)h,
            0xf81f,ENGINE_ASSET_MODE_KEY,255,1,{0,0,0}};
        unsigned char *dest=(unsigned char *)pixels+used;
        for(unsigned i=0;i<bytes;i++) dest[i]=0;
        for(unsigned y=0;y<h;y++) for(unsigned x=0;x<w;x++) {
            unsigned sx=x*scale+scale/2u,sy=y*scale+scale/2u;
            unsigned letter=sx/12u,col=(sx%12u)/2u,r=sy/2u;
            uint16_t color=letter<length && col<5 &&
                (glyph(labels[row][letter],r)&(16u>>col)) ? 0x07ff : 0xf81f;
            dest[y*stride+x*2u]=(uint8_t)color;
            dest[y*stride+x*2u+1u]=(uint8_t)(color>>8);
        }
        used+=bytes;
    }
    return (int)used;
}
void game_hud_observe(game_hud_t *hud,const frame_record_t *r,uint32_t core_hz,uint32_t pixel_hz) {
    hud->frames=r->serial; hud->underflows=r->underflow_frames; hud->read_errors=r->read_errors;
    if(!hud->anchored) { hud->anchored=1; hud->first_present=r->presented_time; return; }
    /* Hardware busy cycles exclude CPU polling delay and display-vblank wait. */
    hud->render_sum+=r->perf[PERF_RENDER_BUSY]; hud->samples++;
    uint64_t elapsed=r->presented_time-hud->first_present;
    if(pixel_hz && elapsed>=pixel_hz && hud->render_sum) {
        hud->render_fps=(uint32_t)(((uint64_t)hud->samples*core_hz+hud->render_sum/2u)/hud->render_sum);
        hud->present_fps=(uint32_t)(((uint64_t)hud->samples*pixel_hz+elapsed/2u)/elapsed);
        hud->first_present=r->presented_time; hud->render_sum=0; hud->samples=0;
    }
}
static inline __attribute__((always_inline)) void put(engine_instance_t *v,unsigned asset,unsigned x,unsigned y,unsigned order,engine_tile_builder_t *builder) {
    engine_instance_t value={(int16_t)x,(int16_t)y,(uint16_t)asset,255,0,order,0xfe000000u+order};
    *v=value; if(builder) engine_tiles_add(builder,&value);
}
int game_hud_export(const game_hud_t *hud,engine_instance_t *out,uint32_t first,uint32_t capacity,unsigned scale, engine_tile_builder_t *builder) {
    if(!hud || !out || (scale!=1 && scale!=4)) return -2;
    if(first>capacity || capacity-first<GAME_HUD_MAX_INSTANCES) return -4;
    const uint32_t values[GAME_HUD_LABELS]={hud->render_fps,hud->present_fps,hud->frames,
        hud->objects,hud->underflows,hud->read_errors};
    static const unsigned ys[GAME_HUD_LABELS]={360,418,476,534,592,650};
    unsigned n=first;
    for(unsigned row=0;row<GAME_HUD_LABELS;row++) {
        put(out+n,GAME_ASSET_COUNT+row,1000u/scale,ys[row]/scale,n,builder); n++;
        char reverse[10]; unsigned count=0; uint32_t value=values[row];
        do { reverse[count++]=(char)(value%10u); value/=10u; } while(value);
        for(unsigned digit=0;count;digit++) {
            put(out+n,GAME_ASSET_DIGIT+(unsigned)reverse[--count],
                (1000u+digit*16u)/scale,(ys[row]+22u)/scale,n,builder); n++;
        }
    }
    return (int)n;
}
