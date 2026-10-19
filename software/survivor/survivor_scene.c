#include "survivor.h"

static const int16_t cx[16]={256,237,181,98,0,-98,-181,-237,-256,-237,-181,-98,0,98,181,237};
static const int16_t cy[16]={0,98,181,237,256,237,181,98,0,-98,-181,-237,-256,-237,-181,-98};
static const uint8_t font[36][7]={
    {14,17,19,21,25,17,14},{4,12,4,4,4,4,14},{14,17,1,2,4,8,31},
    {30,1,1,14,1,1,30},{2,6,10,18,31,2,2},{31,16,16,30,1,1,30},
    {14,16,16,30,17,17,14},{31,1,2,4,8,8,8},{14,17,17,14,17,17,14},{14,17,17,15,1,1,14},
    {14,17,17,31,17,17,17},{30,17,17,30,17,17,30},{14,17,16,16,16,17,14},
    {30,17,17,17,17,17,30},{31,16,16,30,16,16,31},{31,16,16,30,16,16,16},
    {14,17,16,23,17,17,14},{17,17,17,31,17,17,17},{14,4,4,4,4,4,14},
    {7,2,2,2,18,18,12},{17,18,20,24,20,18,17},{16,16,16,16,16,16,31},
    {17,27,21,21,17,17,17},{17,25,21,19,17,17,17},{14,17,17,17,17,17,14},
    {30,17,17,30,16,16,16},{14,17,17,17,21,18,13},{30,17,17,30,20,18,17},
    {15,16,16,14,1,1,30},{31,4,4,4,4,4,4},{17,17,17,17,17,17,14},
    {17,17,17,17,17,10,4},{17,17,17,21,21,21,10},{17,17,10,4,10,17,17},
    {17,17,10,4,4,4,4},{31,1,2,4,8,16,31}
};
static unsigned aw(unsigned a) { return a>=SV_DIGIT ? 12 : a==SV_BAR || a==SV_RED || a==SV_CYAN ? 8 : 24; }
static unsigned ah(unsigned a) { return a>=SV_DIGIT ? 16 : a==SV_BAR || a==SV_RED || a==SV_CYAN ? 8 : 24; }
static uint16_t pixel(unsigned a,int x,int y) {
    if(a>=SV_DIGIT) {
        unsigned col=(unsigned)x/2u,row=(unsigned)y/2u;int ink=0;
        if(col<5 && row<7) {
            if(a<SV_DOT) ink=(font[a-SV_DIGIT][row]>>(4-col))&1u;
            else if(a==SV_DOT) ink=row==6 && col==2;
            else if(a==SV_SLASH_CHAR) ink=col==4-row*5u/7u;
            else if(a==SV_DASH) ink=row==3;
            else if(a==SV_COLON) ink=(row==2 || row==5) && col==2;
            else if(a==SV_PLUS) ink=row==3 || (col==2 && row>0 && row<6);
        }
        return ink ? 0xffff : 0xf81f;
    }
    if(a==SV_BAR) return 0x3208;
    if(a==SV_RED) return 0xf9e7;
    if(a==SV_CYAN) return 0x2e7f;
    int dx=x-12,dy=y-12,d=dx*dx+dy*dy;
    if(a==SV_BULLET) return (dx<0 ? -dx : dx)+(dy<0 ? -dy : dy)<=5 ? 0xffe0 : 0xf81f;
    if(a==SV_AIM) return d<=9 ? 0xffff : 0xf81f;
    if(a==SV_SLASH) return d<90 && d>25 ? 0xffc0 : 0xf81f;
    if(a==SV_WAVE_DOT) return d<110 ? (d<45 ? 0xffff : 0x2e7f) : 0xf81f;
    if(a==SV_PLAYER) return (dx<0 ? -dx : dx)+(dy<0 ? -dy : dy)<=12 ? (d<40 ? 0xffff : 0x251f) : 0xf81f;
    if(d>121) return 0xf81f;
    if(a==SV_FLASH) return 0xffff;
    if(y>=8 && y<11 && (x==8 || x==15)) return 0x0841;
    return a==SV_HEAVY ? 0xfbe0 : 0x65c9;
}
int sv_assets_init(engine_asset_t *a,void *pixels,uint32_t address,uint32_t capacity) {
    uint32_t used=0;uint8_t *p=(uint8_t *)pixels;
    for(unsigned i=0;i<SV_ASSETS;i++) {
        unsigned w=aw(i),h=ah(i),stride=(w*2u+15u)&~15u,bytes=(stride*h+127u)&~127u;
        if(used+bytes>capacity) return -1;
        a[i]=(engine_asset_t){address+used,stride,(uint16_t)w,(uint16_t)h,
            0xf81f,ENGINE_ASSET_MODE_KEY,255,1,{0,0,0}};
        for(unsigned k=0;k<bytes;k++) p[used+k]=0;
        for(unsigned y=0;y<h;y++) for(unsigned x=0;x<w;x++) {
            uint16_t c=pixel(i,(int)x,(int)y);unsigned k=used+y*stride+x*2u;
            p[k]=(uint8_t)c;p[k+1]=(uint8_t)(c>>8);
        }
        used+=bytes;
    }
    return (int)used;
}
static void put(engine_instance_t *v,unsigned *n,unsigned asset,int x,int y) {
    /* The board and host fixture are little endian; issue four full-word
     * stores instead of field-sized stores into shared DDR. */
    typedef uint32_t instance_word __attribute__((may_alias));
    instance_word *p=(instance_word *)&v[*n];
    p[0]=(uint16_t)x|((uint32_t)(uint16_t)y<<16);
    p[1]=(uint16_t)asset|0x00ff0000u;p[2]=*n;p[3]=0;(*n)++;
}
static void number(engine_instance_t *v,unsigned *n,uint32_t value,unsigned digits_count,int x,int y) {
    unsigned divisor=1;
    for(unsigned i=1;i<digits_count;i++) divisor*=10;
    for(unsigned i=0;i<digits_count;i++) { put(v,n,SV_DIGIT+(value/divisor)%10u,x+(int)i*12,y);divisor/=10; }
}
static void text(engine_instance_t *v,unsigned *n,const char *s,int x,int y) {
    for(;*s;s++,x+=12) {
        unsigned a;
        if(*s>='A' && *s<='Z') a=SV_LETTER+(unsigned)(*s-'A');
        else if(*s>='0' && *s<='9') a=SV_DIGIT+(unsigned)(*s-'0');
        else if(*s=='.') a=SV_DOT;
        else if(*s=='/') a=SV_SLASH_CHAR;
        else if(*s=='-') a=SV_DASH;
        else if(*s=='+') a=SV_PLUS;
        else continue;
        put(v,n,a,x,y);
    }
}
static void fixed(engine_instance_t *v,unsigned *n,uint32_t tenths,int x,int y) {
    number(v,n,tenths/10u,3,x,y);put(v,n,SV_DOT,x+36,y);number(v,n,tenths%10u,1,x+48,y);
}
int sv_scene(const sv_game_t *g,const sv_metrics_t *m,engine_instance_t *v,uint32_t capacity) {
    if(capacity<SV_INSTANCES) return -1;
    unsigned n=0,remaining=g->enemies;
    for(unsigned i=0;i<g->target_enemies && remaining;i++) if(g->enemy[i].alive) {
        remaining--;
        const sv_enemy_t *e=&g->enemy[i];
        put(v,&n,e->flash ? SV_FLASH : e->hp>3 ? SV_HEAVY : SV_ENEMY,e->x/SV_Q-12,e->y/SV_Q-12);
    }
    for(unsigned i=0;i<SV_SHOTS;i++) if(g->shot[i].life)
        put(v,&n,SV_BULLET,g->shot[i].x/SV_Q-12,g->shot[i].y/SV_Q-12);
    if(g->melee_left) for(int i=-2;i<=2;i++) {
        unsigned d=(g->melee_dir*2u+(unsigned)(i+16))&15u;
        put(v,&n,SV_SLASH,g->x/SV_Q+cx[d]*48/256-12,g->y/SV_Q+cy[d]*48/256-12);
    }
    if(g->wave_active) for(int i=-4;i<=4;i++) {
        int d=g->wave_dir*2,along=g->wave_age*12/SV_Q;
        put(v,&n,SV_WAVE_DOT,g->wave_x/SV_Q+(cx[d]*along-cy[d]*i*16)/256-12,
            g->wave_y/SV_Q+(cy[d]*along+cx[d]*i*16)/256-12);
    }
    if(!g->dead && (g->god_mode || !g->invincible || (g->tick&4u))) put(v,&n,SV_PLAYER,g->x/SV_Q-12,g->y/SV_Q-12);
    put(v,&n,SV_AIM,g->x/SV_Q+cx[g->facing*2]*22/256-12,g->y/SV_Q+cy[g->facing*2]*22/256-12);
    text(v,&n,"FPS",16,8);fixed(v,&n,m->fps10,64,8);
    text(v,&n,"CPU MS",160,8);fixed(v,&n,m->logic_us/100u,244,8);
    text(v,&n,"BIN MS",340,8);fixed(v,&n,m->scene_us/100u,424,8);
    text(v,&n,"DRAW MS",520,8);fixed(v,&n,m->render_us/100u,616,8);
    text(v,&n,g->god_mode ? "GOD ON" : "GOD OFF",760,8);
    text(v,&n,"ENEMY",16,28);number(v,&n,g->enemies,4,88,28);text(v,&n,"/",136,28);number(v,&n,g->target_enemies,4,148,28);
    text(v,&n,"SHOT",232,28);number(v,&n,g->shots,3,292,28);
    text(v,&n,"DRAWN",364,28);number(v,&n,m->instances,4,436,28);
    text(v,&n,"KILL",532,28);number(v,&n,g->kills,6,592,28);
    text(v,&n,"TIME",700,28);number(v,&n,g->tick/SV_HZ,5,760,28);
    text(v,&n,"MISS",16,48);number(v,&n,m->repeats,7,76,48);
    text(v,&n,"ERR",196,48);number(v,&n,m->errors,5,244,48);
    text(v,&n,"STEP MS",340,48);fixed(v,&n,m->step_us/100u,436,48);
    text(v,&n,g->paused ? "PAUSE" : "PLAY",568,48);
    text(v,&n,"MELEE",16,68);fixed(v,&n,g->melee_cd*10u/(SV_HZ*SV_Q),124,68);
    text(v,&n,"FIRE",232,68);text(v,&n,"WAVE",364,68);fixed(v,&n,g->wave_cd*10u/(SV_HZ*SV_Q),448,68);
    text(v,&n,"LB -64  RB +64",580,68);
    text(v,&n,"AUTO ATTACK",784,68);
    /* Pause/death markers are intentionally plain for this prototype. */
    if(g->paused) { put(v,&n,SV_CYAN,SV_WIDTH/2-22,SV_HEIGHT/2-20);put(v,&n,SV_CYAN,SV_WIDTH/2+2,SV_HEIGHT/2-20); }
    if(g->dead) for(int i=-3;i<=3;i++) { put(v,&n,SV_RED,SV_WIDTH/2-4+i*8,SV_HEIGHT/2-4+i*8);put(v,&n,SV_RED,SV_WIDTH/2-4+i*8,SV_HEIGHT/2-4-i*8); }
    return (int)n;
}
