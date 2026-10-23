#include "http_cache.h"
#include "network_outbox.h"
#include "wifi_channel.h"
#include <cassert>
#include <iostream>

int main() {
    const char *etag = "\"firmware-resource\"";
    assert(!ti60::etagMatches("", etag));
    assert(ti60::etagMatches(etag, etag));
    assert(ti60::etagMatches("W/\"firmware-resource\"", etag));
    assert(ti60::etagMatches("\"old\", W/\"firmware-resource\" \t", etag));
    assert(ti60::etagMatches(" * ", etag));
    assert(!ti60::etagMatches("\"old\"", etag));
    assert(!ti60::etagMatches("\"firmware-resource\"suffix", etag));
    assert(!ti60::etagMatches("\"broken", etag));
    assert(!ti60::etagMatches("\"unrelated,*\"", etag));

    ti60::WifiChannels empty;
    assert(empty.best() == 1);
    ti60::WifiChannels crowded;
    crowded.observe(1, -35); crowded.observe(6, -45);
    assert(crowded.best() == 11);
    ti60::WifiChannels adjacent;
    adjacent.observe(2, -30); adjacent.observe(10, -30);
    assert(adjacent.best() == 6);
    ti60::WifiChannels power;
    for (unsigned i = 0; i < 20; ++i) power.observe(1, -90);
    power.observe(6, -40); power.observe(11, -30);
    assert(power.best() == 1); // Many weak APs need not outweigh one strong AP.

    ti60::NetworkOutbox queue;
    ti60::NetworkOutbox::Message message;
    assert(queue.push(-1, "nobody connected"));
    assert(!queue.pop(message));
    queue.connect(0); queue.connect(1);
    for (unsigned i = 0; i < queue.kCapacity; ++i)
        assert(queue.push(-1, std::to_string(i).c_str()));
    assert(queue.full() && !queue.push(0, "must not overwrite"));
    for (unsigned i = 0; i < queue.kCapacity; ++i) {
        assert(queue.pop(message) && message.text == std::to_string(i));
        assert(queue.current(message, 0) && queue.current(message, 1));
    }
    assert(!queue.pop(message));
    assert(queue.push(0, "old command reply"));
    queue.disconnect(0); queue.connect(0);
    assert(queue.pop(message));
    assert(!queue.current(message, 0) && !queue.current(message, 1));
    assert(queue.push(-1, "broadcast before third page connects"));
    queue.connect(2);
    assert(queue.pop(message));
    assert(queue.current(message, 0) && queue.current(message, 1));
    assert(!queue.current(message, 2));
    assert(queue.push(2, "current command reply"));
    assert(queue.pop(message) && queue.current(message, 2));
    assert(!queue.current(message, 0));
    std::cout << "PASS cache validators, channel interference selection, bounded FIFO and reconnect reply isolation\n";
}
