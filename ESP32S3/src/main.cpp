#include <Arduino.h>
#include <ArduinoJson.h>
#include <DNSServer.h>
#include <WebServer.h>
#include <WebSocketsServer.h>
#include <WiFi.h>
#include <esp_wifi.h>
#include <freertos/semphr.h>
#include "config.h"
#include "control.h"
#include "command_router.h"
#include "web_assets.h"
#include "xbox_ble.h"
#include "haptics.h"
#include "http_cache.h"
#include "network_outbox.h"
#include "wifi_channel.h"

namespace {
const IPAddress apAddress(192, 168, 4, 1);
DNSServer dns;
WebServer http(80);
WebSocketsServer sockets(kWebSocketPort);
HardwareSerial fpga(1);
uint32_t packetsSent = 0, bytesSent = 0, lastUartAt = 0;
String lastPacket, lastTelemetry, uartLine;
bool uartLineOverflow = false;
bool ready = false;
SemaphoreHandle_t controlMutex;
ti60::NetworkOutbox outbox;
static_assert(WEBSOCKETS_SERVER_CLIENT_MAX == ti60::NetworkOutbox::kClients,
              "Outbox session count must match the WebSocket server");
class ControlLock {
public:
    ControlLock() { xSemaphoreTake(controlMutex, portMAX_DELAY); }
    ~ControlLock() { xSemaphoreGive(controlMutex); }
    ControlLock(const ControlLock &) = delete;
    ControlLock &operator=(const ControlLock &) = delete;
};

void sendPacket(const ti60::Packet &packet) {
    if (fpga.write(packet.data, packet.size) != packet.size) {
        Serial.println("FPGA UART write failed"); return;
    }
    ++packetsSent; bytesSent += packet.size;
    char hex[3*(ti60::kCommandMax+6)+1]; size_t pos = 0;
    for (size_t i = 0; i < packet.size; ++i)
        pos += snprintf(hex + pos, sizeof(hex) - pos, i ? " %02X" : "%02X", packet.data[i]);
    lastPacket = hex;
}
ti60::Control control(sendPacket);
ti60::CommandRouter commands;

String stateJson() {
    JsonDocument doc;
    doc["type"] = "state";
    doc["mode"] = control.mode; doc["confirmed"] = control.confirmed; doc["modeTimedOut"] = control.modeTimedOut;
    doc["inputOwner"] = control.inputOwner; doc["deadzone"] = control.deadzone;
    doc["population"] = control.population;
    doc["packets"] = packetsSent; doc["bytes"] = bytesSent; doc["lastPacket"] = lastPacket;
    doc["lastUartAgeMs"] = lastUartAt ? int32_t(millis() - lastUartAt) : -1;
    auto d = doc["demo"].to<JsonObject>();
    d["count"] = control.demo.count; d["size"] = control.demo.size;
    d["concentrated"] = control.demo.concentrated; d["mode"] = control.demo.mode;
    d["speed"] = control.demo.speed; d["paused"] = control.demo.paused;
    d["width"] = control.demo.width; d["height"] = control.demo.height;
    d["color"] = control.demo.color; d["alpha"] = control.demo.alpha;
    d["test"] = control.demo.test; d["picture"] = control.demo.picture; d["key_enable"] = control.demo.key_enable;
    String output; serializeJson(doc, output); return output;
}
String padJson(const ti60::Pad &pad, unsigned held) {
    JsonDocument doc;
    doc["type"] = "pad";
    doc["connected"] = pad.connected; doc["buttons"] = pad.buttons;
    doc["x"] = pad.x; doc["y"] = pad.y;
    doc["rx"] = pad.rx; doc["ry"] = pad.ry;
    doc["lt"] = pad.lt; doc["rt"] = pad.rt;
    doc["held"] = held;
    String output; serializeJson(doc, output);
    return output;
}
void sendPad(const ti60::Pad &pad, unsigned held, int client) {
    if (client < 0 && sockets.connectedClients() == 0) return;
    String output = padJson(pad, held);
    if (client < 0) sockets.broadcastTXT(output);
    else sockets.sendTXT(uint8_t(client), output);
}
void sendPad(int client = -1) {
    ti60::Pad pad;
    unsigned held;
    { ControlLock lock; pad = control.pad; held = control.held; }
    sendPad(pad, held, client);
}
String telemetryJson(const String &line) {
    JsonDocument doc; doc["type"] = "telemetry"; doc["line"] = line;
    String output; serializeJson(doc, output); return output;
}
void sendState(int client = -1) {
    if (client < 0 && sockets.connectedClients() == 0) return;
    String output;
    { ControlLock lock; output = stateJson(); }
    if (client < 0) sockets.broadcastTXT(output);
    else sockets.sendTXT(uint8_t(client), output);
}
void errorTo(uint8_t client, const char *message) {
    JsonDocument doc; doc["type"] = "error"; doc["message"] = message;
    String output; serializeJson(doc, output); sockets.sendTXT(client, output);
}
String commandReplyJson(unsigned id, const char *result) {
    String line = "SP "; line += id; line += ' '; line += result;
    return telemetryJson(line);
}
void commandReply(int client, unsigned id, const char *result) {
    if (client < 0) return;
    String output = commandReplyJson(id, result); sockets.sendTXT(uint8_t(client), output);
}
void queueTo(int client, const String &output) {
    // UART reading pauses when the bounded queue fills. Input processing and
    // release timers continue; a slow browser never makes this task wait.
    const bool queued = outbox.push(client, output.c_str());
    configASSERT(queued);
}
void queueCommandReply(int client, unsigned id, const char *result) {
    if (client >= 0) queueTo(client, commandReplyJson(id, result));
}
void onWebSocket(uint8_t client, WStype_t type, uint8_t *payload, size_t length) {
    if (type == WStype_CONNECTED) {
        String telemetry;
        {
            ControlLock lock;
            outbox.connect(client);
            control.synchronize();
            telemetry = lastTelemetry;
        }
        sendState(client);
        sendPad(client);
        if (telemetry.length()) { String output = telemetryJson(telemetry); sockets.sendTXT(client, output); }
    } else if (type == WStype_DISCONNECTED) {
        ControlLock lock;
        outbox.disconnect(client);
        commands.disconnect(client);
        control.disconnect(client);
    } else if (type == WStype_BIN && length >= 2 && payload[1] == 0x58) {
        ti60::CommandRouter::Result result;
        { ControlLock lock; result = commands.submit(control, client, payload, length, millis()); }
        if (result == ti60::CommandRouter::Result::Invalid) errorTo(client, "参数或控制包无效");
        else if (result == ti60::CommandRouter::Result::Busy)
            commandReply(client, unsigned(payload[2]) | unsigned(payload[3]) << 8, "ERR 另一条指令正在等待板端确认，请稍后重试。");
        else sendState();
    } else if (type == WStype_BIN) {
        bool accepted;
        { ControlLock lock; accepted = control.accept(payload, length); }
        if (!accepted) { errorTo(client, "参数或控制包无效"); return; }
        sendState();
    } else if (type == WStype_TEXT) {
        if (length > 128) { errorTo(client, "指令过长"); return; }
        JsonDocument doc;
        if (deserializeJson(doc, payload, length)) { errorTo(client, "指令格式无效"); return; }
        const char *command = doc["command"] | "";
        if (strcmp(command, "input") == 0 && doc["held"].is<unsigned>() && doc["events"].is<unsigned>() && doc["takeover"].is<bool>()) {
            bool accepted;
            { ControlLock lock; accepted = control.webInput(client, doc["held"].as<unsigned>(), doc["events"].as<unsigned>(), doc["takeover"].as<bool>(), millis()); }
            if (!accepted)
                errorTo(client, "游戏输入或模式无效");
            return;
        }
        else if (strcmp(command, "stop") == 0) { ControlLock lock; control.stop(); }
        else if (strcmp(command, "deadzone") == 0 && doc["value"].is<unsigned>() &&
            doc["value"].as<unsigned>() >= 10 && doc["value"].as<unsigned>() <= 50)
            { ControlLock lock; control.setDeadzone(doc["value"].as<unsigned>()); }
        else { errorTo(client, "未知指令或数值无效"); return; }
        sendState();
    }
    // Only the controlling page's disconnect releases web input; BLE remains independent.
}
void receiveUart() {
    unsigned budget = 512;
    while (budget-- && !outbox.full() && fpga.available()) {
        const uint8_t byte = uint8_t(fpga.read());
        const char ch = char(byte);
        if (ch == '\n') {
            if (!uartLineOverflow && uartLine.length()) {
                uartLine.trim(); lastUartAt = millis();
                if (uartLine == "APP 0" || uartLine == "APP 1") control.confirmed = uartLine[4] - '0';
                // 开机行之前可能夹带重新配置时的杂散字节，按行内包含匹配；该行仍转发给网页。
                if (uartLine.indexOf("CONTROLLER_READY") >= 0) control.boardRestarted();
                if (uartLine.startsWith("BLT ")) lastTelemetry = uartLine;
                if (uartLine.startsWith("HAP ")) {
                    uint8_t events;
                    if (ti60::parseFeedback(uartLine.c_str(), events) &&
                            (!events || (control.mode==1 && control.confirmed==1 && control.inputOwner==-1)))
                        xboxFeedback(events);
                } else if (uartLine.startsWith("SP ")) {
                    ti60::CommandRouter::Destination destination;
                    const char *result;
                    if (commands.reply(uartLine.c_str(), destination, result)) queueCommandReply(destination.client, destination.id, result);
                } else {
                    queueTo(-1, telemetryJson(uartLine));
                }
            }
            uartLine = ""; uartLineOverflow = false;
        } else if (byte >= 0x20 && byte <= 0x7e && !uartLineOverflow) {
            // 板端只输出可打印 ASCII；丢弃断开电平产生的 0 字节等噪声，避免截断后续匹配。
            if (uartLine.length() < 1024) uartLine += ch;
            else { uartLine = ""; uartLineOverflow = true; }
        }
    }
}
void portalRedirect() {
    http.sendHeader("Location", "http://192.168.4.1/", true);
    http.sendHeader("Cache-Control", "no-store");
    http.send(302, "text/plain", "Open the Ti60 controller");
}
void serveRequest() {
    const String host = http.hostHeader();
    if (host != "192.168.4.1" && host != "192.168.4.1:80") { portalRedirect(); return; }
    const String path = http.uri() == "/" ? "/index.html" : http.uri();
    for (const auto &asset : webAssets) {
        if (path != asset.uri) continue;
        // Store the body, but revalidate on every load so firmware updates never
        // leave an old script or stylesheet paired with a new page.
        http.sendHeader("Cache-Control", "no-cache");
        http.sendHeader("ETag", asset.etag);
        if (ti60::etagMatches(http.header("If-None-Match").c_str(), asset.etag)) {
            http.send(304, asset.type, "");
            return;
        }
        if (asset.gzip) http.sendHeader("Content-Encoding", "gzip");
        http.send_P(200, asset.type, reinterpret_cast<const char *>(asset.data), asset.size);
        return;
    }
    portalRedirect();
}
void controlStep() {
    receiveUart();
    ti60::CommandRouter::Destination expired;
    if (!outbox.full() && commands.expire(millis(), expired))
        queueCommandReply(expired.client, expired.id, "ERR 未收到板端确认，执行结果未知，请先查询状态。");
    ti60::Pad pad;
    if (xboxTakeOverflow()) {
        control.stop();
        while (xboxRead(pad)) {}
        control.sample(ti60::Pad{});
        Serial.println("BLE input queue overflow; input released. New input resumes control.");
    }
    while (xboxRead(pad)) control.sample(pad);
    if (control.pad.connected) control.sample(control.pad);
    const uint32_t now = millis();
    control.tick(now);
    // 停止控制、切换应用或网页接管时，立即取消手柄正在播放的反馈。
    static bool feedbackAllowed=false;
    const bool allowFeedback=control.mode==1 && control.confirmed==1 && control.inputOwner==-1;
    if (feedbackAllowed && !allowFeedback) xboxFeedback(0);
    feedbackAllowed=allowFeedback;
}
void controlTask(void *) {
    for (;;) {
        { ControlLock lock; controlStep(); }
        delay(1);
    }
}
void deliverOutbox() {
    ti60::NetworkOutbox::Message message;
    for (unsigned n = 0; n < ti60::NetworkOutbox::kCapacity; ++n) {
        bool recipients[ti60::NetworkOutbox::kClients];
        {
            ControlLock lock;
            if (!outbox.pop(message)) return;
            for (unsigned i = 0; i < ti60::NetworkOutbox::kClients; ++i)
                recipients[i] = outbox.current(message, i);
        }
        for (unsigned i = 0; i < ti60::NetworkOutbox::kClients; ++i)
            if (recipients[i]) sockets.sendTXT(i, message.text.c_str(), message.text.size());
    }
}
void socketStep() {
    deliverOutbox();
    sockets.loop();
    const uint32_t now = millis();
    static uint32_t stateSentAt = 0, padCheckedAt = 0;
    static ti60::Pad lastPad;
    static unsigned lastHeld = 0;
    if (now - padCheckedAt >= 20) {
        padCheckedAt = now;
        ti60::Pad p;
        unsigned held;
        { ControlLock lock; p = control.pad; held = control.held; }
        if (p.connected != lastPad.connected || p.buttons != lastPad.buttons ||
            p.x != lastPad.x || p.y != lastPad.y || p.rx != lastPad.rx || p.ry != lastPad.ry ||
            p.lt != lastPad.lt || p.rt != lastPad.rt ||
            held != lastHeld) {
            sendPad(p, held, -1); lastPad = p; lastHeld = held;
        }
    }
    if (now - stateSentAt >= 100) { stateSentAt = now; sendState(); }
}
void socketTask(void *) {
    for (;;) { socketStep(); delay(1); }
}
int selectApChannel() {
    if (TI60_AP_CHANNEL) return TI60_AP_CHANNEL;
    if (!WiFi.mode(WIFI_STA)) return -1;
    // Scan before starting BLE or the AP; never interrupt active clients.
    const int count = WiFi.scanNetworks(false, true, false, 120);
    if (count < 0) { Serial.println("Wi-Fi channel scan failed"); return -1; }
    ti60::WifiChannels channels;
    for (int i = 0; i < count; ++i) channels.observe(WiFi.channel(i), WiFi.RSSI(i));
    const int selected = channels.best();
    WiFi.scanDelete();
    Serial.printf("Wi-Fi startup scan: networks=%d selected_channel=%d\n", count, selected);
    return selected;
}
} // namespace

void setup() {
    Serial.begin(115200);
    fpga.setRxBufferSize(4096);
    fpga.begin(kUartBaud, SERIAL_8N1, TI60_UART_RX, TI60_UART_TX);
    uartLine.reserve(1024);
    const int channel = selectApChannel();
    if (channel < 0 || !WiFi.mode(WIFI_AP) ||
        !WiFi.softAPConfig(apAddress, apAddress, IPAddress(255, 255, 255, 0)) ||
        !WiFi.softAP(TI60_AP_SSID, nullptr, channel, false, kMaxWifiClients) ||
        esp_wifi_set_bandwidth(WIFI_IF_AP, WIFI_BW_HT20) != ESP_OK) {
        Serial.println("Cannot start Wi-Fi hotspot with 20 MHz bandwidth");
        return;
    }
    controlMutex = xSemaphoreCreateMutex();
    configASSERT(controlMutex);
    dns.setErrorReplyCode(DNSReplyCode::NoError);
    dns.start(53, "*", apAddress);
    // All OS connectivity probes (Android/iOS/Windows) reach this redirect as well.
    const char *headers[] = {"If-None-Match"};
    http.collectHeaders(headers, 1);
    http.onNotFound(serveRequest);
    http.begin();
    sockets.begin(); sockets.onEvent(onWebSocket);
    xboxBegin();
    control.synchronize();
    const BaseType_t controlStarted = xTaskCreatePinnedToCore(controlTask, "control", 8192, nullptr, 2, nullptr, ARDUINO_RUNNING_CORE);
    configASSERT(controlStarted == pdPASS);
    const BaseType_t socketsStarted = xTaskCreatePinnedToCore(socketTask, "websocket", 8192, nullptr, 1, nullptr, ARDUINO_RUNNING_CORE);
    configASSERT(socketsStarted == pdPASS);
    ready = true;
    Serial.printf("Ti60 controller: http://192.168.4.1/ SSID=%s channel=%d bandwidth=20MHz\n", TI60_AP_SSID, channel);
    Serial.printf("FPGA UART: TX GPIO%d, RX GPIO%d, %u 8N1\n", TI60_UART_TX, TI60_UART_RX, kUartBaud);
}
void loop() {
    if (!ready) { delay(1000); return; }
    dns.processNextRequest();
    http.handleClient();
    delay(1);
}
