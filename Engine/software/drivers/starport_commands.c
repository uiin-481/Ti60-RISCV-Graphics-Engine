#include "starport_commands.h"

int starport_prepare_sprite_bounds(const sp_texture *textures,starport_sprite_bounds *bounds)
{
    /* Authored square animation cells; background/UI/font regions are not cells. */
    static const uint16_t side[SP_TEXTURE_COUNT]={
        [ASSET_PLAYER]=32,[ASSET_CHASER]=32,[ASSET_SPRINTER]=32,
        [ASSET_SPRINTER_WARNING_FX]=32,[ASSET_ARMORED]=48,[ASSET_ARMORED_LASER]=48,
        [ASSET_BOLT]=24,[ASSET_DRONE]=24,[ASSET_SHOCKWAVE]=48,[ASSET_XP]=8,
        [ASSET_EXPLOSION]=32,[ASSET_SHIELD]=24,[ASSET_WAVE_64]=64,[ASSET_WAVE_80]=80,
        [ASSET_WAVE_96]=96,[ASSET_WAVE_112]=112,[ASSET_BOLT_IMPACT]=24,[ASSET_DRONE_IMPACT]=24,
        [ASSET_BURST_WAVE]=320,[ASSET_BOLT_PIERCE]=36,[ASSET_BOLT_BLAST]=36,
        [ASSET_STEALTH_WALK]=40,[ASSET_STEALTH_STATES]=40,[ASSET_STEALTH_CLOAK_IN]=48,
        [ASSET_STEALTH_CLOAK_OUT]=48,[ASSET_ARMORED_WARNING]=48,[ASSET_ARMORED_SHIELD_FX]=32,
        [ASSET_BLAST_EXPLOSION]=96,[ASSET_PLASMA_FIELD]=64,
        [ASSET_BOSS_BULLETS]=24,[ASSET_BOSS_LASER_FX]=32,[ASSET_PLAYER_DASH_FX]=64,
        [ASSET_MAP_PREFABS]=160,[ASSET_MAP_TOTEMS]=160,[ASSET_DIVINE_FEATHER]=24
    };
    unsigned used=0;
    if(!textures || !bounds) return -1;
    for(unsigned asset=0;asset<SP_TEXTURE_COUNT;++asset) {
        const sp_texture *t=&textures[asset];
        unsigned n=side[asset];
        bounds->side[asset]=(uint16_t)n;
        bounds->first[asset]=(uint16_t)used;
        bounds->columns[asset]=0;
        bounds->reciprocal[asset]=0;
        if(!n) continue;
        bounds->reciprocal[asset]=(UINT32_C(65536)+n-1u)/n;
        if(!t->pixels || !t->width || !t->height || t->width%n || t->height%n ||
           t->pitch_bytes<(uint64_t)t->width*2u ||
           (uint64_t)(t->height-1u)*t->pitch_bytes+(uint64_t)t->width*2u>t->byte_size) return -2;
        unsigned columns=t->width/n,rows=t->height/n;
        if(columns>UINT16_MAX || rows>STARPORT_SPRITE_FRAME_CAPACITY/columns ||
           columns*rows>STARPORT_SPRITE_FRAME_CAPACITY-used) return -3;
        bounds->columns[asset]=(uint16_t)columns;
        for(unsigned row=0;row<rows;++row) for(unsigned col=0;col<columns;++col) {
            unsigned top=n,bottom=0;
            for(unsigned y=0;y<n;++y) {
                const uint8_t *p=t->pixels+(size_t)(row*n+y)*t->pitch_bytes+col*n*2u;
                for(unsigned x=0;x<n;++x) {
                    uint16_t color=(uint16_t)((uint16_t)p[2u*x]|(uint16_t)p[2u*x+1u]<<8);
                    if(color!=SP_COLOR_KEY) {
                        if(top==n) top=y;
                        bottom=y+1u;
                        break;
                    }
                }
            }
            bounds->frames[used++]=(starport_sprite_rows){
                (uint16_t)(top==n ? 0u : top),(uint16_t)(top==n ? 0u : bottom-top)};
        }
    }
    return 0;
}

int starport_encode_rect(const sp_render_command *c,const sp_texture *textures,
                         const starport_sprite_bounds *bounds,uint32_t *checked,
                         engine_rect_command_t *output)
{
    if(c->op<SP_RENDER_FILL || c->op>SP_RENDER_ALPHA || c->flags>1u ||
       (c->flags && c->op!=SP_RENDER_ALPHA) || c->width>65535 || c->height>65535) return -2;
    /* 逐字段赋值（不先清零整条命令）：线协议命令在 DDR 中，每字只写一次。 */
    engine_rect_command_t r;
    r.op=(uint32_t)c->op;r.flags=c->flags;
    r.source=0;r.source_stride=0;r.source_width=0;r.source_height=0;
    r.source_x=c->src_x;r.source_y=c->src_y;
    r.destination_x=c->dst_x;r.destination_y=c->dst_y;
    r.width=c->width;r.height=c->height;r.color=c->fill_color;r.key=c->color_key;r.alpha=c->alpha;
    r.reserved=0;
    if(c->op!=SP_RENDER_FILL) {
        if(c->src_asset_id>=SP_TEXTURE_COUNT) return -3;
        const sp_texture *t=&textures[c->src_asset_id];
        uintptr_t address=(uintptr_t)t->pixels;
        uint32_t bit=UINT32_C(1)<<(c->src_asset_id%32u);
        /* Texture metadata is immutable throughout this conversion. */
        if(!(checked[c->src_asset_id/32u]&bit)) {
            uint64_t span=(uint64_t)(t->height ? t->height-1u : 0u)*t->pitch_bytes+(uint64_t)t->width*2u;
            if(!t->width || !t->height || t->width>65535 || t->height>65535 ||
               t->pitch_bytes<t->width*2u || ((address|t->pitch_bytes)&1u) ||
               address>=0x10000000u || span>t->byte_size || (uint64_t)address+span>0x10000000u) return -4;
            checked[c->src_asset_id/32u]|=bit;
        }
        r.source=(uint32_t)address;r.source_stride=t->pitch_bytes;
        r.source_width=t->width;r.source_height=t->height;
        unsigned side=bounds->side[c->src_asset_id];
        /* 纹理宽高不超过 65535（上面已校验），src 坐标落在纹理内即 <65536。 */
        uint32_t column=0,row=0;
        if(side && c->width==side && c->height==side && c->color_key==SP_COLOR_KEY &&
           (c->op==SP_RENDER_KEY || (c->op==SP_RENDER_ALPHA && c->flags==SP_RENDER_FLAG_KEY_ENABLE)) &&
           c->src_x>=0 && c->src_y>=0 && (uint32_t)c->src_x<t->width && (uint32_t)c->src_y<t->height &&
           (column=((uint32_t)c->src_x*bounds->reciprocal[c->src_asset_id])>>16)*side==(uint32_t)c->src_x &&
           (row=((uint32_t)c->src_y*bounds->reciprocal[c->src_asset_id])>>16)*side==(uint32_t)c->src_y) {
            unsigned frame=bounds->first[c->src_asset_id]+row*bounds->columns[c->src_asset_id]+column;
            const starport_sprite_rows *crop=&bounds->frames[frame];
            if((int64_t)c->dst_y+crop->top<=INT32_MAX) {
                r.source_y+=crop->top;r.destination_y+=crop->top;r.height=crop->height;
            }
        }
    }
    *output=r;
    return 0;
}

int starport_encode_rects(const sp_render_list *list,const sp_texture *textures,
                          const starport_sprite_bounds *bounds,
                          engine_rect_command_t *output,size_t capacity)
{
    uint32_t checked[STARPORT_TEXTURE_CHECK_WORDS]={0};
    if(!list || !textures || !bounds || !output || list->status!=SP_RENDER_OK || !list->count ||
       list->count>capacity || list->count>ENGINE_LAYOUT_RECT_LIST_MAX) return -1;
    for(size_t i=0;i<list->count;i++) {
        int status=starport_encode_rect(&list->commands[i],textures,bounds,checked,&output[i]);
        if(status) return status;
    }
    return 0;
}
