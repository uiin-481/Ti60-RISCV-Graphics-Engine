/* V55 geometry and safety of the actual all-around curtain. The simulation
 * stays integer-only; test-side atan2 independently measures emitted vectors. */
#include <stdio.h>
#include <string.h>
#include <math.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"

#define CHECK(x) do { if(!(x)){fprintf(stderr,"V55 curtain line %d: %s\n",__LINE__,#x);return 1;} } while(0)
#define Q(x) ((sp_fixed)((x)*SP_GAME_FIXED_ONE))
#define PI_D 3.14159265358979323846
static SP_ALIGNAS_16 unsigned char memory_a[512u*1024u];
static SP_ALIGNAS_16 unsigned char memory_b[512u*1024u];

static int fixture(sp_game **out,void *memory,sp_entity_slot **boss,unsigned facing)
{
    sp_game_config config;sp_input start={0};unsigned i;
    sp_game_config_default(&config);config.infinite_map=0u;
    config.world_width=1024u;config.world_height=768u;
    config.gameplay_seed=55055u;config.visual_seed=550u;
    CHECK(sp_game_init(memory,512u*1024u,&config,out)==SP_GAME_OK);
    start.pressed=SP_INPUT_MOVE_RIGHT;CHECK(sp_game_update(*out,&start)==SP_GAME_OK);start.pressed=SP_INPUT_CONFIRM;CHECK(sp_game_update(*out,&start)==SP_GAME_OK);
    CHECK(sp_game_debug_boss_spawn(*out)==SP_GAME_OK);
    (*out)->fire_cooldown=UINT16_MAX;
    *boss=NULL;
    for(i=1u;i<SP_GAME_MAX_ENTITIES;++i){
        sp_entity_slot *e=&(*out)->entities[i];
        if(!e->alive||e->pending_destroy)continue;
        if(e->view.kind==SP_ENTITY_BOSS)*boss=e;
        else sp_mark_destroy(*out,e);
    }
    sp_flush_destroyed(*out);CHECK(*boss);
    (*boss)->view.x=Q(512);(*boss)->view.y=Q(384);
    (*boss)->boss_entry_ticks=0u;(*boss)->bolt_mode=(uint8_t)facing;
    (*out)->entities[SP_PLAYER_SLOT].view.x=Q(100);
    (*out)->entities[SP_PLAYER_SLOT].view.y=Q(100);
    return 0;
}

static unsigned collect(sp_game *game,sp_entity_slot **bullets)
{
    unsigned i,n=0u;
    for(i=1u;i<SP_GAME_MAX_ENTITIES;++i){
        sp_entity_slot *b=&game->entities[i];
        if(b->alive&&!b->pending_destroy&&b->view.kind==SP_ENTITY_BOSS_BULLET){
            if(n<64u)bullets[n]=b;
            ++n;
        }
    }
    return n;
}

static int emitted_at_muzzle(const sp_entity_slot *b,const sp_entity_slot *boss)
{
    CHECK(b->view.x==boss->view.x);
    CHECK(b->view.y==boss->view.y+Q(boss->bolt_mode?-27:27));
    CHECK(b->boss_bullet_age==0u&&b->lifetime==SP_BOSS_BULLET_LIFETIME);
    CHECK((b->view.flags&SP_ENTITY_BULLET_ARMING)!=0u&&b->view.alpha==160u);
    return 0;
}

static int combined_ring_gaps_and_mirror(void)
{
    unsigned volley,facing,wrap_gaps=0u,cases=0u,mirror_updates=0u;
    double min_gap=360.0,max_gap=0.0;
    for(volley=0u;volley<26u;++volley){
        sp_game *games[2];sp_entity_slot *bosses[2],*shots[2][64];unsigned counts[2];
        for(facing=0u;facing<2u;++facing){
            sp_game *game;sp_entity_slot *boss;unsigned n,i,j,main_count=0u,curtain_count=0u,gaps=0u;
            double angles[64],gap_centers[2];
            CHECK(fixture(&game,facing?memory_b:memory_a,&boss,facing)==0);
            games[facing]=game;bosses[facing]=boss;
            sp_boss_emit_theme(game,boss,&game->entities[SP_PLAYER_SLOT],
                               3u*volley,3u,0u);
            n=collect(game,shots[facing]);counts[facing]=n;
            CHECK(n==36u);
            for(i=0u;i<n;++i){
                sp_entity_slot *b=shots[facing][i];
                CHECK(emitted_at_muzzle(b,boss)==0);
                CHECK(b->boss_bullet_motion==SP_BOSS_BULLET_LINEAR);
                if((b->boss_bullet_heading&255u)==128u){
                    ++curtain_count;CHECK(b->boss_bullet_speed==Q(5)/2*7/8/256);
                }else{
                    ++main_count;CHECK((b->boss_bullet_heading&255u)==0u);
                    CHECK(b->boss_bullet_speed==Q(9)/4*7/8/256);
                }
                angles[i]=atan2((double)b->view.vy,(double)b->view.vx)*180.0/PI_D;
                if(angles[i]<0.0)angles[i]+=360.0;
                for(j=i;j>0u&&angles[j]<angles[j-1u];--j){
                    double saved=angles[j];angles[j]=angles[j-1u];angles[j-1u]=saved;
                }
            }
            CHECK(main_count==24u&&curtain_count==12u);
            for(i=0u;i<n;++i){
                double end=i+1u<n?angles[i+1u]:angles[0]+360.0;
                double gap=end-angles[i];
                CHECK(gap>0.0); /* Half-step curtain never duplicates a main ray. */
                if(gap>30.0){
                    CHECK(gaps<2u&&gap>=45.0);
                    gap_centers[gaps++]=(angles[i]+end)*0.5;
                    if(gap<min_gap)min_gap=gap;
                    if(gap>max_gap)max_gap=gap;
                    if(i+1u==n)++wrap_gaps;
                }
            }
            CHECK(gaps==2u&&fabs((gap_centers[1]-gap_centers[0])-180.0)<0.1);
            ++cases;
        }
        CHECK(counts[0]==counts[1]);
        for(facing=0u;facing<2u;++facing){sp_mark_destroy(games[facing],bosses[facing]);sp_flush_destroyed(games[facing]);}
        /* The source is gone after emission: compare autonomous world-space
         * travel through the public update API, with no manual shot edits. */
        /* 在有效屏区内比较轨迹；屏外回收单独由板端规则测试验证。 */
        for(unsigned k=0;k<2;++k){games[k]->entities[0].view.x=Q(100);games[k]->entities[0].view.y=Q(384);}
        for(facing=0u;facing<61u;++facing){
            unsigned i;
            for(i=0u;i<counts[0];++i){
                const sp_entity_slot *a=shots[0][i],*b=shots[1][i];
                CHECK(a->alive&&b->alive);
                CHECK(((a->boss_bullet_heading+b->boss_bullet_heading)&8191u)==0u);
                CHECK(a->view.vx==b->view.vx&&a->view.vy==-b->view.vy);
                CHECK(a->view.x==b->view.x&&a->view.y+b->view.y==Q(768));
                CHECK(a->boss_bullet_age==facing&&b->boss_bullet_age==facing);
                CHECK(!!(a->view.flags&SP_ENTITY_BULLET_ARMING)==(facing<=12u));
                CHECK(!!(b->view.flags&SP_ENTITY_BULLET_ARMING)==(facing<=12u));
            }
            if(facing<60u){
                CHECK(sp_game_update(games[0],&(sp_input){0})==SP_GAME_OK);
                CHECK(sp_game_update(games[1],&(sp_input){0})==SP_GAME_OK);
                mirror_updates+=2u;
            }
        }
    }
    CHECK(wrap_gaps>0u);
    printf("V55 combined rings:%u cases, two opposite actual-vector gaps %.3f..%.3f degrees, %u gaps cross zero; %u mirrored production updates.\n",
           cases,min_gap,max_gap,wrap_gaps,mirror_updates);
    return 0;
}

static int every_theme_emits_offset_curtain(void)
{
    unsigned phase,variant,facing,cases=0u;
    for(phase=1u;phase<=3u;++phase)for(variant=0u;variant<2u;++variant)for(facing=0u;facing<2u;++facing){
        sp_game *game;sp_entity_slot *boss,*shots[64];unsigned i,n,curtain=0u;
        CHECK(fixture(&game,memory_a,&boss,facing)==0);
        sp_boss_emit_theme(game,boss,&game->entities[SP_PLAYER_SLOT],SP_BOSS_CAST_TELL_TICKS, (uint8_t)phase,(uint8_t)variant);
        n=collect(game,shots);CHECK(n<=64u);
        for(i=0u;i<n;++i){
            CHECK(emitted_at_muzzle(shots[i],boss)==0);
            if((shots[i]->boss_bullet_heading&255u)==128u){
                CHECK(shots[i]->boss_bullet_motion==SP_BOSS_BULLET_LINEAR);
                CHECK(shots[i]->boss_bullet_speed==Q(5)/2*7/8/256);++curtain;
            }else CHECK((shots[i]->boss_bullet_heading&255u)==0u);
        }
        CHECK(curtain==12u);++cases;
    }
    printf("V55 curtain:%u theme/facing cases emit exactly12 half-station rays at the real Boss muzzle.\n",cases);
    return 0;
}

static int actual_birth_damage_protection(void)
{
    unsigned facing,kind,cases=0u;
    for(facing=0u;facing<2u;++facing)for(kind=0u;kind<2u;++kind){
        sp_game *game;sp_entity_slot *boss,*shots[64],*chosen=NULL;unsigned n,i,tick;uint16_t hp;
        CHECK(fixture(&game,memory_a,&boss,facing)==0);
        sp_boss_emit_theme(game,boss,&game->entities[SP_PLAYER_SLOT],SP_BOSS_CAST_TELL_TICKS,3u,0u);
        n=collect(game,shots);CHECK(n==36u);
        for(i=0u;i<n;++i){
            unsigned half=(shots[i]->boss_bullet_heading&255u)==128u;
            if(!chosen&&half==kind)chosen=shots[i];
            else sp_mark_destroy(game,shots[i]);
        }
        CHECK(chosen);sp_mark_destroy(game,boss);sp_flush_destroyed(game);hp=game->player_hp;
        game->play_mode=SP_PLAY_NORMAL; /* Normal combat still tests actual damage. */
        for(tick=1u;tick<=13u;++tick){
            /* Follow one actual projectile's next position to force overlap,
             * isolating the birth rule from dodging and Boss body damage. */
            game->entities[SP_PLAYER_SLOT].view.x=chosen->view.x+chosen->view.vx;
            game->entities[SP_PLAYER_SLOT].view.y=chosen->view.y+chosen->view.vy;
            CHECK(sp_game_update(game,&(sp_input){0})==SP_GAME_OK);
            if(tick<=12u){CHECK(game->player_hp==hp&&chosen->alive);CHECK(chosen->view.flags&SP_ENTITY_BULLET_ARMING);}
            else{CHECK(game->player_hp<hp&&!chosen->alive);}
        }
        ++cases;
    }
    printf("V55 birth protection:%u primary/curtain facing cases harmless through12 updates, actual overlap damages on13.\n",cases);
    return 0;
}

int main(void)
{
    CHECK(combined_ring_gaps_and_mirror()==0);
    CHECK(every_theme_emits_offset_curtain()==0);
    CHECK(actual_birth_damage_protection()==0);
    puts("V55 combined curtain geometry, mirror, muzzle and protection:PASS.");
    return 0;
}
