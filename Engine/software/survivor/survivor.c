#include "survivor.h"
#ifdef SV_PROFILE
uint32_t sv_profile_ticks[3];
uint32_t sv_profile_parts[4];
#endif

static const int16_t ux[8]={256,181,0,-181,-256,-181,0,181};
static const int16_t uy[8]={0,181,256,181,0,-181,-256,-181};
#define GRID_SHIFT 5
#define GRID_COLUMNS ((SV_WIDTH+28u)/(1u<<GRID_SHIFT)+1u)
#define GRID_ROWS ((SV_HEIGHT+28u)/(1u<<GRID_SHIFT)+1u)
#define GRID_LEFT (-16*SV_Q)
#define GRID_TOP (-16*SV_Q)
#define ENEMY_LEFT (-12*SV_Q)
#define ENEMY_RIGHT (((int32_t)SV_WIDTH+12)*SV_Q)
#define ENEMY_TOP (-12*SV_Q)
#define ENEMY_BOTTOM (((int32_t)SV_HEIGHT+12)*SV_Q)
#define CELL_BITS (8+GRID_SHIFT)
#define CELL_MASK ((1u<<CELL_BITS)-1u)
#define BODY_DIAMETER (22*SV_Q)
/* Eight ticks travel nominally up to 9px; integer rounding still leaves the
 * segment shorter than the 11px body radius. Sweep the entire segment so a
 * slow frame need not repeat one-tick neighbor queries. */
#define MOVE_PART (8u*SV_Q)
#define SPAWN_COLUMNS ((SV_WIDTH-12u)/22u+1u)
#define SPAWN_ROWS ((SV_HEIGHT-12u)/22u+1u)
#define SPAWN_SLOTS (2u*(SPAWN_COLUMNS+SPAWN_ROWS))
/* One local index serves movement, knockback, projectile queries and spawn. */
typedef struct {
    int16_t heads[GRID_COLUMNS*GRID_ROWS],next[SV_ENEMIES],cell[SV_ENEMIES];
    uint32_t position[SV_ENEMIES];
    uint16_t margin_x,margin_y;
} sv_workspace_t;
_Static_assert(sizeof(sv_workspace_t)<=SV_WORKSPACE_BYTES,"survivor workspace");
static sv_workspace_t *workspace;
/* Persistent geometry shadows survive reuse of the transient workspace for
 * scene binning. Only failed steering is cached; successful choices are
 * recomputed from the current target, geometry and preferred passing side. */
typedef struct { int32_t x,y;uint32_t failed_epoch,step; } sv_steer_cache_t;
static sv_steer_cache_t steer_cache[SV_ENEMIES];
static uint32_t cell_epoch[GRID_COLUMNS*GRID_ROWS];
static const sv_game_t *cache_owner;
static uint32_t geometry_epoch,cache_floor;
static unsigned shadow_limit,cache_active;
static int32_t cache_player_x,cache_player_y;
void sv_use_workspace(void *memory) { workspace=(sv_workspace_t *)memory; }
static int32_t ab(int32_t n) { return n<0 ? -n : n; }
static int32_t clamp(int32_t n,int32_t lo,int32_t hi) { return n<lo ? lo : n>hi ? hi : n; }
static int32_t length(int32_t x,int32_t y) {
    x=ab(x);y=ab(y);return x>y ? x+y/2 : y+x/2;
}
static uint32_t random_next(sv_game_t *g) {
    uint32_t x=g->rng;x^=x<<13;x^=x>>17;x^=x<<5;return g->rng=x;
}
static unsigned grid_cell(int32_t x,int32_t y) {
    return ((unsigned)(y-GRID_TOP)>>(8+GRID_SHIFT))*GRID_COLUMNS+((unsigned)(x-GRID_LEFT)>>(8+GRID_SHIFT));
}
static void clear_cache_epochs(void) {
    for(unsigned i=0;i<SV_ENEMIES;i++) steer_cache[i].failed_epoch=0;
    for(unsigned i=0;i<GRID_COLUMNS*GRID_ROWS;i++) cell_epoch[i]=0;
    geometry_epoch=cache_floor=1;
}
static uint32_t next_geometry_epoch(void) {
    /* Clearing every remembered failure before wrap makes unsigned epoch
     * comparisons exact, including an otherwise unchanged local region. */
    if(geometry_epoch==UINT32_MAX) clear_cache_epochs();
    return ++geometry_epoch;
}
static void prepare_cache(const sv_game_t *g) {
    cache_active=1;
    if(cache_owner!=g) {
        clear_cache_epochs();shadow_limit=0;cache_owner=g;
        for(unsigned i=0;i<SV_ENEMIES;i++) steer_cache[i].x=INT32_MIN;
        cache_player_x=g->x;cache_player_y=g->y;
    } else if(cache_player_x!=g->x || cache_player_y!=g->y) {
        cache_floor=next_geometry_epoch();cache_player_x=g->x;cache_player_y=g->y;
        /* Moving the target invalidates every failure. Avoid maintaining
         * unused shadows this step; the next stationary build reconciles them. */
        cache_active=0;
    }
}
static void track_geometry(unsigned i,int alive,int32_t x,int32_t y) {
    if(!cache_active) return;
    sv_steer_cache_t *entry=&steer_cache[i];
    if(alive ? entry->x==x && entry->y==y : entry->x==INT32_MIN) return;
    uint32_t epoch=next_geometry_epoch();
    if(entry->x!=INT32_MIN) cell_epoch[grid_cell(entry->x,entry->y)]=epoch;
    if(alive) cell_epoch[grid_cell(x,y)]=epoch;
    entry->x=alive ? x : INT32_MIN;entry->y=y;entry->failed_epoch=0;
    if(alive && shadow_limit<i+1u) shadow_limit=i+1u;
}
/* Coordinates retain all eight fractional bits. Cell supplies the high
 * bits; the two 13-bit in-cell offsets share one CPU-local word. */
static void read_position(unsigned i,unsigned col,unsigned row,int32_t *x,int32_t *y) {
    uint32_t packed=workspace->position[i];
    *x=GRID_LEFT+(int32_t)(col<<CELL_BITS)+(int32_t)(packed&CELL_MASK);
    *y=GRID_TOP+(int32_t)(row<<CELL_BITS)+(int32_t)(packed>>CELL_BITS);
}
static void unlink_enemy(unsigned i) {
    sv_workspace_t *w=workspace;int cell=w->cell[i];
    if(cell<0) return;
    /* Only bodies sharing this 32px cell participate in the unlink scan. */
    int16_t *link=&w->heads[cell];
    while(*link!=(int)i) link=&w->next[*link];
    *link=w->next[i];w->cell[i]=-1;
}
static void remove_enemy(unsigned i) {
    unlink_enemy(i);track_geometry(i,0,0,0);
}
static void index_enemy(unsigned i,int32_t x,int32_t y) {
    sv_workspace_t *w=workspace;unsigned cell=grid_cell(x,y);
    if(w->cell[i]!=(int)cell) {
        unlink_enemy(i);w->next[i]=w->heads[cell];
        w->heads[cell]=(int16_t)i;w->cell[i]=(int16_t)cell;
    }
    w->position[i]=((uint32_t)(x-GRID_LEFT)&CELL_MASK)|(((uint32_t)(y-GRID_TOP)&CELL_MASK)<<CELL_BITS);
    track_geometry(i,1,x,y);
}
static unsigned build_grid(const sv_game_t *g) {
    sv_workspace_t *w=workspace;prepare_cache(g);unsigned previous_limit=shadow_limit;
    for(unsigned i=0;i<GRID_COLUMNS*GRID_ROWS;i++) w->heads[i]=-1;
    for(unsigned i=0;i<SV_ENEMIES;i++) w->cell[i]=-1;
    /* Alive count is maintained by spawn/damage/population changes. Preserve
     * ascending slot order, but stop once every living enemy was indexed.
     * Nothing spawns until the end of sv_step, so its loops share this bound. */
    unsigned remaining=g->enemies,limit=0,i=0;
    for(;i<g->target_enemies && remaining;i++) {
        if(g->enemy[i].alive) {
            index_enemy(i,g->enemy[i].x,g->enemy[i].y);remaining--;limit=i+1u;
        } else track_geometry(i,0,0,0);
    }
    /* Comparing complete coordinates and live membership also detects direct
     * debug restores or host edits, without an extra invalidation API. */
    if(cache_active) {
        for(;i<previous_limit;i++) track_geometry(i,0,0,0);
        shadow_limit=limit;
    }
    return limit;
}
static int blocked(unsigned self,int32_t x,int32_t y) {
    sv_workspace_t *w=workspace;
    int x0=(clamp(x-BODY_DIAMETER,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>(8+GRID_SHIFT);
    int x1=(clamp(x+BODY_DIAMETER,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>(8+GRID_SHIFT);
    int y0=(clamp(y-BODY_DIAMETER,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>(8+GRID_SHIFT);
    int y1=(clamp(y+BODY_DIAMETER,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>(8+GRID_SHIFT);
    for(int row=y0;row<=y1;row++) for(int col=x0;col<=x1;col++)
        for(int j=w->heads[row*GRID_COLUMNS+col];j>=0;j=w->next[j]) if((unsigned)j!=self) {
            int32_t px,py;read_position((unsigned)j,(unsigned)col,(unsigned)row,&px,&py);
            int32_t dx=x-px,dy=y-py;
            if(ab(dx)<BODY_DIAMETER && ab(dy)<BODY_DIAMETER && dx*dx+dy*dy<BODY_DIAMETER*BODY_DIAMETER) return j+1;
        }
    return 0;
}
static int move_enemy(sv_game_t *g,unsigned i,int32_t x,int32_t y) {
    x=clamp(x,ENEMY_LEFT,ENEMY_RIGHT);y=clamp(y,ENEMY_TOP,ENEMY_BOTTOM);
    if(x==g->enemy[i].x && y==g->enemy[i].y) return -1;
    int hit=blocked(i,x,y);if(hit) return hit;
    g->enemy[i].x=x;g->enemy[i].y=y;index_enemy(i,x,y);return 0;
}
typedef struct { int16_t dx,dy;uint32_t distance2; } sv_neighbor_t;
static int neighbor_blocks(const sv_neighbor_t *near,int32_t mx,int32_t my) {
    /* Closest distance from a circle center to the entire Q8 segment.
     * Projection and cross fit int32; their squared products need int64.
     * Strict comparison permits exact tangency without penetration. */
    int32_t n=mx*mx+my*my,projection=-(near->dx*mx+near->dy*my);
    if(projection<=0) return near->distance2<BODY_DIAMETER*BODY_DIAMETER;
    if(projection>=n) return (int32_t)near->distance2-2*projection+n<BODY_DIAMETER*BODY_DIAMETER;
    int32_t cross=near->dx*my-near->dy*mx;
    return (int64_t)cross*cross<(int64_t)BODY_DIAMETER*BODY_DIAMETER*n;
}
static int blocked_neighbors(const sv_neighbor_t *near,unsigned count,int32_t mx,int32_t my) {
    for(unsigned k=0;k<count;k++) if(neighbor_blocks(&near[k],mx,my)) return 1;
    return 0;
}
/* Select the nearest circle blocking the desired segment, then test its
 * two tangent directions. Equal distances use coordinates for stable choice,
 * independent of grid insertion order. Reject backward motion, but allow a
 * perpendicular first step to pass a head-on blocker. Its squared target
 * distance can increase by at most the squared step length. Every accepted
 * segment obeys body separation. Return 0=stopped, 1=straight, 2=turned. */
static int steer_enemy(sv_game_t *g,unsigned i,int32_t vx,int32_t vy,unsigned allow_turn) {
    sv_enemy_t *e=&g->enemy[i];int32_t x=e->x,y=e->y,gx=g->x-x,gy=g->y-y;
    int preference=e->turn ? e->turn : (i&1u) ? -1 : 1;
    int32_t requested_x=clamp(x+vx,ENEMY_LEFT,ENEMY_RIGHT)-x;
    int32_t requested_y=clamp(y+vy,ENEMY_TOP,ENEMY_BOTTOM)-y;
    if(!requested_x && !requested_y) return 0;
    int32_t reach=BODY_DIAMETER+length(vx,vy);
    /* Tangent normalization bounds displacement by the desired octagonal
     * speed. The two-Q8 guard also covers integer length rounding.
     * The query radius stays below 32px. Nonoverlapping 11px-radius disks
     * around its neighbors lie inside a 43px disk; area bounds their count
     * below 16, well within the conservative 64-entry temporary array. */
    int32_t query=reach+2;uint32_t query2=(uint32_t)(query*query);
    sv_neighbor_t near[64];unsigned count=0;
    int x0=(clamp(x-query,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>(8+GRID_SHIFT);
    int x1=(clamp(x+query,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>(8+GRID_SHIFT);
    int y0=(clamp(y-query,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>(8+GRID_SHIFT);
    int y1=(clamp(y+query,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>(8+GRID_SHIFT);
    for(int row=y0;row<=y1;row++) for(int col=x0;col<=x1;col++)
        for(int j=workspace->heads[row*GRID_COLUMNS+col];j>=0;j=workspace->next[j]) if((unsigned)j!=i) {
            int32_t px,py;read_position((unsigned)j,(unsigned)col,(unsigned)row,&px,&py);
            int32_t dx=x-px,dy=y-py;
            uint32_t distance2=(uint32_t)(dx*dx+dy*dy);
            if(distance2<=query2) near[count++]=(sv_neighbor_t){(int16_t)dx,(int16_t)dy,distance2};
        }

    unsigned closest=count;
    for(unsigned k=0;k<count;k++) {
        if(!neighbor_blocks(&near[k],requested_x,requested_y)) continue;
        if(closest==count || near[k].distance2<near[closest].distance2 ||
           (near[k].distance2==near[closest].distance2 &&
            (near[k].dx<near[closest].dx || (near[k].dx==near[closest].dx && near[k].dy<near[closest].dy)))) closest=k;
    }
    if(closest==count) {
        e->x=x+requested_x;e->y=y+requested_y;index_enemy(i,e->x,e->y);return 1;
    }
    if(!allow_turn) return 0;
    int found=0,best_side=preference;int32_t best=INT32_MIN,bx=x,by=y;
    if(closest<count) {
        int32_t dx=near[closest].dx,dy=near[closest].dy,n=length(dx,dy),speed=length(vx,vy);
        int32_t tx=-dy*speed/n,ty=dx*speed/n;
        for(int side=-1;side<=1;side+=2) {
            int32_t sx=side*tx,sy=side*ty;
            /* Integer truncation can put a tangent just inside its blocker.
             * One outward Q8 unit on the larger normal component suffices. */
            if(dx*sx+dy*sy<0) {
                if(ab(dx)>=ab(dy)) sx+=dx<0 ? -1 : 1;
                else sy+=dy<0 ? -1 : 1;
            }
            int32_t u=clamp(x+sx,ENEMY_LEFT,ENEMY_RIGHT),v=clamp(y+sy,ENEMY_TOP,ENEMY_BOTTOM);
            int32_t mx=u-x,my=v-y,progress=2*(gx*mx+gy*my)-mx*mx-my*my;
            int direction=(vx*my-vy*mx)>=0 ? 1 : -1;
            if((!mx && !my) || gx*mx+gy*my<0 || progress<best || (progress==best && direction!=preference)) continue;
            if(blocked_neighbors(near,count,mx,my)) continue;
            found=1;best=progress;bx=u;by=v;best_side=direction;
        }
    }
    if(found) { e->x=bx;e->y=by;e->turn=(int8_t)best_side;index_enemy(i,bx,by);return 2; }
    else if(cache_active) {
        steer_cache[i].step=(uint16_t)vx|((uint32_t)(uint16_t)vy<<16);
        steer_cache[i].failed_epoch=geometry_epoch;
    }
    return 0;
}
static int32_t scaled(int32_t value,uint32_t duration) {
    return (int32_t)((int64_t)value*duration/SV_Q);
}
static int cached_steering_failure(const sv_enemy_t *e,unsigned i,int32_t vx,int32_t vy,uint32_t part) {
    if(!cache_active) return 0;
    const sv_steer_cache_t *cached=&steer_cache[i];
    if(cached->failed_epoch<cache_floor) return 0;
    /* Scale only entries that can hit. Keep both components: equal squared
     * speeds can have different integer length() and query bounds. */
    int32_t mx=scaled(vx,part),my=scaled(vy,part);
    uint32_t step=(uint16_t)mx|((uint32_t)(uint16_t)my<<16);
    if(cached->step!=step) return 0;
    if(cached->failed_epoch==geometry_epoch) return 1;
    int32_t query=BODY_DIAMETER+length(mx,my)+2;
    int x0=(clamp(e->x-query,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>CELL_BITS;
    int x1=(clamp(e->x+query,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>CELL_BITS;
    int y0=(clamp(e->y-query,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>CELL_BITS;
    int y1=(clamp(e->y+query,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>CELL_BITS;
    for(int row=y0;row<=y1;row++) for(int col=x0;col<=x1;col++)
        if(cell_epoch[row*GRID_COLUMNS+col]>cached->failed_epoch) return 0;
    return 1;
}
static int32_t lerp(int32_t a,int32_t b,uint32_t part,uint32_t whole) {
    if(!whole || part>=whole) return b;
    return !part ? a : a+(int32_t)((int64_t)(b-a)*part/whole);
}
static uint16_t countdown(uint16_t value,uint32_t duration) {
    return duration>=value ? 0 : (uint16_t)(value-duration);
}
static int path_clear(unsigned self,int32_t x,int32_t y,int32_t u,int32_t v) {
    /* A 24px conservative sweep includes the <sqrt(2)px truncation error.
     * Only proven-empty paths may bypass the precise Q8 small-step checks. */
    int x0=(clamp((x<u ? x : u)-24*SV_Q,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>CELL_BITS;
    int x1=(clamp((x>u ? x : u)+24*SV_Q,ENEMY_LEFT,ENEMY_RIGHT)-GRID_LEFT)>>CELL_BITS;
    int y0=(clamp((y<v ? y : v)-24*SV_Q,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>CELL_BITS;
    int y1=(clamp((y>v ? y : v)+24*SV_Q,ENEMY_TOP,ENEMY_BOTTOM)-GRID_TOP)>>CELL_BITS;
    for(int row=y0;row<=y1;row++) for(int col=x0;col<=x1;col++)
        for(int j=workspace->heads[row*GRID_COLUMNS+col];j>=0;j=workspace->next[j]) if((unsigned)j!=self) {
            int32_t px,py;read_position((unsigned)j,(unsigned)col,(unsigned)row,&px,&py);
            if(sv_contact((x-px)/SV_Q,(y-py)/SV_Q,(u-px)/SV_Q,(v-py)/SV_Q,24)) return 0;
        }
    return 1;
}
static void advance_enemy(sv_game_t *g,unsigned i,uint32_t duration) {
    sv_enemy_t *e=&g->enemy[i];int32_t vx=e->vx,vy=e->vy;
    int32_t distance=length(g->x-e->x,g->y-e->y),speed=e->hp>3 ? 192 : 288;
    uint32_t until_goal=((uint32_t)distance*SV_Q+(uint32_t)speed-1u)/(uint32_t)speed;
    uint32_t left=duration<until_goal ? duration : until_goal;
    if(!left) return;
    /* A stationary target can reuse failed one-tick decisions despite tiny
     * frame-duration changes. Moving targets invalidate that cache, so they
     * can use the whole bounded segment immediately. The solver is shared. */
    uint32_t first_limit=cache_active ? SV_Q : MOVE_PART;
    uint32_t firstpart=left>first_limit ? first_limit : left;
    /* An unchanged failed swept step implies a blocked long path too: the
     * conservative 24px pixel sweep contains the exact 22px Q8 segment and
     * its subpixel truncation error. The key includes both step components. */
    if(cached_steering_failure(e,i,vx,vy,firstpart)) return;
    int32_t u=e->x+scaled(vx,left),v=e->y+scaled(vy,left);
    if(left>MOVE_PART && path_clear(i,e->x,e->y,u,v)) {
        e->x=u;e->y=v;index_enemy(i,u,v);return;
    }
    unsigned turned=0,first=1;
    while(left) {
        uint32_t part=first ? firstpart : left>MOVE_PART ? MOVE_PART : left;
        first=0;
        int32_t x=e->x,y=e->y,mx=scaled(vx,part),my=scaled(vy,part);
        if(turned && 2*((g->x-x)*mx+(g->y-y)*my)<=mx*mx+my*my) break;
        int moved=steer_enemy(g,i,mx,my,!turned);
        if(!moved) break;
        if(moved==2) {
            vx=(e->x-x)*SV_Q/(int32_t)part;vy=(e->y-y)*SV_Q/(int32_t)part;turned=1;
        }
        left-=part;
    }
}
static void spawn_position(unsigned slot,int32_t *x,int32_t *y) {
    /* Visit the complete perimeter in a mixed order (37 is coprime to 138).
     * Every 24px sprite starts fully off screen, including replacements. */
    slot=slot*37u%SPAWN_SLOTS;
    if(slot<SPAWN_COLUMNS) { *x=(12+(int32_t)slot*22)*SV_Q;*y=ENEMY_TOP; }
    else if((slot-=SPAWN_COLUMNS)<SPAWN_ROWS) { *x=ENEMY_RIGHT;*y=(12+(int32_t)slot*22)*SV_Q; }
    else if((slot-=SPAWN_ROWS)<SPAWN_COLUMNS) { *x=(12+(int32_t)slot*22)*SV_Q;*y=ENEMY_BOTTOM; }
    else { slot-=SPAWN_COLUMNS;*x=ENEMY_LEFT;*y=(12+(int32_t)slot*22)*SV_Q; }
}
static int spawn_at(sv_game_t *g,unsigned i) {
    int32_t x=0,y=0;unsigned slot=g->spawn_cursor;
    for(unsigned checked=0;checked<SPAWN_SLOTS;checked++) {
        spawn_position(slot,&x,&y);slot=(slot+1u)%SPAWN_SLOTS;
        if(blocked(i,x,y)) continue;
        sv_enemy_t *e=&g->enemy[i];uint32_t r=random_next(g);
        e->x=e->old_x=x;e->y=e->old_y=y;e->vx=e->vy=0;
        e->melee_tag=e->wave_tag=0;e->hp=(r&7u) ? 3 : 5;
        e->alive=1;e->flash=0;e->turn=0;g->enemies++;g->spawn_cursor=(uint16_t)slot;
        index_enemy(i,x,y);return 1;
    }
    return 0;
}
void sv_set_population(sv_game_t *g,unsigned target) {
    if(target>SV_ENEMIES) target=SV_ENEMIES;
    for(unsigned i=target;i<g->target_enemies;i++) if(g->enemy[i].alive) {
        g->enemy[i].alive=0;g->enemies--;
    }
    g->target_enemies=(uint16_t)target;build_grid(g);
    for(unsigned i=0;i<target;i++) if(!g->enemy[i].alive && !spawn_at(g,i)) break;
    g->revision++;
}
void sv_init(sv_game_t *g,uint32_t seed) {
    volatile uint8_t *p=(volatile uint8_t *)g;
    for(unsigned i=0;i<sizeof(*g);i++) p[i]=0;
    g->rng=seed ? seed : 1;g->x=(SV_WIDTH/2)*SV_Q;g->y=(SV_HEIGHT/2)*SV_Q;g->hp=100;
    g->facing=0;g->revision=1;g->god_mode=1;
    sv_set_population(g,128);
}
int sv_contact(int32_t x0,int32_t y0,int32_t x1,int32_t y1,int32_t radius) {
    if((x0>radius && x1>radius)||(x0<-radius && x1<-radius)||
       (y0>radius && y1>radius)||(y0<-radius && y1<-radius)) return 0;
    int64_t dx=x1-x0,dy=y1-y0,r2=(int64_t)radius*radius;
    int64_t n=dx*dx+dy*dy,projection=-(int64_t)x0*dx-(int64_t)y0*dy;
    if(!n || projection<=0) return (int64_t)x0*x0+(int64_t)y0*y0<=r2;
    if(projection>=n) return (int64_t)x1*x1+(int64_t)y1*y1<=r2;
    int64_t cross=(int64_t)x0*dy-(int64_t)y0*dx;
    return cross*cross<=r2*n;
}
/* Game contact radii are 14/20 px. Reject remote pairs before a call;
 * endpoints inside the circle prove contact without the swept-distance math.
 * The radius guards bound all fast-path products to <=2*32*32. */
static inline __attribute__((always_inline)) int contact(int32_t x0,int32_t y0,int32_t x1,int32_t y1,int32_t r) {
    if((x0>r && x1>r)||(x0<-r && x1<-r)||(y0>r && y1>r)||(y0<-r && y1<-r)) return 0;
    if(r>=0 && r<=32) {
        if(x0>=-r && x0<=r && y0>=-r && y0<=r && x0*x0+y0*y0<=r*r) return 1;
        if(x1>=-r && x1<=r && y1>=-r && y1<=r && x1*x1+y1*y1<=r*r) return 1;
    }
    return sv_contact(x0,y0,x1,y1,r);
}
static void damage(sv_game_t *g,sv_enemy_t *e,unsigned value) {
    e->flash=6*SV_Q;
    if(value>=e->hp) { remove_enemy((unsigned)(e-g->enemy));e->alive=0;g->enemies--;g->kills++; }
    else e->hp=(uint16_t)(e->hp-value);
}
static unsigned fire(sv_game_t *g,int32_t origin_x,int32_t origin_y,uint32_t offset,uint32_t duration) {
    unsigned target=SV_ENEMIES;uint32_t best=UINT32_MAX;
    unsigned remaining=g->enemies;
    for(unsigned i=0;i<g->target_enemies && remaining;i++) if(g->enemy[i].alive) {
        remaining--;
        int32_t x=(lerp(g->enemy[i].old_x,g->enemy[i].x,offset,duration)-origin_x)/SV_Q;
        int32_t y=(lerp(g->enemy[i].old_y,g->enemy[i].y,offset,duration)-origin_y)/SV_Q;
        uint32_t distance=(uint32_t)(x*x+y*y);
        if(distance<best) { best=distance;target=i; }
    }
    if(target==SV_ENEMIES) return SV_SHOTS;
    for(unsigned i=0;i<SV_SHOTS;i++) if(!g->shot[i].life) {
        const sv_enemy_t *e=&g->enemy[target];
        int32_t ex=lerp(e->old_x,e->x,offset,duration),ey=lerp(e->old_y,e->y,offset,duration);
        int32_t dx=ex-origin_x,dy=ey-origin_y;
        /* Two integer lead estimates; no continuously homing projectiles. */
        for(unsigned k=0;k<2;k++) {
            int32_t ticks=length(dx,dy)/(12*SV_Q);
            dx=ex+e->vx*ticks-origin_x;dy=ey+e->vy*ticks-origin_y;
        }
        int32_t n=length(dx,dy);
        if(!n) { dx=ux[g->facing];dy=uy[g->facing];n=256; }
        sv_shot_t *s=&g->shot[i];s->x=origin_x;s->y=origin_y;
        /* |dx/dy| < 600000 in the bounded arena, including separation and both lead
         * estimates: product with 3072 is below INT32_MAX. */
        s->vx=dx*(12*SV_Q)/n;
        s->vy=dy*(12*SV_Q)/n;
        s->life=100*SV_Q;g->shots++;g->shots_fired++;return i;
    }
    return SV_SHOTS;
}
static unsigned shot_contact(const sv_game_t *g,const sv_shot_t *s,int32_t x,int32_t y,
                             uint32_t start,uint32_t end,uint32_t duration) {
    const sv_workspace_t *grid=workspace;
    /* Use the measured maximum displacement in this step, including
     * projection and wave knockback; no fixed-speed broad-phase assumption. */
    int x0=(clamp((x<s->x ? x : s->x)/SV_Q-grid->margin_x,ENEMY_LEFT/SV_Q,ENEMY_RIGHT/SV_Q)-GRID_LEFT/SV_Q)>>GRID_SHIFT;
    int x1=(clamp((x>s->x ? x : s->x)/SV_Q+grid->margin_x,ENEMY_LEFT/SV_Q,ENEMY_RIGHT/SV_Q)-GRID_LEFT/SV_Q)>>GRID_SHIFT;
    int y0=(clamp((y<s->y ? y : s->y)/SV_Q-grid->margin_y,ENEMY_TOP/SV_Q,ENEMY_BOTTOM/SV_Q)-GRID_TOP/SV_Q)>>GRID_SHIFT;
    int y1=(clamp((y>s->y ? y : s->y)/SV_Q+grid->margin_y,ENEMY_TOP/SV_Q,ENEMY_BOTTOM/SV_Q)-GRID_TOP/SV_Q)>>GRID_SHIFT;
    unsigned hit=SV_ENEMIES;int32_t earliest=INT32_MAX;
    for(int row=y0;row<=y1;row++) for(int col=x0;col<=x1;col++)
        for(int j=grid->heads[row*GRID_COLUMNS+col];j>=0;j=grid->next[j]) if(g->enemy[j].alive) {
            const sv_enemy_t *e=&g->enemy[j];
            int32_t x0=lerp(e->old_x,e->x,start,duration),y0=lerp(e->old_y,e->y,start,duration);
            int32_t x1=lerp(e->old_x,e->x,end,duration),y1=lerp(e->old_y,e->y,end,duration);
            if(contact((x-x0)/SV_Q,(y-y0)/SV_Q,(s->x-x1)/SV_Q,(s->y-y1)/SV_Q,14)) {
                int32_t along=((x0-x)/SV_Q)*(s->vx/SV_Q)+((y0-y)/SV_Q)*(s->vy/SV_Q);
                /* Reproduce the original ascending-array tie break. */
                if(along<earliest || (along==earliest && (unsigned)j<hit)) { earliest=along;hit=(unsigned)j; }
            }
        }
    return hit;
}
/* Clip a segment's parameter interval to one nonnegative linear plane. */
static int clip_plane(int32_t a,int32_t b,uint32_t *lo,uint32_t *hi) {
    if(a<0 && b<0) return 0;
    if(a<0) {
        uint32_t d=(uint32_t)(b-a),t=(uint32_t)(((uint64_t)(uint32_t)-a*65536u+d-1u)/d);
        if(t>*lo) *lo=t;
    } else if(b<0) {
        uint32_t t=(uint32_t)((uint64_t)(uint32_t)a*65536u/(uint32_t)(a-b));
        if(t<*hi) *hi=t;
    }
    return *lo<=*hi;
}
static int melee_contact(int32_t x0,int32_t y0,int32_t x1,int32_t y1,unsigned dir) {
    x0/=SV_Q;y0/=SV_Q;x1/=SV_Q;y1/=SV_Q;
    if(!contact(x0,y0,x1,y1,64)) return 0;
    int32_t f0=x0*ux[dir]+y0*uy[dir],s0=x0*uy[dir]-y0*ux[dir];
    int32_t f1=x1*ux[dir]+y1*uy[dir],s1=x1*uy[dir]-y1*ux[dir];
    uint32_t lo=0,hi=65536;
    if(!clip_plane(f0-s0,f1-s1,&lo,&hi) || !clip_plane(f0+s0,f1+s1,&lo,&hi)) return 0;
    return contact(lerp(x0,x1,lo,65536),lerp(y0,y1,lo,65536),
                   lerp(x0,x1,hi,65536),lerp(y0,y1,hi,65536),64);
}
static int wave_contact(const sv_game_t *g,const sv_enemy_t *e,uint32_t from,uint32_t to,
                        uint32_t start,uint32_t end,uint32_t duration) {
    int32_t x0=(lerp(e->old_x,e->x,start,duration)-g->wave_x)/SV_Q;
    int32_t y0=(lerp(e->old_y,e->y,start,duration)-g->wave_y)/SV_Q;
    int32_t x1=(lerp(e->old_x,e->x,end,duration)-g->wave_x)/SV_Q;
    int32_t y1=(lerp(e->old_y,e->y,end,duration)-g->wave_y)/SV_Q;
    unsigned dir=g->wave_dir;
    int32_t f0=(x0*ux[dir]+y0*uy[dir])/256-(int32_t)(from*12u/SV_Q);
    int32_t f1=(x1*ux[dir]+y1*uy[dir])/256-(int32_t)(to*12u/SV_Q);
    int32_t s0=(x0*uy[dir]-y0*ux[dir])/256,s1=(x1*uy[dir]-y1*ux[dir])/256;
    uint32_t lo=0,hi=65536;
    return clip_plane(f0+16,f1+16,&lo,&hi) && clip_plane(16-f0,16-f1,&lo,&hi) &&
           clip_plane(s0+76,s1+76,&lo,&hi) && clip_plane(76-s0,76-s1,&lo,&hi);
}
static void wave_damage(sv_game_t *g,sv_enemy_t *e) {
    e->wave_tag=g->wave_casts;damage(g,e,3);
    if(e->alive) for(unsigned k=0;k<8;k++)
        if(move_enemy(g,(unsigned)(e-g->enemy),e->x+ux[g->wave_dir]*4,e->y+uy[g->wave_dir]*4)) break;
}
static void advance_shot(sv_game_t *g,unsigned i,uint32_t start,uint32_t end,uint32_t duration) {
    sv_shot_t *s=&g->shot[i];uint32_t flight=end-start;
    if(flight>s->life) { flight=s->life;end=start+flight; }
    int32_t x=s->x,y=s->y;s->x+=scaled(s->vx,flight);s->y+=scaled(s->vy,flight);
    unsigned hit=shot_contact(g,s,x,y,start,end,duration);
    if(hit<SV_ENEMIES) { damage(g,&g->enemy[hit],1);s->life=0; }
    else if(s->x<0 || s->y<0 || s->x>(int)SV_WIDTH*SV_Q || s->y>(int)SV_HEIGHT*SV_Q) s->life=0;
    else s->life=(uint16_t)(s->life-flight);
    if(!s->life) g->shots--;
}
void sv_step(sv_game_t *g,uint32_t held,uint32_t pressed,uint32_t duration) {
    if(pressed&SV_RESTART) { unsigned target=g->target_enemies;sv_init(g,20261016u);sv_set_population(g,target);return; }
    unsigned was_paused=g->paused;
    if(pressed&SV_PAUSE) { g->paused^=1;g->revision++; }
    if(g->paused || g->dead) return;
    if(was_paused) duration=0;
    unsigned fraction=(duration&255u)+g->time_fraction;
    g->tick+=(duration>>8)+(fraction>>8);g->time_fraction=(uint8_t)fraction;g->revision++;
    int dx=!!(held&SV_RIGHT)-!!(held&SV_LEFT),dy=!!(held&SV_DOWN)-!!(held&SV_UP);
    int32_t old_x=g->x,old_y=g->y,speed=(dx && dy) ? 724 : 1024;
    int64_t px=(int64_t)g->x+(int64_t)dx*speed*duration/SV_Q;
    int64_t py=(int64_t)g->y+(int64_t)dy*speed*duration/SV_Q;
    const int32_t right=((int32_t)SV_WIDTH-16)*SV_Q,bottom=((int32_t)SV_HEIGHT-16)*SV_Q;
    g->x=(int32_t)(px<16*SV_Q ? 16*SV_Q : px>right ? right : px);
    g->y=(int32_t)(py<112*SV_Q ? 112*SV_Q : py>bottom ? bottom : py);
    if(dx || dy) g->facing=(uint8_t)(dy>0 ? (dx>0 ? 1 : dx<0 ? 3 : 2) :
        dy<0 ? (dx>0 ? 7 : dx<0 ? 5 : 6) : dx>0 ? 0 : 4);
    uint64_t fire_due=g->fire_cd,melee_due=g->melee_cd,wave_due=g->wave_cd;
    uint32_t melee_time=g->melee_left,wave_from=g->wave_age;
    if(melee_time>duration) melee_time=duration;
    uint32_t wave_to=wave_from+duration;
    if(wave_to>28u*SV_Q || wave_to<wave_from) wave_to=28u*SV_Q;
    g->invincible=countdown(g->invincible,duration);g->fire_cd=countdown(g->fire_cd,duration);
    g->melee_cd=countdown(g->melee_cd,duration);g->wave_cd=countdown(g->wave_cd,duration);
#ifdef SV_PROFILE
    uint32_t stage0=sv_profile_clock();
#endif
    unsigned enemy_limit=build_grid(g);
#ifdef SV_PROFILE
    uint32_t indexed=sv_profile_clock();
#endif
    /* Each movement only reads other positions from the live grid. Capture
     * this body's old position, compute its intent and move it while its DDR
     * cache line is resident; combat and projectile sweeps follow all moves. */
    for(unsigned i=0;i<enemy_limit;i++) if(g->enemy[i].alive) {
        sv_enemy_t *e=&g->enemy[i];e->old_x=e->x;e->old_y=e->y;
        int32_t x=g->x-e->x,y=g->y-e->y,n=length(x,y),velocity=e->hp>3 ? 192 : 288;
        if(velocity>n) velocity=n;
        e->vx=n ? x*velocity/n : 0;e->vy=n ? y*velocity/n : 0;e->flash=countdown(e->flash,duration);
        advance_enemy(g,i,duration);
        e->vx=duration && duration<=INT32_MAX ? (e->x-e->old_x)*SV_Q/(int32_t)duration : 0;
        e->vy=duration && duration<=INT32_MAX ? (e->y-e->old_y)*SV_Q/(int32_t)duration : 0;
    }
#ifdef SV_PROFILE
    uint32_t separated=sv_profile_clock();
    /* Direction setup and crowd movement are now one measured pass. */
    sv_profile_parts[0]=0;sv_profile_parts[1]=indexed-stage0;
    sv_profile_parts[2]=separated-indexed;
#endif
    for(unsigned i=0;i<enemy_limit;i++) if(g->enemy[i].alive) {
        sv_enemy_t *e=&g->enemy[i];
        if(g->melee_left && e->melee_tag!=g->melee_casts && melee_contact(
            e->old_x-old_x,e->old_y-old_y,
            lerp(e->old_x,e->x,melee_time,duration)-lerp(old_x,g->x,melee_time,duration),
            lerp(e->old_y,e->y,melee_time,duration)-lerp(old_y,g->y,melee_time,duration),g->melee_dir)) {
            e->melee_tag=g->melee_casts;damage(g,e,2);
        }
        if(e->alive && g->wave_active && e->wave_tag!=g->wave_casts &&
           wave_contact(g,e,wave_from,wave_to,0,wave_to-wave_from,duration)) wave_damage(g,e);
        if(e->alive && contact((e->old_x-old_x)/SV_Q,(e->old_y-old_y)/SV_Q,
                              (e->x-g->x)/SV_Q,(e->y-g->y)/SV_Q,20)) {
            g->contacts++;
            if(!g->god_mode && !g->invincible) {
                g->hp=(uint16_t)(g->hp>10 ? g->hp-10 : 0);g->invincible=45*SV_Q;
                if(!g->hp) g->dead=1;
            }
        }
    }
    g->melee_left=countdown(g->melee_left,duration);
    if(g->wave_active) { g->wave_age=(uint16_t)wave_to;if(wave_to==28u*SV_Q) g->wave_active=0; }
    /* Schedule casts on the elapsed-time axis, retaining the cooldown phase.
     * A long frame checks each attack's active interval without rebuilding
     * the grid or repeating the enemy movement pass. */
    for(;melee_due<=duration;melee_due+=24*SV_Q) {
        uint32_t start=(uint32_t)melee_due,end=start+9*SV_Q;
        if(end<start || end>duration) end=duration;
        g->melee_casts++;g->melee_dir=g->facing;g->melee_left=(uint16_t)(9*SV_Q-(end-start));
        for(unsigned i=0;i<enemy_limit;i++) if(g->enemy[i].alive) {
            sv_enemy_t *e=&g->enemy[i];
            if(melee_contact(
                lerp(e->old_x,e->x,start,duration)-lerp(old_x,g->x,start,duration),
                lerp(e->old_y,e->y,start,duration)-lerp(old_y,g->y,start,duration),
                lerp(e->old_x,e->x,end,duration)-lerp(old_x,g->x,end,duration),
                lerp(e->old_y,e->y,end,duration)-lerp(old_y,g->y,end,duration),g->melee_dir)) {
                e->melee_tag=g->melee_casts;damage(g,e,2);
            }
        }
    }
    g->melee_cd=(uint16_t)(melee_due-duration);
    for(;wave_due<=duration;wave_due+=150*SV_Q) {
        uint32_t start=(uint32_t)wave_due,age=duration-start;
        if(age>28*SV_Q) age=28*SV_Q;
        g->wave_casts++;g->wave_dir=g->facing;
        g->wave_x=lerp(old_x,g->x,start,duration);g->wave_y=lerp(old_y,g->y,start,duration);
        g->wave_age=(uint16_t)age;g->wave_active=age<28*SV_Q;
        for(unsigned i=0;i<enemy_limit;i++) if(g->enemy[i].alive) {
            sv_enemy_t *e=&g->enemy[i];
            if(wave_contact(g,e,0,age,start,start+age,duration)) wave_damage(g,e);
        }
    }
    g->wave_cd=(uint16_t)(wave_due-duration);
#ifdef SV_PROFILE
    uint32_t stage1=sv_profile_clock();sv_profile_parts[3]=stage1-separated;
#endif
    if(g->shots || fire_due<=duration) {
        workspace->margin_x=workspace->margin_y=16;
        for(unsigned i=0;i<enemy_limit;i++) if(g->enemy[i].alive) {
            unsigned x=16u+(unsigned)(ab(g->enemy[i].x-g->enemy[i].old_x)+SV_Q-1)/SV_Q;
            unsigned y=16u+(unsigned)(ab(g->enemy[i].y-g->enemy[i].old_y)+SV_Q-1)/SV_Q;
            if(x>workspace->margin_x) workspace->margin_x=(uint16_t)x;
            if(y>workspace->margin_y) workspace->margin_y=(uint16_t)y;
        }
    }
    for(unsigned i=0;i<SV_SHOTS;i++) if(g->shot[i].life) advance_shot(g,i,0,duration,duration);
    while(fire_due<=duration) {
        uint32_t start=(uint32_t)fire_due;
        unsigned shot=fire(g,lerp(old_x,g->x,start,duration),lerp(old_y,g->y,start,duration),start,duration);
        if(shot==SV_SHOTS) { g->fire_cd=0;break; }
        advance_shot(g,shot,start,duration,duration);
        fire_due+=9*SV_Q;g->fire_cd=(uint16_t)(fire_due-duration);
    }
#ifdef SV_PROFILE
    uint32_t stage2=sv_profile_clock();
#endif
    for(unsigned i=0;i<g->target_enemies;i++) if(!g->enemy[i].alive && !spawn_at(g,i)) break;
#ifdef SV_PROFILE
    sv_profile_ticks[0]=stage1-stage0;sv_profile_ticks[1]=stage2-stage1;
    sv_profile_ticks[2]=sv_profile_clock()-stage2;
#endif
}
