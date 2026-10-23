#pragma once
#include <array>
#include <cstdint>
#include <string>
#include <utility>

namespace ti60 {
// Protected by the controller mutex. Only the WebSocket task uses the sockets;
// the control task never waits for a network write or a free queue slot.
class NetworkOutbox {
public:
    static constexpr unsigned kClients = 5, kCapacity = 8;
    struct Message {
        std::string text;
        std::array<uint32_t, kClients> recipients{};
    };

    void connect(unsigned client) {
        if (++sessions_[client] == 0) ++sessions_[client];
        connected_[client] = true;
    }
    void disconnect(unsigned client) { connected_[client] = false; }
    bool full() const { return count_ == kCapacity; }
    bool push(int client, const char *text) {
        Message message;
        bool recipient = false;
        for (unsigned i = 0; i < kClients; ++i) {
            if (connected_[i] && (client < 0 || client == int(i))) {
                message.recipients[i] = sessions_[i];
                recipient = true;
            }
        }
        if (!recipient) return true;
        if (full()) return false;
        message.text = text;
        messages_[(head_ + count_) % kCapacity] = std::move(message);
        ++count_;
        return true;
    }
    bool pop(Message &message) {
        if (!count_) return false;
        message = std::move(messages_[head_]);
        head_ = (head_ + 1) % kCapacity;
        --count_;
        return true;
    }
    bool current(const Message &message, unsigned client) const {
        return connected_[client] && message.recipients[client] != 0 &&
            message.recipients[client] == sessions_[client];
    }
private:
    std::array<Message, kCapacity> messages_;
    std::array<uint32_t, kClients> sessions_{};
    std::array<bool, kClients> connected_{};
    unsigned head_ = 0, count_ = 0;
};
} // namespace ti60
