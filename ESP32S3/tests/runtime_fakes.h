#pragma once
// Host substitutes for device I/O only. runtime_check.cpp includes the actual
// main.cpp, Control, CommandRouter, ArduinoJson and generated resource table.
#include <atomic>
#include <cassert>
#include <condition_variable>
#include <cstdint>
#include <cstdio>
#include <deque>
#include <functional>
#include <map>
#include <mutex>
#include <string>
#include <vector>

#define PROGMEM
#define SERIAL_8N1 0
#define ARDUINO_RUNNING_CORE 1
#define WEBSOCKETS_SERVER_CLIENT_MAX 5
#define configASSERT(value) assert(value)
inline std::atomic<uint32_t> testNow{100};
inline uint32_t millis() { return testNow.load(); }
inline void delay(unsigned) {}
using BaseType_t = int;
constexpr int pdPASS = 1, portMAX_DELAY = -1;
using SemaphoreHandle_t = std::mutex *;
inline SemaphoreHandle_t xSemaphoreCreateMutex() { return new std::mutex; }
inline void xSemaphoreTake(SemaphoreHandle_t mutex, int) { mutex->lock(); }
inline void xSemaphoreGive(SemaphoreHandle_t mutex) { mutex->unlock(); }
inline std::vector<std::string> createdTasks;
inline int xTaskCreatePinnedToCore(void (*)(void *), const char *name, unsigned, void *, int, void *, int) {
    createdTasks.emplace_back(name); return pdPASS;
}
class String : public std::string {
public:
    using std::string::string;
    using std::string::operator=;
    String(const std::string &s) : std::string(s) {}
    String &operator+=(const char *s) { append(s); return *this; }
    String &operator+=(char c) { push_back(c); return *this; }
    String &operator+=(unsigned n) { append(std::to_string(n)); return *this; }
    bool startsWith(const char *prefix) const { return rfind(prefix, 0) == 0; }
    int indexOf(const char *text) const { const auto at = find(text); return at == npos ? -1 : int(at); }
    void trim() {
        const auto first = find_first_not_of(" \t\r\n");
        if (first == npos) { clear(); return; }
        *this = substr(first, find_last_not_of(" \t\r\n") - first + 1);
    }
    size_t write(uint8_t c) { push_back(char(c)); return 1; }
    size_t write(const uint8_t *data, size_t size) { append(reinterpret_cast<const char *>(data), size); return size; }
};
struct LogSerial {
    void begin(unsigned) {}
    void println(const char *) {}
    template<class... Args> void printf(const char *, Args...) {}
};
inline LogSerial Serial;
class HardwareSerial {
public:
    explicit HardwareSerial(int) {}
    std::deque<char> rx;
    std::vector<std::vector<uint8_t>> tx;
    void setRxBufferSize(unsigned) {}
    void begin(unsigned, int, int, int) {}
    size_t write(const uint8_t *data, size_t size) { tx.emplace_back(data, data + size); return size; }
    bool available() const { return !rx.empty(); }
    char read() { const char c = rx.front(); rx.pop_front(); return c; }
    void inject(const char *s) { while (*s) rx.push_back(*s++); }
};
struct IPAddress { IPAddress(int, int, int, int) {} };
enum DNSReplyCode { NoError };
struct DNSServer {
    void setErrorReplyCode(DNSReplyCode) {}
    void start(unsigned, const char *, IPAddress) {}
    void processNextRequest() {}
};
// The test can pause a real production send call without pausing the controller.
void testNetworkWrite();
struct WebServer {
    explicit WebServer(unsigned) {}
    String host = "192.168.4.1", path = "/";
    std::map<std::string, String> requestHeaders, responseHeaders;
    int code = 0;
    size_t bodyBytes = 0;
    String hostHeader() { return host; }
    String uri() { return path; }
    String header(const char *name) { return requestHeaders[name]; }
    void sendHeader(const char *name, const char *value, bool = false) { responseHeaders[name] = value; }
    void send(int value, const char *, const char *body) { code = value; bodyBytes = std::char_traits<char>::length(body); testNetworkWrite(); }
    void send_P(int value, const char *, const char *, size_t size) { code = value; bodyBytes = size; testNetworkWrite(); }
    void collectHeaders(const char **, unsigned) {}
    void onNotFound(void (*)()) {}
    void begin() {}
    void handleClient() {}
};
enum WStype_t { WStype_CONNECTED, WStype_DISCONNECTED, WStype_BIN, WStype_TEXT };
struct WebSocketsServer {
    explicit WebSocketsServer(unsigned) {}
    void begin() {}
    void onEvent(void (*)(uint8_t, WStype_t, uint8_t *, size_t)) {}
    void loop() {}
    unsigned connectedClients() const { return 1; }
    void broadcastTXT(String &) { testNetworkWrite(); }
    void sendTXT(unsigned, String &) { testNetworkWrite(); }
    void sendTXT(unsigned, const char *, size_t) { testNetworkWrite(); }
};
constexpr int WIFI_STA = 1, WIFI_AP = 2, WIFI_IF_AP = 1, WIFI_BW_HT20 = 20, ESP_OK = 0;
struct WifiFake {
    int modeValue = 0, apChannel = 0;
    bool scanned = false;
    bool mode(int value) { modeValue = value; return true; }
    int scanNetworks(bool, bool, bool, unsigned) { scanned = true; return 2; }
    int channel(unsigned i) { return i ? 6 : 1; }
    int RSSI(unsigned i) { return i ? -45 : -35; }
    void scanDelete() {}
    bool softAPConfig(IPAddress, IPAddress, IPAddress) { return true; }
    bool softAP(const char *, const char *, int channel, bool, unsigned) { apChannel = channel; return true; }
};
inline WifiFake WiFi;
inline int testBandwidth = 0;
inline int esp_wifi_set_bandwidth(int, int bandwidth) { testBandwidth = bandwidth; return ESP_OK; }
