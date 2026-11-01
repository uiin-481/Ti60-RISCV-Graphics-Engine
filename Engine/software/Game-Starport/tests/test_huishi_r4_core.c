/* R4 visual clocks are read-only views of the existing Boss simulation.
 * No renderer/assets are linked: actual updates retain entry, warning/live
 * laser windows, three companions, pause, damage and delayed victory. */
#include "sp/game.h"
#include "sp/boss_patterns.h"
#include "sp/aligned_storage.h"
#include <stdio.h>
#include <string.h>

#define CHECK(x) do { if (!(x)) { fprintf(stderr,"R4 core line %d: %s\n",__LINE__,#x); return 1; } } while (0)
static SP_ALIGNAS_16 unsigned char storage[512u*1024u];
static unsigned char storage_before[sizeof(storage)];

typedef struct boss_probe {
    sp_entity_view boss;
    unsigned birds, bosses;
} boss_probe;

static bool capture(const sp_entity_view *entity, void *user)
{
    boss_probe *p=(boss_probe *)user;
    if(entity->kind==SP_ENTITY_DRONE)++p->birds;
    if(entity->kind==SP_ENTITY_BOSS){p->boss=*entity;++p->bosses;}
    return true;
}

static int read_state(sp_game *game,sp_game_snapshot *snapshot,boss_probe *p)
{
    memset(p,0,sizeof(*p));
    CHECK(sp_game_get_snapshot(game,snapshot)==SP_GAME_OK);
    CHECK(sp_game_visit_entities(game,capture,p)==SP_GAME_OK);
    CHECK(p->birds==3u);
    if(p->bosses){
        CHECK(p->bosses==1u&&p->boss.width==96u&&p->boss.height==96u);
        CHECK(snapshot->boss_visual_clock_valid==1u);
        CHECK(snapshot->boss_pattern_tick<400u);
    }
    return 0;
}

static int check_read_only(sp_game *game)
{
    sp_game_snapshot a,b;
    size_t bytes=sp_game_storage_size();
    unsigned i;
    CHECK(bytes<=sizeof(storage));
    memcpy(storage_before,storage,bytes);
    CHECK(sp_game_get_snapshot(game,&a)==SP_GAME_OK);
    for(i=0;i<8u;++i){
        CHECK(sp_game_get_snapshot(game,&b)==SP_GAME_OK);
        CHECK(memcmp(&a,&b,sizeof(a))==0);
    }
    /* Covers all state, including RNGs/timers/hash, not just displayed fields. */
    CHECK(memcmp(storage_before,storage,bytes)==0);
    return 0;
}

static int check_pause(sp_game *game)
{
    sp_input input={0};
    sp_game_snapshot paused,after;
    unsigned i;
    input.pressed=SP_INPUT_PAUSE;
    CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&paused)==SP_GAME_OK);
    CHECK(paused.phase==SP_GAME_PHASE_PAUSED);
    input.pressed=0u;
    for(i=0;i<8u;++i)CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&after)==SP_GAME_OK);
    CHECK(memcmp(&paused,&after,sizeof(paused))==0);
    CHECK(check_read_only(game)==0);
    input.pressed=SP_INPUT_PAUSE;
    CHECK(sp_game_update(game,&input)==SP_GAME_OK);
    CHECK(sp_game_get_snapshot(game,&after)==SP_GAME_OK);
    CHECK(after.phase==SP_GAME_PHASE_RUNNING&&after.tick==paused.tick);
    CHECK(after.boss_pattern_tick==paused.boss_pattern_tick);
    return 0;
}

int main(void)
{
    sp_game_config config;
    sp_game *game=NULL;
    sp_input idle={0},start={0};
    sp_game_snapshot s;
    boss_probe p;
    unsigned i,stage,warning,live;
    uint32_t score;
    sp_game_config_default(&config);
    config.world_width=1024u;config.world_height=768u;config.infinite_map=1u;
    config.gameplay_seed=4343u;config.visual_seed=432u;
    CHECK(sp_game_init(storage,sizeof(storage),&config,&game)==SP_GAME_OK);
    start.pressed=SP_INPUT_CONFIRM;
    CHECK(sp_game_update(game,&start)==SP_GAME_OK);
    CHECK(read_state(game,&s,&p)==0);
    CHECK(p.bosses==0u&&s.boss_visual_clock_valid==0u);
    CHECK(s.boss_pattern_tick==0u&&s.boss_entry_elapsed==0u&&s.boss_death_elapsed==0u);
    CHECK(sp_game_debug_set_ghost(game,true)==SP_GAME_OK);
    CHECK(sp_game_debug_boss_spawn(game)==SP_GAME_OK);
    CHECK(read_state(game,&s,&p)==0);
    CHECK(s.boss_entry_elapsed==0u&&s.boss_death_elapsed==0u);
    CHECK(check_read_only(game)==0);
    for(i=1u;i<=96u;++i){
        CHECK(sp_game_update(game,&idle)==SP_GAME_OK);
        CHECK(read_state(game,&s,&p)==0);
        CHECK(s.boss_entry_elapsed==i&&s.boss_bullet_count==0u);
        CHECK(s.boss_attack==0u&&s.boss_weakpoint==0u);
        CHECK(s.phase==SP_GAME_PHASE_RUNNING);
    }
    /* Debug stage selection changes only the requested phase. All clocks
     * below advance through ordinary sp_game_update, including phase locks. */
    for(stage=1u;stage<=3u;++stage){
        CHECK(sp_game_debug_boss_phase(game,(uint8_t)stage)==SP_GAME_OK);
        if(stage>1u){
            for(i=0u;i<72u;++i){
                CHECK(sp_game_update(game,&idle)==SP_GAME_OK);
                CHECK(read_state(game,&s,&p)==0);
                CHECK(s.boss_transition_ticks==71u-i&&s.boss_pattern_tick==0u);
                CHECK(s.boss_attack==0u&&s.boss_attack_warning==0u&&s.boss_bullet_count==0u);
            }
        }
        warning=live=0u;
        for(i=0u;i<400u;++i){
            CHECK(sp_game_update(game,&idle)==SP_GAME_OK);
            CHECK(read_state(game,&s,&p)==0);
            CHECK(s.boss_phase==stage&&s.boss_pattern_tick==i);
            CHECK(s.boss_entry_elapsed==96u&&s.boss_death_elapsed==0u);
            CHECK(s.boss_bullet_count<=SP_BOSS_BULLET_CAPACITY);
            CHECK(s.boss_transition_ticks==0u&&s.boss_pattern_variant==0u);
            CHECK(s.boss_attack==sp_boss_attack_at((uint8_t)stage,(uint16_t)i,0u));
            CHECK(s.boss_attack_warning==sp_boss_attack_is_warning((uint16_t)i));
            CHECK(s.boss_weakpoint==(i>=245u));
            if(i<24u)CHECK(s.boss_bullet_count==0u);
            if(i>=200u&&i<224u){CHECK(p.boss.sprite_id==1u);++warning;}
            if(i>=224u&&i<241u){CHECK(p.boss.sprite_id==2u);++live;}
            if(i==241u)CHECK(p.boss.sprite_id==0u);
            if(i==223u)CHECK(check_pause(game)==0);
            if(i==224u||i==399u)CHECK(check_read_only(game)==0);
        }
        CHECK(warning==24u&&live==17u);
    }
    score=s.score;
    CHECK(sp_game_debug_boss_kill(game)==SP_GAME_OK);
    CHECK(read_state(game,&s,&p)==0);
    CHECK(s.boss_victory==1u&&s.phase==SP_GAME_PHASE_RUNNING);
    CHECK(s.score==score+5000u&&s.boss_hp==0u&&s.boss_death_elapsed==0u);
    CHECK(s.boss_bullet_count==0u);
    for(i=1u;i<48u;++i){
        CHECK(sp_game_update(game,&idle)==SP_GAME_OK);
        CHECK(read_state(game,&s,&p)==0);
        CHECK(s.phase==SP_GAME_PHASE_RUNNING&&s.boss_death_elapsed==i);
        CHECK((p.boss.flags&SP_ENTITY_DYING)!=0u);
        CHECK(s.boss_bullet_count==0u);
    }
    CHECK(check_read_only(game)==0);
    CHECK(sp_game_update(game,&idle)==SP_GAME_OK);
    CHECK(read_state(game,&s,&p)==0);
    CHECK(s.phase==SP_GAME_PHASE_SETTLEMENT&&s.boss_victory==1u);
    CHECK(p.bosses==0u&&s.boss_visual_clock_valid==0u);
    CHECK(s.boss_pattern_tick==0u&&s.boss_entry_elapsed==0u&&s.boss_death_elapsed==0u);
    puts("R4 core: read-only clocks, 96-tick entry, 24/17 laser windows, pause, three birds and 48-tick victory PASS");
    return 0;
}
