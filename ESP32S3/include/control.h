#pragma once
#include <cstddef>
#include <cstdint>

namespace ti60 {
constexpr size_t kCommandMax = 95;
struct Packet { uint8_t data[kCommandMax+6]{}; size_t size = 0; };
inline uint8_t crc8(const uint8_t *data, size_t size) {
    uint8_t crc = 0;
    for (size_t i = 0; i < size; ++i) {
        crc ^= data[i];
        for (int bit = 0; bit < 8; ++bit) crc = (crc << 1) ^ ((crc & 128) ? 7 : 0);
    }
    return crc;
}
inline Packet smallPacket(uint8_t kind, unsigned value) {
    Packet p{{0xaa, kind, uint8_t(value), uint8_t(value >> 8), 0}, 5};
    p.data[4] = crc8(p.data, 4);
    return p;
}
struct Demo {
    unsigned count = 32, size = 1, concentrated = 0, mode = 0, speed = 1, paused = 0;
    unsigned width = 128, height = 80, color = 0x07ff, alpha = 112, test = 0, picture = 0, key_enable = 1;
};
inline Demo sceneDefaults(unsigned scene) {
    Demo d;
    d.test = scene;
    if (scene == 1) { d.width = 768; d.height = 640; d.alpha = 255; }
    if (scene == 2) { d.count = 768; d.width = 40; d.height = 40; d.color = 0xdc72; d.alpha = 31; }
    if (scene == 3) { d.mode = 1; d.count = 4096; d.size = 3; d.alpha = 255; }
    if (scene == 4) { d.mode = 1; d.count = 4096; d.size = 1; d.alpha = 96; }
    return d;
}
inline bool validDemo(const Demo &d) {
    return d.count <= (d.test == 4 ? 32768u : 4096u) && d.size <= 3 && d.concentrated <= 1 && d.mode <= 1 && d.speed <= 2 &&
        d.paused <= 1 && d.width >= 1 && d.width <= 768 && d.height >= 1 && d.height <= 640 &&
        d.color <= 65535 && d.alpha <= 255 && d.test <= 4 && d.mode == unsigned(d.test >= 3) && d.picture <= 1 && d.key_enable <= 1;
}
inline Packet demoPacket(const Demo &d, bool reset = false) {
    Packet p{{0xaa, uint8_t(reset ? 0x73 : 0x72)}, 12};
    const unsigned flags = d.mode | d.size << 1 | d.concentrated << 3 | d.speed << 4 | d.paused << 6;
    const uint32_t words[] = {d.count | flags << 16,
        d.width | d.height << 10 | (d.test & 3u) << 20 | d.picture << 22 | d.key_enable << 23,
        d.color | d.alpha << 16};
    if (!reset) for (int i = 0; i < 3; ++i) for (int j = 0; j < 3; ++j)
        p.data[2 + i * 3 + j] = words[i] >> (j * 8);
    p.data[11] = crc8(p.data, 11);
    return p;
}
inline uint32_t word24(const uint8_t *p) { return p[0] | uint32_t(p[1]) << 8 | uint32_t(p[2]) << 16; }
inline bool validCommand(const uint8_t *data, size_t size) {
    if (size < 7 || size > kCommandMax+6 || data[0] != 0xaa || data[1] != 0x58 ||
        !(data[2] | data[3]) || !data[4] || data[4] > kCommandMax || size != size_t(data[4])+6 ||
        crc8(data, size-1) != data[size-1]) return false;
    for (size_t i = 0; i < data[4]; ++i) if (data[5+i] < 32 || data[5+i] > 126) return false;
    return true;
}
inline bool decodeDemo(const uint8_t *p, Demo &d) {
    const unsigned flags = p[4], details = word24(p + 5), style = word24(p + 8);
    d.count = p[2] | unsigned(p[3]) << 8;
    d.mode = flags & 1; d.size = flags >> 1 & 3; d.concentrated = flags >> 3 & 1;
    d.speed = flags >> 4 & 3; d.paused = flags >> 6 & 1;
    d.width = details & 1023; d.height = details >> 10 & 1023; d.test = details >> 20 & 3;
    if (d.test == 0 && d.mode == 1) d.test = 4;
    d.picture = details >> 22 & 1; d.key_enable = details >> 23 & 1;
    d.color = style & 65535; d.alpha = style >> 16;
    return !(flags & 128) && validDemo(d);
}

// Button bit positions match the standard browser layout, only for displaying the remote pad.
struct Pad {
    bool connected = false;
    uint32_t buttons = 0;
    float x = 0, y = 0, rx = 0, ry = 0;
    unsigned lt = 0, rt = 0;
};
inline int axis(float value, int previous, float threshold) {
    if (value <= -threshold) return -1;
    if (value >= threshold) return 1;
    if (previous < 0 && value < -threshold * 0.72f) return -1;
    if (previous > 0 && value > threshold * 0.72f) return 1;
    return 0;
}
class Control {
public:
    using Send = void (*)(const Packet &);
    // 模式包在板端可重复接收：同一模式不会重开游戏，只会再回复一次 APP。
    static constexpr uint32_t kModeRetryMs = 1000;
    static constexpr unsigned kModeAttempts = 5;
    explicit Control(Send send) : send_(send) {}
    Demo demo;
    Pad pad;
    unsigned mode = 0, population = 0, deadzone = 25;
    int confirmed = -1;
    // 重发用尽仍未确认；之后收到对应 APP 时清除。
    bool modeTimedOut = false;
    // -2: idle, -1: BLE, otherwise the WebSocket client currently controlling.
    int inputOwner = -2;
    unsigned held = 0;

    void selectMode(unsigned next) {
        stop();
        if (mode != next) population = 0; // The FPGA clears game state on a mode change.
        mode = next; confirmed = -1; resetInput();
        send_(smallPacket(0x57, mode));
        if (mode == 0) send_(demoPacket(demo));
        else send_(smallPacket(0x55, 0));
        waitForMode();
    }
    // 开发板重新启动后回到默认游戏模式并清空战局，按当前选择重新下发。
    void boardRestarted() { population = 0; selectMode(mode); }
    void stop() { release(); inputOwner = -2; lapsed_ = -2; }
    void disconnect(unsigned client) { if (lapsed_ == int(client)) lapsed_ = -2; if (inputOwner == int(client)) stop(); }
    bool webInput(unsigned client, unsigned value, unsigned events, bool takeover, uint32_t now) {
        if (mode != 1 || confirmed != 1 || (value & ~0x100fu) || (events & ~0x2ff0u)) return false;
        if ((value & 3) == 3) value &= ~3u;
        if ((value & 12) == 12) value &= ~12u;
        if (takeover && (value || events)) { if (inputOwner != int(client)) release(); inputOwner = int(client); }
        // 网络抖动导致 450 ms 超时释放后，同一网页仍按住方向时由刷新恢复控制；
        // 其他来源接管或明确停止后 lapsed_ 已清除，旧刷新仍不能抢回控制。
        if (inputOwner == -2 && lapsed_ == int(client) && value) inputOwner = int(client);
        if (inputOwner != int(client)) return true; // A stale heartbeat cannot retake control.
        lapsed_ = -2;
        webAt_ = now; held = value; send_(smallPacket(0x55, value | events));
        return true;
    }
    void tick(uint32_t now) {
        if (confirmed == int(mode)) { modeAttempts_ = 0; modeTimedOut = false; }
        else if (modeAttempts_) {
            // 请求后的第一次 tick 开始计时，此后每秒重发一次模式包。
            if (!modeArmed_) { modeArmed_ = true; modeAt_ = now; }
            else if (uint32_t(now-modeAt_) >= kModeRetryMs) {
                if (modeAttempts_ >= kModeAttempts) { modeAttempts_ = 0; modeTimedOut = true; }
                else { ++modeAttempts_; modeAt_ = now; send_(smallPacket(0x57, mode)); }
            }
        }
        if (inputOwner >= 0 && uint32_t(now-webAt_) >= 450) { const int lapsed = inputOwner; stop(); lapsed_ = lapsed; }
        if (mode == 1 && confirmed == 1 && held && uint32_t(now-refreshAt_) >= 100) {
            refreshAt_ = now; send_(smallPacket(0x55, held));
        }
    }
    void setDeadzone(unsigned value) { deadzone = value; resetInput(); }
    void synchronize() { if (confirmed != int(mode)) selectMode(mode); }

    // Configuration packets and controller input have separate validated entry points.
    bool accept(const uint8_t *data, size_t size) {
        if (size < 5 || size > kCommandMax+6 || data[0] != 0xaa || crc8(data, size - 1) != data[size - 1]) return false;
        if (data[1] == 0x58) {
            if (mode != 1 || confirmed != 1 || !validCommand(data, size)) return false;
            Packet packet; packet.size=size;
            for (size_t i=0;i<size;++i) packet.data[i]=data[i];
            send_(packet); return true;
        }
        if (size == 5 && data[1] == 0x57 && data[2] <= 1 && data[3] == 0) {
            selectMode(data[2]); return true;
        }
        if (size == 5 && data[1] == 0x56) {
            const unsigned n = data[2] | unsigned(data[3]) << 8;
            if (n > 768 || mode != 1) return false;
            population = n; send_(smallPacket(0x56, n)); return true;
        }
        if (size == 12 && (data[1] == 0x72 || data[1] == 0x73)) {
            Demo next;
            if (data[1] == 0x72 && !decodeDemo(data, next)) return false;
            if (data[1] == 0x73) for (unsigned i = 2; i < 11; ++i) if (data[i]) return false;
            demo = next;
            if (mode != 0) { stop(); mode = 0; population = 0; confirmed = -1; resetInput(); waitForMode(); }
            send_(demoPacket(demo, data[1] == 0x73)); return true;
        }
        return false;
    }
    void sample(const Pad &next) {
        const bool first = !pad.connected;
        if (!next.connected) {
            if (pad.connected && inputOwner == -1) stop();
            pad = next; resetInput(); return;
        }
        pad = next;
        const unsigned edge = first ? 0 : pad.buttons & ~previous_;
        previous_ = pad.buttons;
        if (edge & (1u << 17)) { selectMode(mode ^ 1u); return; }
        if ((edge & (1u << 16)) && mode != 1u) { selectMode(1u); return; }
        if (confirmed != int(mode)) return;
        if (mode == 0) { demoInput(edge); return; }
        x_ = axis(pad.x, x_, deadzone / 100.0f); y_ = axis(pad.y, y_, deadzone / 100.0f);
        unsigned value = ((x_ < 0 || (pad.buttons & (1 << 14))) ? 4 : 0) |
            ((x_ > 0 || (pad.buttons & (1 << 15))) ? 8 : 0) |
            ((y_ < 0 || (pad.buttons & (1 << 12))) ? 1 : 0) |
            ((y_ > 0 || (pad.buttons & (1 << 13))) ? 2 : 0) |
            ((pad.buttons & (1 << 4)) ? 4096 : 0);
        if ((value & 3) == 3) value &= ~3u;
        if ((value & 12) == 12) value &= ~12u;
        const unsigned events = ((edge & (1 << 0)) ? 16 : 0) | ((edge & (1 << 1)) ? 64 : 0) |
            ((edge & (1 << 2)) ? 256 : 0) | ((edge & (1 << 3)) ? 512 : 0) |
            ((edge & (1 << 9)) ? 32 : 0) | ((edge & (1 << 8)) ? 128 : 0) |
            ((edge & (1 << 16)) ? 2048 : 0) | ((edge & (1 << 5)) ? 8192 : 0);
        const bool changed = value != lastHeld_;
        lastHeld_ = value;
        if ((changed && value) || events) {
            if (inputOwner != -1) release();
            inputOwner = -1; lapsed_ = -2;
        }
        if (inputOwner == -1 && (changed || events)) { held = value; send_(smallPacket(0x55, value | events)); }
    }
private:
    Send send_;
    unsigned previous_ = 0, lastHeld_ = 0, modeAttempts_ = 0;
    uint32_t webAt_ = 0, refreshAt_ = 0, modeAt_ = 0;
    bool modeArmed_ = false;
    int x_ = 0, y_ = 0;
    // 因网页失联超时被释放的连接；-2 表示无。
    int lapsed_ = -2;
    void waitForMode() { modeAttempts_ = 1; modeArmed_ = false; modeTimedOut = false; }
    void resetInput() { previous_ = pad.buttons; lastHeld_ = 0; x_ = y_ = 0; if(inputOwner < 0) held = 0; }
    void release() { if (mode == 1) send_(smallPacket(0x55, 0)); held = 0; }
    void demoInput(unsigned edge) {
        if (!edge) return;
        if (edge & (1 << 8)) { demo = Demo{}; send_(demoPacket(demo, true)); return; }
        if (demo.test != 1) {
            const unsigned step = demo.test == 0 ? 8 : demo.test == 4 ? 1024 : 64;
            // 与网页 countLimits 一致：低于固件容量，保证演示仍可流畅。
            static const unsigned limits[] = {128, 4096, 2048, 4096, 16384};
            const unsigned maximum = limits[demo.test];
            if (edge & (1 << 4)) demo.count = demo.count < step ? 0 : demo.count - step;
            if (edge & (1 << 5)) demo.count = demo.count > maximum - step ? maximum : demo.count + step;
        }
        if (demo.mode || demo.test == 0) {
            if ((edge & (1 << 14)) && demo.size) --demo.size;
            if ((edge & (1 << 15)) && demo.size < 3) ++demo.size;
        }
        if (edge & (1 << 12)) {
            const unsigned scene = demo.test;
            const unsigned speed = demo.speed, paused = demo.paused;
            demo = sceneDefaults((scene + 1) % 5); demo.speed = speed; demo.paused = paused;
        }
        if (demo.mode && (edge & (1 << 13))) demo.concentrated ^= 1;
        if (edge & (1 << 9)) demo.paused ^= 1;
        send_(demoPacket(demo));
    }
};
} // namespace ti60
