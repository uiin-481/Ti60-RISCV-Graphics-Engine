#include "runtime_fakes.h"
#include <chrono>
#include <future>
#include <iostream>
#include <thread>
#include "../src/main.cpp"

std::deque<ti60::Pad> testPads;
std::vector<uint8_t> testFeedback;
void xboxBegin() {}
bool xboxRead(ti60::Pad &pad) {
    if (testPads.empty()) return false;
    pad = testPads.front(); testPads.pop_front(); return true;
}
bool xboxTakeOverflow() { return false; }
bool xboxFeedback(uint8_t events) { testFeedback.push_back(events); return true; }
std::mutex networkGate;
std::condition_variable networkWake;
bool blockWrite = false, writeEntered = false, releaseWrite = false;
void testNetworkWrite() {
    std::unique_lock<std::mutex> lock(networkGate);
    if (!blockWrite) return;
    writeEntered = true; networkWake.notify_all();
    networkWake.wait(lock, [] { return releaseWrite; });
}

int main() {
    setup();
    assert(ready && WiFi.scanned && WiFi.modeValue == WIFI_AP);
    assert(WiFi.apChannel == 11 && testBandwidth == 20);
    assert(createdTasks == std::vector<std::string>({"control", "websocket"}));

    http.path = "/app.mjs";
    serveRequest();
    assert(http.code == 200 && http.bodyBytes > 0);
    assert(http.responseHeaders["Cache-Control"] == "no-cache");
    const String etag = http.responseHeaders["ETag"];
    assert(etag.length() == 66);
    http.requestHeaders["If-None-Match"] = etag;
    serveRequest();
    assert(http.code == 304 && http.bodyBytes == 0);
    http.requestHeaders["If-None-Match"] = "\"previous-firmware\"";
    serveRequest();
    assert(http.code == 200 && http.bodyBytes > 0);
    http.host = "connectivitycheck.test";
    serveRequest();
    assert(http.code == 302 && http.responseHeaders["Cache-Control"] == "no-store");
    assert(http.responseHeaders["Location"] == "http://192.168.4.1/");

    onWebSocket(0, WStype_CONNECTED, nullptr, 0);
    {
        ControlLock lock;
        control.selectMode(1); control.confirmed = 1;
        assert(control.webInput(0, 1, 0, true, 100));
        ti60::Pad neutral; neutral.connected = true; testPads.push_back(neutral);
        controlStep();
        assert(outbox.push(-1, "network message"));
    }
    {
        std::lock_guard<std::mutex> lock(networkGate); blockWrite = true;
    }
    auto network = std::async(std::launch::async, [] { deliverOutbox(); });
    {
        std::unique_lock<std::mutex> lock(networkGate);
        assert(networkWake.wait_for(lock, std::chrono::seconds(2), [] { return writeEntered; }));
    }
    // Exercise the actual controlStep while the actual deliverOutbox is blocked.
    auto controller = std::async(std::launch::async, [] {
        ControlLock lock;
        testNow = 550; controlStep();
        assert(control.inputOwner == -2 && control.held == 0); // 450 ms release
        ti60::Pad right; right.connected = true; right.x = 1; testPads.push_back(right);
        controlStep();
        assert(control.inputOwner == -1 && control.held == 8);
        fpga.inject("HAP 2\n"); controlStep();
        assert(testFeedback.back() == 2);
        while (!outbox.full()) assert(outbox.push(-1, "queued telemetry"));
        testNow = 650; controlStep(); // A full network queue must not stop input refresh.
        const auto &last = fpga.tx.back();
        assert(last[1] == 0x55 && last[2] == 8);
    });
    assert(controller.wait_for(std::chrono::seconds(2)) == std::future_status::ready);
    controller.get();
    {
        std::lock_guard<std::mutex> lock(networkGate); releaseWrite = true;
    }
    networkWake.notify_all(); network.get();
    deliverOutbox(); // 一次最多取出整个队列，腾出回传空间。
    assert(!outbox.full());
    {
        // 开发板复位：0 字节等杂散字节与开机行连在一起；ESP32 释放输入并按当前模式重新同步。
        ControlLock lock;
        fpga.tx.clear();
        fpga.rx.push_back('\0'); fpga.rx.push_back(char(0xff));
        fpga.inject("CONTROLLER_READY DEMO=0 GAME=1\r\n");
        testNow = 700; controlStep();
        assert(control.confirmed == -1 && control.mode == 1 && control.held == 0);
        bool modeSent = false;
        for (const auto &packet : fpga.tx) modeSent |= packet.size() == 5 && packet[1] == 0x57 && packet[2] == 1;
        assert(modeSent);
        assert(stateJson().indexOf("\"modeTimedOut\":false") >= 0);
        fpga.inject("APP 1\n"); testNow = 710; controlStep();
        assert(control.confirmed == 1);
    }
    std::cout << "PASS actual runtime: HTTP 200/304/update/portal, AP startup, blocked network input/release/haptics, board restart resync\n";
}
