#include "xbox_ble.h"
#include "haptics.h"
#include <Arduino.h>
#include <NimBLEDevice.h>
#include <XboxControllerNotificationParser.h>
#include <atomic>

namespace {
QueueHandle_t reports, addresses, feedbacks;
std::atomic<bool> overflow{false};
std::atomic<bool> firstInputLogged{false};
std::atomic<bool> feedbackReady{false};
std::atomic<uint32_t> connectionGeneration{0};
struct Feedback { uint8_t events; uint32_t queuedAt, generation; };
// Queue the native address unchanged: ble_addr_t already uses NimBLE's byte order.
using Target = ble_addr_t;

void push(const ti60::Pad &pad) {
    if (xQueueSend(reports, &pad, 0) != pdTRUE) overflow.store(true);
}
void onInput(NimBLERemoteCharacteristic *, uint8_t *data, size_t size, bool) {
    XboxControllerNotificationParser input;
    if (input.update(data, size) != 0) return;
    ti60::Pad p;
    p.connected = true;
    const bool buttons[] = {input.btnA, input.btnB, input.btnX, input.btnY, input.btnLB, input.btnRB,
        input.trigLT > 512, input.trigRT > 512, input.btnSelect, input.btnStart, input.btnLS, input.btnRS,
        input.btnDirUp, input.btnDirDown, input.btnDirLeft, input.btnDirRight, input.btnXbox, input.btnShare};
    for (unsigned i = 0; i < sizeof(buttons) / sizeof(buttons[0]); ++i) if (buttons[i]) p.buttons |= 1u << i;
    p.x = (int(input.joyLHori) - 32768) / 32768.0f;
    p.y = (int(input.joyLVert) - 32768) / 32768.0f;
    p.rx = (int(input.joyRHori) - 32768) / 32768.0f;
    p.ry = (int(input.joyRVert) - 32768) / 32768.0f;
    p.lt = input.trigLT; p.rt = input.trigRT;
    if (!firstInputLogged.exchange(true))
        Serial.printf("Xbox input received: length=%u buttons=0x%05x\n", unsigned(size), unsigned(p.buttons));
    push(p);
}
class ClientCallbacks : public NimBLEClientCallbacks {
    void onConnect(NimBLEClient *) override {
        firstInputLogged.store(false);
        Serial.println("Xbox BLE link established");
    }
    void onDisconnect(NimBLEClient *, int reason) override {
        feedbackReady.store(false);
        connectionGeneration.fetch_add(1);
        Serial.printf("Xbox disconnected: %d\n", reason);
        push(ti60::Pad{});
    }
    void onAuthenticationComplete(NimBLEConnInfo &info) override {
        Serial.printf("Xbox authentication: encrypted=%u bonded=%u\n", info.isEncrypted(), info.isBonded());
        if (!info.isEncrypted()) NimBLEDevice::getClientByHandle(info.getConnHandle())->disconnect();
    }
} clientCallbacks;
class ScanCallbacks : public NimBLEScanCallbacks {
    void onResult(const NimBLEAdvertisedDevice *device) override {
        const std::string m = device->getManufacturerData();
        const bool microsoft = m.size() >= 2 && uint8_t(m[0]) == 0x06 && uint8_t(m[1]) == 0;
        if (!microsoft || device->getAppearance() != 964 ||
                !device->isAdvertisingService(NimBLEUUID(uint16_t(0x1812)))) return;
        const std::string manufacturer = NimBLEUtils::dataToHexString(
            reinterpret_cast<const uint8_t *>(m.data()), m.size());
        Serial.printf("Xbox advertisement: flags=0x%02x manufacturer=%s rssi=%d\n",
            device->getAdvFlags(), manufacturer.c_str(), device->getRSSI());
        const auto address = device->getAddress();
        const Target t = *address.getBase();
        // Stop before waking the connection task, so it cannot begin another scan
        // while this callback is still deciding which scan to stop.
        NimBLEDevice::getScan()->stop();
        xQueueSend(addresses, &t, 0);
    }
} scanCallbacks;

bool subscribe(NimBLEClient *client, NimBLERemoteCharacteristic *&output) {
    output=nullptr;
    // Capture the identity before authentication: failure may disconnect and
    // remove the connection information. Bond storage uses address type 0/1.
    ble_addr_t identity = *client->getPeerAddress().getBase();
    if (identity.type == BLE_ADDR_PUBLIC_ID) identity.type = BLE_ADDR_PUBLIC;
    else if (identity.type == BLE_ADDR_RANDOM_ID) identity.type = BLE_ADDR_RANDOM;
    const NimBLEAddress bondAddress(identity);
    const bool bonded = NimBLEDevice::isBonded(bondAddress);
    Serial.println("Xbox starting authentication");
    if (!client->secureConnection()) {
        Serial.printf("Xbox authentication failed: %d (%s)\n", client->getLastError(),
            NimBLEUtils::returnCodeToString(client->getLastError()));
        // A failed secure session must not reuse the same saved credentials
        // indefinitely. Invalidate only this peer, then the normal scan loop
        // establishes a new pairing. Link/discovery failures do not erase bonds.
        if (bonded) {
            const bool removed = NimBLEDevice::deleteBond(bondAddress);
            Serial.printf("Xbox authentication failed with saved bond: removed=%u\n", removed);
        }
        return false;
    }
    Serial.println("Xbox discovering HID service");
    auto *hid = client->getService(NimBLEUUID(uint16_t(0x1812)));
    if (!hid) { Serial.printf("Xbox HID service discovery failed: %d\n", client->getLastError()); return false; }
    bool subscribed = false;
    for (auto *characteristic : hid->getCharacteristics(true)) {
        if (!characteristic->getUUID().equals(NimBLEUUID(uint16_t(0x2a4d)))) continue;
        auto *reference = characteristic->getDescriptor(NimBLEUUID(uint16_t(0x2908)));
        if (!reference) continue;
        const auto value = reference->readValue();
        Serial.printf("Xbox report reference: length=%u id=%u type=%u\n", unsigned(value.size()),
            value.size() > 0 ? value[0] : 0, value.size() > 1 ? value[1] : 0);
        if (value.size()!=2) continue;
        // 依据 Report Reference 区分输入与震动输出，不向其他可写特征发送震动。
        if (value[0]==3 && value[1]==2 &&
                (characteristic->canWrite() || characteristic->canWriteNoResponse())) output=characteristic;
        if (value[0]!=1 || value[1]!=1 || !characteristic->canNotify()) continue;
        if (characteristic->canRead()) characteristic->readValue();
        subscribed = characteristic->subscribe(true, onInput);
        Serial.printf("Xbox input subscription: success=%u error=%d\n", subscribed, client->getLastError());
    }
    return subscribed;
}
void task(void *) {
    NimBLEDevice::init("Ti60-Xbox");
    NimBLEDevice::setSecurityAuth(true, false, false);
    NimBLEDevice::setSecurityIOCap(BLE_HS_IO_NO_INPUT_OUTPUT);
    auto *scan = NimBLEDevice::getScan();
    scan->setScanCallbacks(&scanCallbacks, false);
    scan->setActiveScan(true);
    // 未连手柄时扫描持续进行，与 Wi-Fi 共用射频；占空比从 40% 降到 15%，减少网页输入延迟尖峰。
    scan->setInterval(200); scan->setWindow(30);
    // Keep the default results lifetime. With maxResults=0, stop() frees the
    // advertised device inside onResult(), before NimBLE finishes using it.
    // start(..., false, ...) clears the previous scan's results on the next pass.
    auto *client = NimBLEDevice::createClient();
    if (!client) { Serial.println("Cannot create Xbox BLE client"); vTaskDelete(nullptr); return; }
    client->setClientCallbacks(&clientCallbacks, false);
    client->setConnectTimeout(5000);
    client->setConnectionParams(12, 24, 0, 200);
    NimBLERemoteCharacteristic *output=nullptr;
    for (;;) {
        if (client->isConnected()) {
            Feedback feedback;
            if (xQueueReceive(feedbacks, &feedback, pdMS_TO_TICKS(10)) == pdTRUE && output &&
                    feedback.generation==connectionGeneration.load() &&
                    (!feedback.events || uint32_t(millis()-feedback.queuedAt)<100)) {
                const auto report=ti60::rumbleReport(feedback.events);
                if (!output->writeValue(report.bytes, sizeof(report.bytes), !output->canWriteNoResponse()))
                    Serial.printf("Xbox rumble write failed: %d\n", client->getLastError());
                else Serial.printf("Xbox rumble sent: events=%u strong=%u weak=%u duration_ms=%u\n",
                    unsigned(feedback.events), unsigned(report.bytes[3]), unsigned(report.bytes[4]),
                    unsigned(report.bytes[5])*10);
            }
            continue;
        }
        feedbackReady.store(false);
        output=nullptr;
        xQueueReset(feedbacks);
        if (!client->isConnected() && !scan->isScanning()) scan->start(5000, false, true);
        Target target;
        if (xQueueReceive(addresses, &target, pdMS_TO_TICKS(100)) != pdTRUE) continue;
        if (client->isConnected()) continue;
        scan->stop();
        const NimBLEAddress address(target);
        Serial.printf("Connecting Xbox %s address_type=%u\n", address.toString().c_str(), target.type);
        if (!client->connect(address)) {
            Serial.printf("Xbox BLE connection failed: %d (%s)\n", client->getLastError(),
                NimBLEUtils::returnCodeToString(client->getLastError()));
        } else if (!subscribe(client, output)) {
            Serial.println("Xbox authentication/subscription failed");
            client->disconnect();
        } else {
            // 新连接先明确关闭电机，旧连接的反馈不会在重连后补放。
            if (output && client->isConnected()) {
                const auto stop=ti60::rumbleReport(0);
                bool stopped=output->writeValue(stop.bytes, sizeof(stop.bytes), !output->canWriteNoResponse());
                feedbackReady.store(stopped && client->isConnected());
            }
            Serial.printf("Xbox HID subscribed; rumble_ready=%u\n", feedbackReady.load());
        }
    }
}
} // namespace

void xboxBegin() {
    reports = xQueueCreate(64, sizeof(ti60::Pad));
    addresses = xQueueCreate(1, sizeof(Target));
    feedbacks = xQueueCreate(1, sizeof(Feedback));
    configASSERT(reports && addresses && feedbacks);
    configASSERT(xTaskCreate(task, "xbox", 8192, nullptr, 2, nullptr) == pdPASS);
}
bool xboxRead(ti60::Pad &pad) { return xQueueReceive(reports, &pad, 0) == pdTRUE; }
bool xboxTakeOverflow() { return overflow.exchange(false); }
bool xboxFeedback(uint8_t events) {
    const uint32_t generation=connectionGeneration.load();
    if (events>63 || !feedbackReady.load()) return false;
    const Feedback feedback{events, millis(), generation};
    return xQueueOverwrite(feedbacks, &feedback)==pdTRUE;
}
