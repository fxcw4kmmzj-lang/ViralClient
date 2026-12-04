
#pragma once

#include <string>
#include <atomic>
#include <cstdint>

namespace Viral {

struct Config {
    std::atomic<bool> enabled{true};
    std::atomic<bool> logging{true};
    std::atomic<bool> debugPanel{true};
    std::atomic<bool> telemetry{true};

    std::string clientName = "VIRAL CLIENT";
    std::string version = "1.0.0";
};

inline Config config;

}
