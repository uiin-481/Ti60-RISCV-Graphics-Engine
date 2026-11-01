/* Real simulation regressions for V53. White-box access only isolates player
 * offense and observes private projectile state; every timeline/motion sample
 * below advances through the production sp_game_update path. */
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "sp/aligned_storage.h"
#include "../src/core/game.c"

#define CHECK(x) do { if(!(x)) { fprintf(stderr,"V53 patterns line %d: %s\n",__LINE__,#x); return 1; } } while(0)
#define Q(x) ((sp_fixed)((x)*SP_GAME_FIXED_ONE))
static SP_ALIGNAS_16 unsigned char memory_a[512u*1024u];
static SP_ALIGNAS_16 unsigned char memory_b[512u*1024u];
static unsigned peak_bullets;

static sp_entity_slot *boss_slot(sp_game *game)
{
    unsigned i;
    for(i=1;i<SP_GAME_MAX_ENTITIES;++i)
        if(game->entities[i].alive&&!game->entities[i].pending_destroy&&
           game->entities[i].view.kind==SP_ENTITY_BOSS)return &game->entities[i];
    return NULL;
}

static int update(sp_game *game,sp_game_snapshot *snapshot)
{
    sp_input input={0};
    CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,snapshot)==SP_GAME_OK);
    CHECK(snapshot->boss_bullet_count<=SP_BOSS_DEMO_BULLET_CAPACITY);
    if(snapshot->boss_bullet_count>peak_bullets)peak_bullets=snapshot->boss_bullet_count;
    return 0;
}

static int fresh(sp_game **game,void *storage,unsigned phase)
{
    sp_game_config config;sp_input start={0};sp_game_snapshot s;unsigned i;
    sp_game_config_default(&config);config.infinite_map=1;
    config.world_width=1024;config.world_height=768;
    config.gameplay_seed=53053u;config.visual_seed=530u;
    CHECK(sp_game_init(storage,512u*1024u,&config,game)==SP_GAME_OK);
    /* 本组旧时间轴契约继续覆盖正常模式；演示模式另外验证持续发射。 */
    start.pressed=SP_INPUT_CONFIRM;CHECK(sp_game_update(*game,&start)==SP_GAME_OK);
    CHECK(sp_game_debug_set_ghost(*game,true)==SP_GAME_OK);
    CHECK(sp_game_debug_boss_spawn(*game)==SP_GAME_OK);
    /* Keep a requested HP phase alive for multiple complete phrases. */
    (*game)->fire_cooldown=UINT16_MAX;
    for(i=1;i<SP_GAME_MAX_ENTITIES;++i)
        if((*game)->entities[i].alive&&((*game)->entities[i].view.kind==SP_ENTITY_DRONE||
           (*game)->entities[i].view.kind==SP_ENTITY_BOLT))sp_mark_destroy(*game,&(*game)->entities[i]);
    sp_flush_destroyed(*game);
    CHECK(sp_game_debug_boss_phase(*game,(uint8_t)phase)==SP_GAME_OK);
    for(i=0;i<300u;++i){
        sp_entity_slot *boss;
        CHECK(update(*game,&s)==0);boss=boss_slot(*game);CHECK(boss);
        if(!boss->boss_entry_ticks&&!s.boss_transition_ticks&&s.boss_pattern_tick==0u&&
           s.boss_attack_warning&&s.boss_attack!=SP_BOSS_ATTACK_NONE)return 0;
    }
    CHECK(0);return 1;
}

static unsigned newborns(const sp_game *game)
{
    unsigned i,count=0;
    for(i=1;i<SP_GAME_MAX_ENTITIES;++i){const sp_entity_slot *b=&game->entities[i];
        if(b->alive&&!b->pending_destroy&&b->view.kind==SP_ENTITY_BOSS_BULLET&&b->boss_bullet_age==1u)++count;
    }
    return count;
}

static int phrase_contracts(void)
{
    static const unsigned expected[3][2]={{SP_BOSS_ATTACK_FAN,SP_BOSS_ATTACK_AIMED},
        {SP_BOSS_ATTACK_SPIRAL,SP_BOSS_ATTACK_PETAL},{SP_BOSS_ATTACK_RING,SP_BOSS_ATTACK_DRIFT}};
    static const sp_fixed main_speed[3][2]={{Q(3),Q(7)/2},{Q(5)/2,Q(3)},{Q(9)/4,Q(7)/2}};
    unsigned stage;
    for(stage=1;stage<=3;++stage){
        sp_game *game;sp_game_snapshot s;unsigned i,born[2]={0},tells[2]={0},laser[2]={0},peak[2]={0};
        CHECK(fresh(&game,memory_a,stage)==0);
        for(i=0;i<800u;++i){
            unsigned c=i%400u,v=i/400u,n;
            CHECK(sp_game_get_snapshot(game,&s)==SP_GAME_OK);
            CHECK(s.boss_phase==stage&&s.boss_pattern_tick==c&&s.boss_pattern_variant==v);
            CHECK(s.boss_transition_ticks==0u);
            if(c<176u)CHECK(s.boss_attack==expected[stage-1][v]);
            else if(c>=200u&&c<224u)CHECK(s.boss_attack==SP_BOSS_ATTACK_LASER_TELL);
            else if(c>=224u&&c<241u)CHECK(s.boss_attack==SP_BOSS_ATTACK_LASER);
            else CHECK(s.boss_attack==SP_BOSS_ATTACK_NONE);
            CHECK(!!s.boss_attack_warning==(c<24u||(c>=200u&&c<224u)));
            n=newborns(game);born[v]+=n;
            if(n){
                unsigned index;
                for(index=1u;index<SP_GAME_MAX_ENTITIES;++index){
                    const sp_entity_slot *bullet=&game->entities[index];
                    sp_fixed actual_speed;int64_t norm,target;
                    if(!bullet->alive||bullet->pending_destroy||bullet->view.kind!=SP_ENTITY_BOSS_BULLET||
                       bullet->boss_bullet_age!=1u)continue;
                    CHECK(((sp_fixed)bullet->boss_bullet_speed*256)==(main_speed[stage-1u][v]*7/8)||
                          (bullet->boss_bullet_motion==SP_BOSS_BULLET_LINEAR&&((sp_fixed)bullet->boss_bullet_speed*256)==Q(5)/2*7/8));
                    actual_speed=bullet->boss_bullet_motion==SP_BOSS_BULLET_DRIFT?Q(3)/4:((sp_fixed)bullet->boss_bullet_speed*256);
                    norm=(int64_t)bullet->view.vx*bullet->view.vx+(int64_t)bullet->view.vy*bullet->view.vy;
                    target=(int64_t)actual_speed*actual_speed;
                    CHECK(norm>=target*98/100&&norm<=target*102/100);
                }
            }
            if(c<24u){++tells[v];CHECK(n==0u);if(v==0u)CHECK(s.boss_bullet_count==0u);}
            if(c>=176u)CHECK(n==0u);
            if(c>=224u&&c<241u)++laser[v];
            if(c>=376u)CHECK(s.boss_bullet_count>0u); /* V54: old waves keep flying. */
            if(s.boss_bullet_count>peak[v])peak[v]=s.boss_bullet_count;
            CHECK(s.boss_weakpoint==(c>=245u));
            CHECK(update(game,&s)==0);
        }
        CHECK(tells[0]==24u&&tells[1]==24u&&laser[0]==17u&&laser[1]==17u);
        CHECK(born[0]>=14u&&born[1]>=14u);
        printf("V53/V54 phase %u themes %u/%u: births %u/%u, peaks %u/%u, 24-tick tells, 17-tick lasers, persistent waves.\n",
            stage,expected[stage-1][0],expected[stage-1][1],born[0],born[1],peak[0],peak[1]);
    }
    return 0;
}

static int phase_freeze_and_pause(void)
{
    sp_game *game;sp_game_snapshot s,paused,after;sp_input input={0};unsigned i;
    CHECK(fresh(&game,memory_a,1u)==0);
    for(i=0;i<80u;++i)CHECK(update(game,&s)==0);
    CHECK(s.boss_bullet_count>0u);
    CHECK(sp_game_debug_boss_phase(game,2u)==SP_GAME_OK);
    for(i=0;i<72u;++i){
        CHECK(update(game,&s)==0);
        CHECK(s.boss_pattern_tick==0u&&s.boss_pattern_variant==0u);
        CHECK(s.boss_attack==SP_BOSS_ATTACK_NONE);
    }
    for(i=0;i<24u;++i){
        CHECK(update(game,&s)==0);
        CHECK(s.boss_pattern_tick==i&&s.boss_attack_warning);
    }
    CHECK(update(game,&s)==0);CHECK(s.boss_pattern_tick==24u&&s.boss_bullet_count>0u);
    input.pressed=SP_INPUT_PAUSE;CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    /* 暂停键的一次性震动事件在下一帧被消费，随后全部游戏存储冻结。 */
    input.pressed=0;CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&paused)==SP_GAME_OK);
    memcpy(memory_b,memory_a,sp_game_storage_size());
    input.pressed=0;
    for(i=0;i<90u;++i)CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(memcmp(memory_a,memory_b,sp_game_storage_size())==0);
    CHECK(sp_game_get_snapshot(game,&after)==SP_GAME_OK&&memcmp(&paused,&after,sizeof(after))==0);
    input.pressed=SP_INPUT_PAUSE;CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&after)==SP_GAME_OK&&after.tick==paused.tick);
    puts("V53 phase change: 72 frozen ticks, old bullets continue with normal recycling, then all 24 warning ticks; pause freezes full core.");
    return 0;
}

static int seek_bullet(sp_game **out, unsigned phase,unsigned variant,unsigned motion,unsigned *index)
{
    sp_game *game;sp_game_snapshot s;unsigned tick,i;
    CHECK(fresh(&game,memory_a,phase)==0);
    for(tick=0;tick<850u;++tick){
        CHECK(sp_game_get_snapshot(game,&s)==SP_GAME_OK);
        if(s.boss_pattern_variant==variant&&s.boss_pattern_tick>=24u&&s.boss_pattern_tick<176u){
            for(i=1;i<SP_GAME_MAX_ENTITIES;++i){sp_entity_slot *b=&game->entities[i];
                if(b->alive&&!b->pending_destroy&&b->view.kind==SP_ENTITY_BOSS_BULLET&&
                   b->boss_bullet_age==1u&&b->boss_bullet_motion==motion){*out=game;*index=i;return 0;}
            }
        }
        CHECK(update(game,&s)==0);
    }
    CHECK(0);return 1;
}

static int trajectories_ignore_player_after_launch(void)
{
    static const unsigned cases[3][3]={{1,1,SP_BOSS_BULLET_LINEAR},
        {2,0,SP_BOSS_BULLET_CURVE},{3,1,SP_BOSS_BULLET_DRIFT}};
    unsigned which;
    for(which=0;which<3;++which){
        sp_game *a,*b;sp_game_snapshot sa,sb;unsigned index,t;uint16_t generation;
        int32_t initial_vx,initial_vy;int saw_curve=0,saw_accel=0;sp_fixed prior_speed;
        int64_t previous_norm;uint16_t straight_heading=0u;
        CHECK(seek_bullet(&a,cases[which][0],cases[which][1],cases[which][2],&index)==0);
        memcpy(memory_b,memory_a,sp_game_storage_size());b=(sp_game *)memory_b;
        generation=a->entities[index].generation;
        initial_vx=a->entities[index].view.vx;initial_vy=a->entities[index].view.vy;
        prior_speed=a->entities[index].boss_bullet_speed;
        previous_norm=(int64_t)initial_vx*initial_vx+(int64_t)initial_vy*initial_vy;
        /* Separate the targets widely after launch; preserve identical shot state. */
        a->entities[SP_PLAYER_SLOT].view.x=a->entities[index].view.x-Q(300);
        b->entities[SP_PLAYER_SLOT].view.x=b->entities[index].view.x+Q(300);
        a->entities[SP_PLAYER_SLOT].view.y=b->entities[SP_PLAYER_SLOT].view.y=a->entities[index].view.y;
        for(t=0;t<80u;++t){
            sp_entity_slot *x,*y;
            CHECK(update(a,&sa)==0&&update(b,&sb)==0);x=&a->entities[index];y=&b->entities[index];
            CHECK(x->alive&&y->alive&&x->generation==generation&&y->generation==generation);
            CHECK(x->view.vx==y->view.vx&&x->view.vy==y->view.vy);
            CHECK(x->boss_bullet_heading==y->boss_bullet_heading&&x->boss_bullet_speed==y->boss_bullet_speed);
            CHECK((int64_t)x->view.x+a->map_origin_x*SP_GAME_FIXED_ONE==
                  (int64_t)y->view.x+b->map_origin_x*SP_GAME_FIXED_ONE);
            CHECK((int64_t)x->view.y+a->map_origin_y*SP_GAME_FIXED_ONE==
                  (int64_t)y->view.y+b->map_origin_y*SP_GAME_FIXED_ONE);
            if(cases[which][2]==SP_BOSS_BULLET_LINEAR)
                CHECK(x->view.vx==initial_vx&&x->view.vy==initial_vy);
            if(cases[which][2]==SP_BOSS_BULLET_CURVE){
                if((int64_t)initial_vx*x->view.vy!=(int64_t)initial_vy*x->view.vx)saw_curve=1;
                if(x->boss_bullet_age>40u)CHECK(x->boss_bullet_speed==prior_speed);
                if(x->boss_bullet_age==40u)straight_heading=x->boss_bullet_heading;
                if(x->boss_bullet_age>40u)CHECK(x->boss_bullet_heading==straight_heading);
            }
            if(cases[which][2]==SP_BOSS_BULLET_DRIFT){
                int64_t norm=(int64_t)x->view.vx*x->view.vx+(int64_t)x->view.vy*x->view.vy;
                CHECK(norm>=previous_norm);
                if(x->boss_bullet_age<36u)CHECK(norm<=(int64_t)SP_GAME_FIXED_ONE*SP_GAME_FIXED_ONE);
                if(x->boss_bullet_age>=60u){CHECK(norm>=INT64_C(4)*SP_GAME_FIXED_ONE*SP_GAME_FIXED_ONE);saw_accel=1;}
                previous_norm=norm;
            }
        }
        if(cases[which][2]==SP_BOSS_BULLET_CURVE)CHECK(saw_curve);
        if(cases[which][2]==SP_BOSS_BULLET_DRIFT)CHECK(saw_accel);
    }
    puts("V53 aimed/curve/drift shots: moving targets after release never retargets existing bullets; curves bend and drift accelerates.");
    return 0;
}

static int ring_has_two_open_wedges(void)
{
    sp_game *game;sp_game_snapshot s;unsigned tick,i,waves=0,last_count=0;
    CHECK(fresh(&game,memory_a,3u)==0);
    for(tick=0;tick<176u;++tick){
        unsigned mask[32]={0},n=0,gaps=0,min_gap=32u,current=0,first=32u;
        for(i=1;i<SP_GAME_MAX_ENTITIES;++i){const sp_entity_slot *b=&game->entities[i];
            /* The 2.25px/tick primary ring is independent from V55's
             * 2.5px/tick twelve-shot radial curtain emitted on some ticks. */
            if(b->alive&&b->view.kind==SP_ENTITY_BOSS_BULLET&&b->boss_bullet_age==1u&&
               b->boss_bullet_speed==Q(9)/4*7/8/256){
                unsigned angle=(b->boss_bullet_heading/256u)&31u;
                mask[angle]=1u;++n;
            }
        }
        if(n){
            for(i=0;i<32u;++i)if(mask[i]){first=i;break;}
            CHECK(first<32u);
            for(i=1;i<=32u;++i){
                if(!mask[(first+i)&31u])++current;
                else if(current){++gaps;if(current<min_gap)min_gap=current;current=0;}
            }
            CHECK(gaps==2u&&min_gap>=4u);CHECK(n==24u);++waves;last_count=n;
        }
        CHECK(update(game,&s)==0);
    }
    CHECK(waves>=4u);
    printf("V53 ring: %u waves, %u bullets in last wave, two independently measured open wedges >=45 degrees.\n",waves,last_count);
    return 0;
}

static int birth_protection_and_near_miss(void)
{
    sp_game *game;sp_entity_slot *boss,*bullet;sp_game_snapshot s;unsigned i;uint16_t hp;
    CHECK(fresh(&game,memory_a,1u)==0);boss=boss_slot(game);CHECK(boss);
    game->play_mode=SP_PLAY_NORMAL;
    CHECK(sp_game_debug_set_ghost(game,false)==SP_GAME_OK);
    bullet=sp_boss_fire_pattern(game,boss,8u,0,0u,SP_BOSS_BULLET_LINEAR,0);CHECK(bullet);
    game->entities[SP_PLAYER_SLOT].view.x=bullet->view.x;
    game->entities[SP_PLAYER_SLOT].view.y=bullet->view.y;
    /* Isolate projectile birth from the separate Boss body contact damage. */
    boss->view.x=Q(2000);boss->view.y=Q(2000);hp=game->player_hp;
    CHECK(bullet->view.flags&SP_ENTITY_BULLET_ARMING);CHECK(bullet->view.alpha<255u);
    for(i=1u;i<=12u;++i){
        CHECK(update(game,&s)==0);CHECK(game->player_hp==hp&&bullet->alive);
        CHECK(bullet->view.flags&SP_ENTITY_BULLET_ARMING);
    }
    CHECK(update(game,&s)==0);CHECK(game->player_hp<hp);CHECK(!bullet->alive);

    CHECK(fresh(&game,memory_a,1u)==0);boss=boss_slot(game);CHECK(boss);
    game->play_mode=SP_PLAY_NORMAL;
    CHECK(sp_game_debug_set_ghost(game,false)==SP_GAME_OK);
    bullet=sp_boss_fire_pattern(game,boss,8u,0,0u,SP_BOSS_BULLET_LINEAR,0);CHECK(bullet);
    game->entities[SP_PLAYER_SLOT].view.x=bullet->view.x+Q(10);
    game->entities[SP_PLAYER_SLOT].view.y=bullet->view.y;
    boss->view.x=Q(2000);boss->view.y=Q(2000);hp=game->player_hp;
    for(i=0;i<22u;++i)CHECK(update(game,&s)==0);
    CHECK(game->score==0u&&game->player_hp==hp&&bullet->alive);
    CHECK(!(bullet->view.flags&SP_ENTITY_BULLET_ARMING));
    CHECK(bullet->view.alpha==255u);
    puts("V53 birth: overlapping new bullet cannot hit for12 updates; armed bullet hits, nearby bullet does not award score.");
    return 0;
}

static int reflection_and_hash_fields(void)
{
    unsigned motion,t;
    for(motion=0;motion<=2u;++motion){
        sp_game *a,*b;sp_entity_slot *ba,*bb,*x,*y;sp_game_snapshot sa,sb;
        CHECK(fresh(&a,memory_a,1u)==0);memcpy(memory_b,memory_a,sp_game_storage_size());b=(sp_game *)memory_b;
        ba=boss_slot(a);bb=boss_slot(b);CHECK(ba&&bb);
        ba->bolt_mode=0u;bb->bolt_mode=1u;ba->view.x=bb->view.x=Q(512);ba->view.y=bb->view.y=Q(500);
        a->entities[SP_PLAYER_SLOT].view.x=b->entities[SP_PLAYER_SLOT].view.x=Q(100);
        a->entities[SP_PLAYER_SLOT].view.y=b->entities[SP_PLAYER_SLOT].view.y=Q(500);
        x=sp_boss_fire_pattern(a,ba,4u,Q(2),1u,(uint8_t)motion,1);
        y=sp_boss_fire_pattern(b,bb,4u,Q(2),1u,(uint8_t)motion,1);CHECK(x&&y);
        for(t=0;t<60u;++t){
            CHECK(update(a,&sa)==0&&update(b,&sb)==0);CHECK(x->alive&&y->alive);
            CHECK(x->view.vx==y->view.vx&&x->view.vy==-y->view.vy);
            CHECK((int64_t)x->view.x+a->map_origin_x*SP_GAME_FIXED_ONE==
                  (int64_t)y->view.x+b->map_origin_x*SP_GAME_FIXED_ONE);
            CHECK((int64_t)x->view.y+y->view.y+(a->map_origin_y+b->map_origin_y)*SP_GAME_FIXED_ONE==Q(1000));
        }
    }
    {
        sp_game *game;sp_entity_slot *bullet;unsigned index;uint32_t hash;sp_entity_slot saved;
        CHECK(seek_bullet(&game,2u,0u,SP_BOSS_BULLET_CURVE,&index)==0);bullet=&game->entities[index];
        sp_refresh_hash(game);hash=game->state_hash;saved=*bullet;
#define HASH_CHANGE(field,value) do { bullet->field=(value);sp_refresh_hash(game);CHECK(game->state_hash!=hash);*bullet=saved; } while(0)
        HASH_CHANGE(boss_bullet_motion,SP_BOSS_BULLET_DRIFT);
        HASH_CHANGE(boss_bullet_curve,(int8_t)-saved.boss_bullet_curve);
        HASH_CHANGE(boss_bullet_age,(uint16_t)(saved.boss_bullet_age+1u));
        HASH_CHANGE(boss_bullet_heading,(uint16_t)((saved.boss_bullet_heading+1u)&8191u));
        HASH_CHANGE(boss_bullet_speed,saved.boss_bullet_speed+1);
#undef HASH_CHANGE
        sp_refresh_hash(game);CHECK(game->state_hash==hash);
    }
    puts("V53 straight/curve/drift trajectories reflect north/south; all five trajectory fields affect the state hash.");
    return 0;
}

static int deterministic_replay_and_capacity(void)
{
    sp_game *a,*b;sp_game_snapshot sa,sb;sp_input input={0};unsigned i;sp_entity_slot *boss;
    CHECK(fresh(&a,memory_a,3u)==0);a->play_mode=SP_PLAY_DEMO;
    memcpy(memory_b,memory_a,sp_game_storage_size());b=(sp_game *)memory_b;
    for(i=0;i<900u;++i){
        input.held=((i/120u)&1u)?SP_INPUT_MOVE_RIGHT:SP_INPUT_MOVE_LEFT;
        input.pressed=i%97u==0u?SP_INPUT_FOCUS:0u;
        if(i==130u||i==160u)input.pressed=SP_INPUT_PAUSE;
        CHECK(sp_game_update(a,&input)==SP_GAME_OK&&sp_game_update(b,&input)==SP_GAME_OK);
        CHECK(memcmp(memory_a,memory_b,sp_game_storage_size())==0);
        CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK&&sp_game_get_snapshot(b,&sb)==SP_GAME_OK);
        CHECK(sa.state_hash==sb.state_hash&&sa.boss_bullet_count<=SP_BOSS_DEMO_BULLET_CAPACITY);
    }
    CHECK(fresh(&a,memory_a,1u)==0);boss=boss_slot(a);CHECK(boss);
    a->play_mode=SP_PLAY_DEMO;
    for(i=0;i<SP_BOSS_DEMO_BULLET_CAPACITY;++i)CHECK(sp_boss_fire_pattern(a,boss,0u,0,0u,SP_BOSS_BULLET_LINEAR,0)!=NULL);
    CHECK(sp_boss_fire_pattern(a,boss,0u,0,0u,SP_BOSS_BULLET_LINEAR,0)==NULL);
    CHECK(sp_game_update(a,&(sp_input){0})==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(a,&sa)==SP_GAME_OK&&sa.boss_bullet_count==SP_BOSS_DEMO_BULLET_CAPACITY);
    printf("V53/V54 replay: 900 moving/dashing/paused updates byte-identical; saturated pool stays at %u.\n",SP_BOSS_DEMO_BULLET_CAPACITY);
    return 0;
}

int main(void)
{
    CHECK(phrase_contracts()==0);
    CHECK(phase_freeze_and_pause()==0);
    CHECK(trajectories_ignore_player_after_launch()==0);
    CHECK(ring_has_two_open_wedges()==0);
    CHECK(birth_protection_and_near_miss()==0);
    CHECK(reflection_and_hash_fields()==0);
    CHECK(deterministic_replay_and_capacity()==0);
    printf("V53/V54 patterns actual core: maximum observed %u / %u Boss bullets.\n",peak_bullets,SP_BOSS_DEMO_BULLET_CAPACITY);
    return 0;
}
