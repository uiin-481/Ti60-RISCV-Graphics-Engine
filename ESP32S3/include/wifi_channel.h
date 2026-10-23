#pragma once
#include <array>
#include <cmath>

namespace ti60 {
class WifiChannels {
public:
    void observe(int channel, int rssi) {
        // Estimate overlap of 20 MHz channels spaced 5 MHz apart. Sum received
        // power (not dBm); scans estimate interference, not actual channel load.
        const double power = std::pow(10.0, rssi / 10.0);
        for (unsigned i = 0; i < channels_.size(); ++i) {
            const int distance = std::abs(channel - channels_[i]);
            if (distance < 4) scores_[i] += power * (4 - distance);
        }
    }
    unsigned best() const {
        unsigned best = 0;
        for (unsigned i = 1; i < scores_.size(); ++i)
            if (scores_[i] < scores_[best]) best = i;
        return channels_[best];
    }
private:
    const std::array<int, 3> channels_{{1, 6, 11}};
    std::array<double, 3> scores_{};
};
} // namespace ti60
