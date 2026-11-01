#define main sp_v53_fixture_main
#include "test_v53_boss_patterns.c"
#undef main

int main(void)
{
    unsigned phase,t,i,forms=0u,shots=0u;
    for(phase=1u;phase<=3u;++phase) {
        sp_game *game;sp_game_snapshot s;
        CHECK(fresh(&game,memory_a,phase)==0);
        for(t=0u;t<850u;++t) {
            CHECK(update(game,&s)==0);
            for(i=1u;i<SP_GAME_MAX_ENTITIES;++i) {
                sp_entity_slot *b=&game->entities[i];
                unsigned kind,direction;
                if(!b->alive||b->view.kind!=SP_ENTITY_BOSS_BULLET)continue;
                kind=b->view.reserved&255u;direction=b->view.reserved>>8;
                CHECK(kind<SP_BOSS_JADE_COUNT&&direction<32u);
                CHECK(direction==(((b->boss_bullet_heading+128u)>>8)&31u));
                CHECK(b->damage==(b->view.sprite_id==0u?7u:9u));
                CHECK(b->view.width==6u&&b->view.height==6u);
                if(b->boss_bullet_age==1u) {
                    unsigned curtain_palette=phase==1u?1u:0u;
                    unsigned expected=b->view.sprite_id==curtain_palette?SP_BOSS_JADE_PEARL:
                        sp_boss_jade_for_attack(s.boss_attack);
                    CHECK(kind==expected);forms|=1u<<kind;++shots;
                }
            }
        }
        /* A newly requested phase must never replace the old projectile form. */
        for(i=1u;i<SP_GAME_MAX_ENTITIES;++i) {
            sp_entity_slot *b=&game->entities[i];
            if(b->alive&&b->view.kind==SP_ENTITY_BOSS_BULLET) {
                unsigned kind=b->view.reserved&255u;
                uint16_t generation=b->view.handle.generation;
                CHECK(sp_game_debug_boss_phase(game,(uint8_t)(phase%3u+1u))==SP_GAME_OK);
                CHECK(update(game,&s)==0);
                if(b->alive&&b->view.handle.generation==generation)
                    CHECK((b->view.reserved&255u)==kind);
                break;
            }
        }
    }
    CHECK(forms==31u&&shots>1000u);
    printf("V56 jade core: %u real births, all 5 forms, 32 bearings, unchanged damage/size, phase carryover.\n",shots);
    return 0;
}
