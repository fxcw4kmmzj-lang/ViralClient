
#pragma once
#include <functional>
#include <vector>
#include <mutex>
#include <cstdint>

namespace Viral {

struct FrameEvent {
    float deltaTime;
    uint64_t frameNumber;
};

struct PlayerEvent {
    uint64_t playerID;
    float x, y, z;
};

class GameBridge {
public:
    using FrameCallback = std::function<void(const FrameEvent&)>;
    using PlayerCallback = std::function<void(const PlayerEvent&)>;

    static GameBridge& instance();

    void onFrame(FrameCallback callback);
    void onPlayerUpdate(PlayerCallback callback);

    void emitFrame(const FrameEvent& event);
    void emitPlayerUpdate(const PlayerEvent& event);

private:
    std::mutex mutex;
    std::vector<FrameCallback> frameCallbacks;
    std::vector<PlayerCallback> playerCallbacks;
};

}
