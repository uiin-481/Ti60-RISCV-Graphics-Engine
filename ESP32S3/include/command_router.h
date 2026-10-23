#pragma once
#include "control.h"
#include <cstring>

namespace ti60 {
// One FPGA command slot is shared by every web client. UART IDs belong to the
// bridge; browser IDs identify only that client's request.
class CommandRouter {
public:
    enum class Result { Invalid, Busy, Sent };
    struct Destination { int client = -1; unsigned id = 0; };

    Result submit(Control &control, int client, const uint8_t *data, size_t size, uint32_t now) {
        if (!validCommand(data, size) || control.mode != 1 || control.confirmed != 1) return Result::Invalid;
        if (active_) return Result::Busy;
        Packet packet;
        packet.size = size;
        for (size_t i = 0; i < size; ++i) packet.data[i] = data[i];
        uartId_ = nextId_;
        nextId_ = nextId_ % 65535 + 1;
        packet.data[2] = uint8_t(uartId_); packet.data[3] = uint8_t(uartId_ >> 8);
        packet.data[size-1] = crc8(packet.data, size-1);
        destination_ = {client, unsigned(data[2]) | unsigned(data[3]) << 8};
        sentAt_ = now; active_ = true;
        control.accept(packet.data, packet.size);
        return Result::Sent;
    }

    bool reply(const char *line, Destination &destination, const char *&result) {
        if (std::strncmp(line, "SP ", 3)) return false;
        unsigned id = 0, offset = 3, digits = 0;
        if (line[offset] < '1' || line[offset] > '9') return false;
        while (line[offset] >= '0' && line[offset] <= '9') {
            if (++digits > 5) return false;
            id = id * 10 + unsigned(line[offset++] - '0');
        }
        if (line[offset++] != ' ' || id > 65535) return false;
        const char *status = line + offset;
        if (!((!std::strncmp(status, "OK ", 3) && status[3]) ||
              (!std::strncmp(status, "ERR ", 4) && status[4]))) return false;
        if (!active_ || id != uartId_) return false;
        destination = destination_; result = line + offset; active_ = false;
        return true;
    }

    bool expire(uint32_t now, Destination &destination) {
        if (!active_ || uint32_t(now - sentAt_) < 5000) return false;
        destination = destination_; active_ = false; return true;
    }

    void disconnect(int client) {
        // A disconnected socket number may be reused before the UART reply.
        if (active_ && destination_.client == client) destination_.client = -1;
    }

private:
    bool active_ = false;
    unsigned nextId_ = 1, uartId_ = 0;
    uint32_t sentAt_ = 0;
    Destination destination_;
};
} // namespace ti60
