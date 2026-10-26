#include "bitblt_demo.h"

static unsigned root(unsigned value) {
    unsigned result=0,bit=1u<<30;
    while(bit>value) bit>>=2;
    while(bit) {
        if(value>=result+bit) {value-=result+bit;result=(result>>1)+bit;}
        else result>>=1;
        bit>>=2;
    }
    return result;
}
static uint32_t noise(unsigned value) {
    uint32_t n=value*0x9e3779b9u+0x715ab31du;
    n^=n>>16;n*=0x7feb352du;n^=n>>15;
    return n;
}
static void instance(engine_instance_t *v,unsigned i,int x,int y,unsigned asset,unsigned alpha) {
    v[i]=(engine_instance_t){(int16_t)x,(int16_t)y,(uint16_t)asset,(uint8_t)alpha,1,i,i};
}
unsigned demo_instance_count(const demo_config_t *c) {return c->count+(c->test==DEMO_TEST_STRESS?0u:DEMO_DECOR_COUNT)+1u;}
void demo_instances(const demo_config_t *c,unsigned phase,engine_instance_t *v) {
    unsigned n=0;
    for(unsigned i=0;i<82;i++,n++)
        instance(v,n,30+(int)((i*137u)%896u),224+(int)((i*i*31u)%816u),DEMO_STAR_ASSET,(33u+(i%4u)*15u)*c->alpha/255u);
    for(unsigned i=0;i<84;i++,n++) {
        unsigned angle=i*DEMO_MOTION_PHASES/84u;
        instance(v,n,480+demo_sine(angle+256u)*422/32767,652+demo_sine(angle)*328/32767,DEMO_STAR_ASSET,36u*c->alpha/255u);
    }
    // 外圈先绘制，中心后绘制；数量只改变主精灵，固定点缀单独计数。
    for(unsigned draw=0;draw<c->count;draw++,n++) {
        unsigned i=c->count-1u-draw,arm=i&3u,groups=c->count/4u;
        if(!groups) groups=1;
        unsigned radius=18u+root((i/4u)*384u*384u/groups);
        uint32_t r=noise(i);int scatter=(int)(r%37u)-18;
        unsigned angle=arm*256u+radius*2003u/1024u+phase+(int)((r>>8)%13u)-6;
        int breathing=32767+demo_sine(phase+arm*256u)*55/1000;
        int span=(int)radius*breathing/32767;
        if(c->concentrated) span=span*55/100;
        int x=480+demo_sine(angle+256u)*span*98/3276700+scatter*65/100;
        int y=652+demo_sine(angle)*span*73/3276700+(int)((r>>16)%25u)-12;
        unsigned level=i%71u==0?3u:i%19u==0?2u:i%5u==0?1u:0u;
        if(level>c->size) level=c->size;
        static const unsigned sizes[4]={6,10,16,24};
        unsigned asset=DEMO_GALAXY_ASSET+level*16u+arm*4u+((arm+radius/110u)&3u);
        instance(v,n,x-(int)sizes[level]/2,y-(int)sizes[level]/2,asset,(89u+(i%7u)*19u)*c->alpha/255u);
    }
    for(unsigned i=0;i<24;i++,n++) {
        unsigned angle=i*DEMO_MOTION_PHASES/24u+phase;
        instance(v,n,480+demo_sine(angle+256u)*46/32767,652+demo_sine(angle)*34/32767,DEMO_STAR_ASSET,107u*c->alpha/255u);
    }
    instance(v,n++,462,634,DEMO_CORE_ASSET,204u*c->alpha/255u);
    v[n]=(engine_instance_t){0,0,DEMO_HUD_ASSET,255,0,n,0};
}

/* 加速板逐帧路径：主精灵中与相位无关的量（开方半径、噪声散布、尺寸、素材、透明度）
 * 只在配置变化时计算一次，逐帧只计算旋转与呼吸。结果与 demo_instances 逐项一致。 */
void demo_galaxy_prepare(const demo_config_t *c,demo_galaxy_sprite_t *s) {
    static const unsigned sizes[4]={6,10,16,24};
    for(unsigned draw=0;draw<c->count;draw++) {
        unsigned i=c->count-1u-draw,arm=i&3u,groups=c->count/4u;
        if(!groups) groups=1;
        unsigned radius=18u+root((i/4u)*384u*384u/groups);
        uint32_t r=noise(i);int scatter=(int)(r%37u)-18;
        unsigned angle=arm*256u+radius*2003u/1024u+(int)((r>>8)%13u)-6;
        unsigned level=i%71u==0?3u:i%19u==0?2u:i%5u==0?1u:0u;
        if(level>c->size) level=c->size;
        s[draw]=(demo_galaxy_sprite_t){(uint16_t)radius,(uint16_t)(angle&(DEMO_MOTION_PHASES-1u)),
            (int8_t)(scatter*65/100),(int8_t)((int)((r>>16)%25u)-12-(int)sizes[level]/2),
            (uint8_t)(sizes[level]/2u),(uint8_t)(DEMO_GALAXY_ASSET+level*16u+arm*4u+((arm+radius/110u)&3u)),
            (uint8_t)((89u+(i%7u)*19u)*c->alpha/255u),(uint8_t)arm,{0}};
    }
}
void demo_instances_prepared(const demo_config_t *c,unsigned phase,engine_instance_t *v,const demo_galaxy_sprite_t *s) {
    unsigned n=0;
    for(unsigned i=0;i<82;i++,n++)
        instance(v,n,30+(int)((i*137u)%896u),224+(int)((i*i*31u)%816u),DEMO_STAR_ASSET,(33u+(i%4u)*15u)*c->alpha/255u);
    for(unsigned i=0;i<84;i++,n++) {
        unsigned angle=i*DEMO_MOTION_PHASES/84u;
        instance(v,n,480+demo_sine(angle+256u)*422/32767,652+demo_sine(angle)*328/32767,DEMO_STAR_ASSET,36u*c->alpha/255u);
    }
    int breathing[4];
    for(unsigned arm=0;arm<4;arm++) breathing[arm]=32767+demo_sine(phase+arm*256u)*55/1000;
    for(unsigned draw=0;draw<c->count;draw++,n++) {
        const demo_galaxy_sprite_t *p=&s[draw];
        unsigned angle=p->angle+phase;
        int span=(int)p->radius*breathing[p->arm]/32767;
        if(c->concentrated) span=span*55/100;
        int x=480+demo_sine(angle+256u)*span*98/3276700+p->scatter;
        int y=652+demo_sine(angle)*span*73/3276700+p->offset_y;
        v[n]=(engine_instance_t){(int16_t)(x-(int)p->half),(int16_t)y,p->asset,p->alpha,1,n,n};
    }
    for(unsigned i=0;i<24;i++,n++) {
        unsigned angle=i*DEMO_MOTION_PHASES/24u+phase;
        instance(v,n,480+demo_sine(angle+256u)*46/32767,652+demo_sine(angle)*34/32767,DEMO_STAR_ASSET,107u*c->alpha/255u);
    }
    instance(v,n++,462,634,DEMO_CORE_ASSET,204u*c->alpha/255u);
    v[n]=(engine_instance_t){0,0,DEMO_HUD_ASSET,255,0,n,0};
}
