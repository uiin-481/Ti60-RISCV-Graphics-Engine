#pragma once
#include <cstdint>
#include <cstring>

namespace ti60 {
// 与 FPGA 的 SP_FEEDBACK_* 位对应；同一步多个事件优先反馈结算、受伤、技能。
enum : uint8_t { FeedbackConfirm=1, FeedbackDash=2, FeedbackBurst=4,
    FeedbackHurt=8, FeedbackDefeat=16, FeedbackVictory=32 };
inline bool parseFeedback(const char *line, uint8_t &events) {
    if (std::strncmp(line, "HAP ", 4) != 0) return false;
    const char *p=line+4;
    if (*p<'0' || *p>'9') return false;
    unsigned value=unsigned(*p++-'0');
    if (*p>='0' && *p<='9') value=value*10+unsigned(*p++-'0');
    if (*p || value>63) return false;
    events=uint8_t(value);
    return true;
}
struct RumbleReport { uint8_t bytes[8]; };
inline RumbleReport rumbleReport(uint8_t events) {
    uint8_t strong=0, weak=0, ticks=0;
    if (events & FeedbackDefeat) { strong=75; weak=35; ticks=30; }
    else if (events & FeedbackVictory) { strong=40; weak=65; ticks=40; }
    else if (events & FeedbackHurt) { strong=65; weak=35; ticks=18; }
    else if (events & FeedbackBurst) { strong=55; weak=65; ticks=16; }
    else if (events & FeedbackDash) { strong=15; weak=45; ticks=8; }
    else if (events & FeedbackConfirm) { weak=20; ticks=4; }
    // BLE Report ID 3 的载荷不带 ID。两个主电机，持续单位 10ms，无延迟、无重复。
    return {{0x03, 0, 0, strong, weak, ticks, 0, 0}};
}
} // namespace ti60
