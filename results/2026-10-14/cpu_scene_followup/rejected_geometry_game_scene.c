#include "game_scene.h"

static const uint16_t digits[10] = {
    0x7b6f,0x2492,0x73e7,0x73cf,0x5bc9,0x79cf,0x79ef,0x7249,0x7bef,0x7bcf
}; /* 3x5, most significant pixel first. */
static uint16_t artwork(unsigned a, unsigned x, unsigned y) {
    const uint16_t key=0xf81f;
    if (a>=GAME_ASSET_MODE_NATIVE) {
        static const char labels[4][9]={"NATIVE","INTERP","PREDICT","STRESS"};
        /* Seven rows, five bits per row; original compact bitmap lettering. */
        static const uint8_t font[26][7]={
            ['A'-'A']={14,17,17,31,17,17,17}, ['C'-'A']={14,17,16,16,16,17,14},
            ['D'-'A']={30,17,17,17,17,17,30}, ['E'-'A']={31,16,16,30,16,16,31},
            ['I'-'A']={31,4,4,4,4,4,31}, ['N'-'A']={17,25,25,21,19,19,17},
            ['P'-'A']={30,17,17,30,16,16,16}, ['R'-'A']={30,17,17,30,20,18,17},
            ['S'-'A']={15,16,16,14,1,1,30}, ['T'-'A']={31,4,4,4,4,4,4},
            ['V'-'A']={17,17,17,17,17,10,4}
        };
        unsigned index=x/6,row=y/2,col=x%6;
        char c=index<8 ? labels[a-GAME_ASSET_MODE_NATIVE][index] : 0;
        return c && row<7 && col<5 && (font[c-'A'][row]&(16u>>col)) ?
            (a==GAME_ASSET_MODE_NATIVE ? 0x07e0 : 0xfd20) : key;
    }
    if (a==GAME_ASSET_BORDER) return 0x39c9;
    if (a>=GAME_ASSET_DIGIT && a<GAME_ASSET_PAUSE) {
        unsigned bit=14-(y/4)*3-x/4;
        return (digits[a-GAME_ASSET_DIGIT]>>bit)&1u ? 0xcffb : key;
    }
    if (a==GAME_ASSET_PAUSE) return (x<12 || x>=20) ? 0xffc0 : key;
    if (a==GAME_ASSET_OVER) return (x/4==y/4 || x/4+y/4==7) ? 0xf800 : key;
    if (a==GAME_ASSET_SHOT) return (x>=2 && x<6) ? 0x7fff : key;
    if (a==GAME_ASSET_PLAYER) {
        int dx=(int)x-16;
        if (dx<0) dx=-dx;
        if (y>=4 && y<29 && (unsigned)dx<=(y-4)/2+1)
            return dx<3 ? 0xffff : 0x067f;
        return key;
    }
    if (a==GAME_ASSET_BOSS) {
        int dx=(int)x-32,dy=(int)y-32;
        int d=dx*dx+dy*dy;
        return d<26*26 ? (d<16*16 ? 0xfd00 : 0x781f) : key;
    }
    int dx=(int)x-8,dy=(int)y-8,d=dx*dx+dy*dy;
    static const uint16_t colors[4]={0xfbe0,0xf928,0x27ff,0xb81f};
    if (a>=GAME_ASSET_BULLET && a<GAME_ASSET_SHOT)
        return d<=49 ? (d<9 ? 0xffff : colors[a-GAME_ASSET_BULLET]) : key;
    if (a==GAME_ASSET_LIFE) return (dx<0 ? -dx : dx)+(dy<0 ? -dy : dy)<8 ? 0x067f : key;
    return d<49 ? 0xffe0 : key;
}
int game_assets_init(engine_asset_t *assets, void *pixels, uint32_t address,
                     uint32_t capacity, unsigned scale) {
    if (!assets || !pixels || (scale!=1 && scale!=4) || (address&127u)) return -2;
    uint32_t used=0;
    for (unsigned a=0;a<GAME_ASSET_COUNT;a++) {
        unsigned w=16,h=16;
        if (a==GAME_ASSET_PLAYER || a==GAME_ASSET_PAUSE || a==GAME_ASSET_OVER) w=h=32;
        if (a==GAME_ASSET_BOSS) w=h=64;
        if (a==GAME_ASSET_SHOT) { w=8; h=24; }
        if (a>=GAME_ASSET_DIGIT && a<GAME_ASSET_PAUSE) { w=12; h=20; }
        if (a==GAME_ASSET_BORDER) { w=4; h=720; }
        if (a>=GAME_ASSET_MODE_NATIVE) { w=64; h=16; }
        w/=scale; h/=scale;
        uint32_t stride=(w*2+15u)&~15u, bytes=(stride*h+127u)&~127u;
        if (used+bytes>capacity || (uint64_t)address+used+bytes>0x10000000u) return -4;
        engine_asset_t *v=&assets[a];
        v->address=address+used; v->stride=stride; v->width=w; v->height=h;
        v->key=0xf81f; v->mode=ENGINE_ASSET_MODE_KEY; v->alpha=255; v->version=1;
        for (unsigned r=0;r<3;r++) v->reserved[r]=0;
        unsigned char *dest=(unsigned char *)pixels+used;
        for (unsigned b=0;b<bytes;b++) dest[b]=0;
        for (unsigned y=0;y<h;y++) for (unsigned x=0;x<w;x++) {
            uint16_t value=artwork(a,x*scale+scale/2,y*scale+scale/2);
            dest[y*stride+x*2]=(uint8_t)value; dest[y*stride+x*2+1]=(uint8_t)(value>>8);
        }
        used+=bytes;
    }
    return (int)used;
}
static int32_t pixel(int32_t q, unsigned scale) {
    /* Both supported scales are powers of two. Preserve floor rounding for
     * negative coordinates without a division or implementation-defined shift. */
    unsigned shift=scale==1 ? 8u : 10u;
    return q>=0 ? q>>shift : -1-(int32_t)((~(uint32_t)q)>>shift);
}
static void instance(engine_instance_t *v, unsigned a, int x, int y, unsigned order, uint32_t handle) {
    /* Four aligned stores match the little-endian command ABI. */
    typedef uint32_t instance_word_t __attribute__((__may_alias__));
    instance_word_t *words=(instance_word_t *)v;
    words[0]=(uint16_t)x | ((uint32_t)(uint16_t)y<<16);
    words[1]=(uint16_t)a | UINT32_C(0x00ff0000);
    words[2]=order; words[3]=handle;
}
int game_export(const game_t *g, const engine_asset_t *assets,
                engine_instance_t *out, uint32_t capacity, unsigned scale) {
    if (!g || !assets || !out || (scale!=1 && scale!=4)) return -2;
    /* Upper bound fits every live object plus the complete HUD. */
    if (capacity < (uint32_t)g->count+32u) return -4;
    unsigned n=0, shift=scale==1 ? 0u : 2u;
    /* Keep the few hot geometry fields together while the loop streams the
     * bullet pool and writes the DDR instance table. Asset descriptors are
     * immutable throughout one export; the emitted ABI is unchanged. */
    uint32_t dimensions[GAME_ASSET_SHOT+1u];
    for(unsigned a=GAME_ASSET_BULLET;a<=GAME_ASSET_SHOT;a++)
        dimensions[a]=(uint32_t)assets[a].width|((uint32_t)assets[a].height<<16);
#define PUT(a,x,y,h) do { instance(out+n,(a),(x),(y),n,(h)); n++; } while(0)
    if (g->boss_hp) PUT(GAME_ASSET_BOSS,448>>shift,64>>shift,0xff000001u);
    for (unsigned i=0;i<g->count;i++) {
        unsigned slot=g->active[i]; const game_bullet_t *b=&g->bullets[slot];
        unsigned a=b->kind==GAME_SHOT ? GAME_ASSET_SHOT : GAME_ASSET_BULLET+b->pattern;
        uint32_t size=dimensions[a];int width=(int)(size&65535u),height=(int)(size>>16);
        int x=pixel(b->x,scale)-width/2, y=pixel(b->y,scale)-height/2;
        /* Rendering culls only; the authoritative pool retains return bullets. */
        if (x+width<=0 || y+height<=0 || x>=(GAME_WIDTH>>shift) || y>=(GAME_HEIGHT>>shift)) continue;
        PUT(a,x,y,(b->generation<<GAME_SLOT_BITS)|slot);
    }
    if (g->status==GAME_PLAYING && (g->god_mode || !g->invincible || (g->logic_tick&4u)==0))
        PUT(GAME_ASSET_PLAYER,pixel(g->player_x,scale)-(16>>shift),pixel(g->player_y,scale)-(16>>shift),0xff000002u);
    PUT(GAME_ASSET_BORDER,960>>shift,0,0xff000003u);
    for (unsigned i=0;i<g->lives;i++) PUT(GAME_ASSET_LIFE,(1000+24*i)>>shift,40>>shift,0xff000010u+i);
    for (unsigned i=0;i<g->skills;i++) PUT(GAME_ASSET_SKILL,(1000+24*i)>>shift,80>>shift,0xff000020u+i);
    const uint32_t values[3]={g->score,g->grazes,g->boss_hp};
    for (unsigned row=0;row<3;row++) {
        uint32_t v=values[row]%1000000u, divisor=100000u;
        for (unsigned d=0;d<6;d++) {
            PUT(GAME_ASSET_DIGIT+v/divisor,(1000+d*16)>>shift,(136+row*40)>>shift,0xff000030u+row*6+d);
            v%=divisor; divisor/=10;
        }
    }
    if (g->paused || g->status==GAME_OVER)
        PUT(g->paused ? GAME_ASSET_PAUSE : GAME_ASSET_OVER,1100>>shift,40>>shift,0xff000060u);
    PUT(GAME_ASSET_MODE_NATIVE,1000>>shift,320>>shift,0xff000061u);
#undef PUT
    return (int)n;
}
