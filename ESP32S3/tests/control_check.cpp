#include "control.h"
#include "command_router.h"
#include <cassert>
#include <cstdio>
#include <cstring>
#include <iostream>
#include <vector>
#include "fpga_parser.h"
#include "browser_fixtures.h"
#include "browser_commands.h"

static fpga_snapshot fpga;
static std::vector<ti60::Packet> sent;
static void receive(const ti60::Packet &p) {
    sent.push_back(p);
    fpga_receive(p.data, p.size); fpga = fpga_state();
}
static void commandRouting() {
    fpga_reset(); sent.clear();
    ti60::Control c(receive); c.selectMode(1); c.confirmed = 1;
    ti60::CommandRouter router;
    using Result = ti60::CommandRouter::Result;
    const auto &a = commandFixtures[0];
    const auto &b = commandFixtures[1];
    const unsigned originalId = unsigned(a.bytes[2]) | unsigned(a.bytes[3]) << 8;
    ti60::CommandRouter::Destination destination;
    const char *reply = nullptr;
    char command[96], line[128];
    assert(router.submit(c, 0, a.bytes, a.size, 100) == Result::Sent);
    const auto count = sent.size();
    // A second page reusing the same browser ID cannot overwrite the FPGA slot,
    // or claim that the first page's reply executed its own command.
    assert(router.submit(c, 1, a.bytes, a.size, 101) == Result::Busy);
    assert(router.submit(c, 2, b.bytes, b.size, 102) == Result::Busy);
    assert(sent.size() == count);
    const unsigned firstId = fpga_take_command(command, sizeof(command));
    assert(firstId && firstId != originalId && std::strcmp(command, "status") == 0);
    for (const char *invalid : {"", "SP", "SP ", "SP 0 OK result", "SP 65536 OK result", "SP 1 OK", "SP 1 OK ", "SP 1 ERR"})
        assert(!router.reply(invalid, destination, reply));
    std::snprintf(line, sizeof(line), "SP %u OK status result", firstId);
    assert(router.reply(line, destination, reply));
    assert(destination.client == 0 && destination.id == originalId && std::strcmp(reply, "OK status result") == 0);
    assert(!router.reply(line, destination, reply));
    assert(router.submit(c, 1, a.bytes, a.size, 200) == Result::Sent);
    const unsigned secondId = fpga_take_command(command, sizeof(command));
    assert(secondId != firstId && !router.reply(line, destination, reply));
    // Reusing the disconnected WebSocket slot must never receive its old reply.
    router.disconnect(1);
    std::snprintf(line, sizeof(line), "SP %u ERR changed mode", secondId);
    assert(router.reply(line, destination, reply) && destination.client == -1);
    assert(router.submit(c, 1, a.bytes, a.size, 0xfffffff0u) == Result::Sent);
    const unsigned timedOutId = fpga_take_command(command, sizeof(command));
    assert(!router.expire(0xfffffff0u + 4999u, destination));
    assert(router.expire(0xfffffff0u + 5000u, destination));
    assert(destination.client == 1 && destination.id == originalId);
    assert(router.submit(c, 3, a.bytes, a.size, 6000) == Result::Sent);
    const unsigned latestId = fpga_take_command(command, sizeof(command));
    std::snprintf(line, sizeof(line), "SP %u OK late result", timedOutId);
    assert(!router.reply(line, destination, reply));
    std::snprintf(line, sizeof(line), "SP %u OK current result", latestId);
    assert(router.reply(line, destination, reply) && destination.client == 3);
    for (const auto &fixture : commandFixtures) {
        assert(router.submit(c, 2, fixture.bytes, fixture.size, 6100) == Result::Sent);
        const auto id = fpga_take_command(command, sizeof(command));
        assert(std::strlen(command) == fixture.bytes[4] && !std::memcmp(command, fixture.bytes+5, fixture.bytes[4]));
        std::snprintf(line, sizeof(line), "SP %u OK executed", id);
        assert(router.reply(line, destination, reply) && destination.client == 2);
        assert(destination.id == (unsigned(fixture.bytes[2]) | unsigned(fixture.bytes[3]) << 8));
    }
    c.selectMode(0);
    assert(router.submit(c, 0, a.bytes, a.size, 7000) == Result::Invalid);
    std::cout << "PASS multi_client_commands=pass reply_ownership=pass disconnect_slot_reuse=pass late_reply_isolation=pass timeout_wrap=pass\n";
}
static unsigned modePackets(size_t from, unsigned mode) {
    unsigned count = 0;
    for (size_t i = from; i < sent.size(); ++i)
        if (sent[i].size == 5 && sent[i].data[1] == 0x57 && sent[i].data[2] == mode) ++count;
    return count;
}
static void modeRecovery() {
    using C = ti60::Control;
    fpga_reset(); sent.clear();
    ti60::Control c(receive);
    c.selectMode(1);
    assert(modePackets(0, 1) == 1);
    // 首次 tick 开始计时；每满 1 秒只重发模式包，用尽后标记超时且不再发送。
    uint32_t now = 0xfffffc00u; // 跨越 32 位计时回绕
    c.tick(now);
    for (unsigned i = 1; i < C::kModeAttempts; ++i) {
        c.tick(now + C::kModeRetryMs * i - 1); assert(modePackets(0, 1) == i);
        c.tick(now + C::kModeRetryMs * i); assert(modePackets(0, 1) == i + 1);
    }
    assert(!c.modeTimedOut);
    c.tick(now + C::kModeRetryMs * C::kModeAttempts); assert(c.modeTimedOut);
    const auto quiet = sent.size();
    for (unsigned i = 1; i <= 10; ++i) c.tick(now + C::kModeRetryMs * (C::kModeAttempts + i));
    assert(sent.size() == quiet && modePackets(0, 1) == C::kModeAttempts);
    for (size_t i = 0; i < sent.size(); ++i) assert(sent[i].data[1] == 0x57 || i == 1); // 只有首轮带松开包
    // 迟到的确认仍被接受并清除超时。
    c.confirmed = 1; c.tick(now + 20000); assert(!c.modeTimedOut);

    // 确认后不再重发；新的请求重新开始计数。
    sent.clear(); c.selectMode(0); c.tick(100); c.confirmed = 0;
    for (uint32_t t = 100; t < 10000; t += 250) c.tick(t);
    assert(modePackets(0, 0) == 1);
    // Demo 设置隐含切换到 Demo，同样等待确认。
    c.selectMode(1); c.confirmed = 1; c.tick(10000); sent.clear();
    const auto demo = ti60::demoPacket(ti60::Demo{});
    assert(c.accept(demo.data, demo.size)); c.tick(10000); c.tick(11000);
    assert(c.mode == 0 && modePackets(0, 0) == 1);

    // 开发板复位：开机进入游戏、战局清空；ESP32 按当前选择重新下发并等待确认。
    c.selectMode(1); c.confirmed = 1; c.tick(12000);
    const auto population = ti60::smallPacket(0x56, 256);
    assert(c.accept(population.data, population.size) && fpga.population == 256);
    c.held = 8; sent.clear(); fpga_reset();
    c.boardRestarted();
    assert(c.confirmed == -1 && c.population == 0 && c.held == 0 && fpga.mode == 1 && fpga.held == 0);
    assert(modePackets(0, 1) == 1);
    c.selectMode(0); c.confirmed = 0; c.tick(13000);
    c.demo = ti60::sceneDefaults(2); sent.clear(); fpga_reset();
    c.boardRestarted();
    assert(fpga.mode == 0 && fpga.count == c.demo.count && fpga.test == 2 && c.confirmed == -1);
    c.tick(14000); c.tick(15000); assert(modePackets(0, 0) == 2);
    std::cout << "PASS mode_resend=" << C::kModeAttempts << " timeout_flag=pass late_confirm=pass board_restart=pass\n";
}
int main() {
    modeRecovery();
    fpga_reset();
    ti60::Control c(receive);
    for (const auto &fixture : demoFixtures) {
        const auto encoded = ti60::demoPacket(fixture.config);
        assert(!std::memcmp(encoded.data, fixture.bytes, 12));
        assert(c.accept(fixture.bytes, 12));
        assert(fpga.mode == 0 && fpga.count == fixture.config.count);
        assert(fpga.test == fixture.config.test);
        assert(fpga.width == fixture.config.width && fpga.height == fixture.config.height);
        assert(fpga.alpha == fixture.config.alpha && fpga.color == fixture.config.color);
        assert(fpga.picture == fixture.config.picture && fpga.key_enable == fixture.config.key_enable);
    }
    c.selectMode(1);
    assert(fpga.mode == 1 && fpga.population == 0);
    const auto population = ti60::smallPacket(0x56, 256);
    assert(c.accept(population.data, population.size));
    assert(c.population == 256 && fpga.population == 256);
    c.selectMode(1); // Reconfirming the existing mode preserves FPGA state.
    assert(c.population == 256 && fpga.population == 256);
    c.selectMode(0); c.selectMode(1);
    assert(c.population == 0 && fpga.population == 0);
    assert(c.accept(population.data, population.size));
    const auto demoSwitch = ti60::demoPacket(ti60::Demo{});
    assert(c.accept(demoSwitch.data, demoSwitch.size));
    assert(c.population == 0 && fpga.population == 0);
    c.selectMode(1);
    c.confirmed = 1;
    ti60::Pad pad; pad.connected = true; c.sample(pad);
    pad.x = 0.9f; c.sample(pad); assert(fpga.held == 8);
    pad.x = 0.22f; c.sample(pad); assert(fpga.held == 8);
    pad.x = 0.17f; c.sample(pad); assert(fpga.held == 0);
    // A short tap and release remain two distinct UART writes.
    const auto before = sent.size();
    pad.buttons = 1 << 15; c.sample(pad); pad.buttons = 0; c.sample(pad);
    assert(sent.size() == before + 2 && sent[before].data[2] == 8 && sent.back().data[2] == 0);
    pad.buttons = 1 << 9; c.sample(pad);
    const auto pause = sent.size();
    for (int i = 0; i < 100; ++i) c.sample(pad);
    assert(sent.size() == pause && sent.back().data[2] == 32);
    pad.buttons = 0; c.sample(pad);
    // Every Starport action must survive the BLE mapping and firmware parser.
    const unsigned buttons[]={0,1,2,3,8,9,16,5}, actions[]={16,64,256,512,128,32,2048,8192};
    for (unsigned i=0;i<8;i++) {
        pad.buttons=0; c.sample(pad); pad.buttons=1u<<buttons[i]; c.sample(pad);
        assert((unsigned(sent.back().data[2]) | unsigned(sent.back().data[3])<<8)==actions[i]);
        const auto edgeCount=sent.size(); c.sample(pad); assert(sent.size()==edgeCount);
    }
    pad.buttons=0; c.sample(pad);
    pad.buttons = 1 << 4; c.sample(pad); assert(fpga.population == 0 && fpga.held == 4096);
    c.tick(10000); assert(fpga.held == 4096);
    assert((unsigned(sent.back().data[2]) | unsigned(sent.back().data[3])<<8)==4096);
    c.sample(ti60::Pad{}); assert(fpga.held == 0); // LB 断线后也必须松开。
    pad.buttons = 0; c.sample(pad);
    pad.buttons = (1 << 14) | (1 << 15); c.sample(pad); assert(fpga.held == 0);
    pad.buttons = 1 << 15; c.sample(pad); assert(fpga.held == 8);
    c.sample(ti60::Pad{}); assert(fpga.held == 0); // BLE loss releases held buttons.
    c.sample(pad); c.stop(); assert(fpga.held == 0);
    c.sample(pad); assert(fpga.held == 0); // Held input cannot undo Stop.
    pad.buttons = 1 << 9; c.sample(pad); assert(sent.back().data[2] == 32); // New action resumes automatically.
    c.selectMode(0); assert(fpga.held == 0 && fpga.mode == 0);
    c.confirmed=0;pad.buttons=0;c.sample(pad);pad.buttons=1u<<16;c.sample(pad);
    assert(c.mode==1 && fpga.mode==1); // Xbox from Demo enters the fresh game title.
    c.selectMode(0);
    pad.buttons = 0; c.sample(pad);
    pad.buttons = 1 << 5; const auto waiting = sent.size(); c.sample(pad);
    assert(sent.size() == waiting); // No shortcuts until FPGA acknowledges its presented mode.
    c.confirmed = 0; pad.buttons = 0; c.sample(pad); pad.buttons = 1 << 5; c.sample(pad);
    assert(fpga.count == c.demo.count);
    for (unsigned scene = 0; scene < 5; ++scene) {
        c.demo = ti60::sceneDefaults(scene);
        pad.buttons = 0; c.sample(pad); pad.buttons = 1 << 12; c.sample(pad);
        const auto expected = ti60::demoPacket(demoFixtures[(scene + 1) % 5].config);
        assert(!std::memcmp(sent.back().data, expected.data, 12));
    }
    auto invalid = ti60::smallPacket(0x55, 2);
    assert(!c.accept(invalid.data, invalid.size)); // A web page cannot inject gamepad movement.
    invalid = ti60::demoPacket(ti60::Demo{}, true); invalid.data[2] = 1;
    invalid.data[11] = ti60::crc8(invalid.data, 11);
    assert(!c.accept(invalid.data, invalid.size));
    auto valid = ti60::demoPacket(ti60::Demo{}); valid.data[11] ^= 1;
    assert(!c.accept(valid.data, valid.size));
    assert(!c.accept(commandFixtures[0].bytes,commandFixtures[0].size));
    c.selectMode(1);
    assert(!c.accept(commandFixtures[0].bytes,commandFixtures[0].size));
    c.confirmed=1;
    for(const auto &fixture:commandFixtures) {
        assert(c.accept(fixture.bytes,fixture.size));
        assert(sent.back().size==fixture.size && !std::memcmp(sent.back().data,fixture.bytes,fixture.size));
        char line[96];
        assert(fpga_take_command(line,sizeof(line))==(unsigned(fixture.bytes[2]) | unsigned(fixture.bytes[3])<<8));
        assert(std::strlen(line)==fixture.bytes[4] && !std::memcmp(line,fixture.bytes+5,fixture.bytes[4]));
        for(unsigned bit=0;bit<fixture.size*8;++bit) {
            auto broken=fixture;broken.bytes[bit/8]^=1u<<(bit%8);
            assert(!c.accept(broken.bytes,broken.size));
        }
    }
    std::cout << "PASS browser_console_cases=" << sizeof(commandFixtures)/sizeof(commandFixtures[0]) << " command_payload_parser=pass corrupt_packets=pass\n";
    std::cout << "PASS browser_config_cases=" << sizeof(demoFixtures)/sizeof(demoFixtures[0])
              << " fpga_parser=pass game_edges=pass disconnect_release=pass shortcuts=pass\n";
    commandRouting();
}
