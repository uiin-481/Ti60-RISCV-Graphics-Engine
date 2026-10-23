#include "haptics.h"
#include "sp/game.h"
#include <cassert>
#include <cstdio>
#include <cstring>

static_assert(unsigned(ti60::FeedbackConfirm)==SP_FEEDBACK_CONFIRM);
static_assert(unsigned(ti60::FeedbackDash)==SP_FEEDBACK_DASH);
static_assert(unsigned(ti60::FeedbackBurst)==SP_FEEDBACK_BURST);
static_assert(unsigned(ti60::FeedbackHurt)==SP_FEEDBACK_HURT);
static_assert(unsigned(ti60::FeedbackDefeat)==SP_FEEDBACK_DEFEAT);
static_assert(unsigned(ti60::FeedbackVictory)==SP_FEEDBACK_VICTORY);
int main() {
    uint8_t events=255;
    for (unsigned i=0; i<64; ++i) {
        char line[16]; std::snprintf(line,sizeof(line),"HAP %u",i);
        assert(ti60::parseFeedback(line,events) && events==i);
        auto report=ti60::rumbleReport(events);
        assert(report.bytes[0]==3 && report.bytes[1]==0 && report.bytes[2]==0);
        assert(report.bytes[3]<=100 && report.bytes[4]<=100);
        assert(report.bytes[5]<=40 && report.bytes[6]==0 && report.bytes[7]==0);
        assert((i!=0)==(report.bytes[5]!=0));
    }
    const char *invalid[]={"", "HAP", "HAP ", "HAP -1", "HAP 64", "HAP 255", "HAP 1 extra",
        "HAP 1.0", "HAP +1", "APP 1", "HAP 999999999999999999999999999", "HAP 2\nHAP 3"};
    for (const char *line:invalid) {
        events=255; assert(!ti60::parseFeedback(line,events) && events==255);
    }
    // 外部 HID 协议的 8 字节顺序：主电机使能、两个扳机、强、弱、时长、间隔、重复。
    const uint8_t confirm[]={3,0,0,0,20,4,0,0}, stop[]={3,0,0,0,0,0,0,0};
    auto report=ti60::rumbleReport(ti60::FeedbackConfirm);
    assert(std::memcmp(report.bytes,confirm,8)==0);
    report=ti60::rumbleReport(0); assert(std::memcmp(report.bytes,stop,8)==0);
    const auto defeat=ti60::rumbleReport(ti60::FeedbackDefeat);
    report=ti60::rumbleReport(63); assert(std::memcmp(report.bytes,defeat.bytes,8)==0);
    puts("HAPTICS_PROTOCOL_PASS masks=64 invalid=12 bounded_duration=pass");
}
