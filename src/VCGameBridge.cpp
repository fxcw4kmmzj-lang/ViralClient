
#include "VCGameBridge.hpp"
#include <utility>

namespace Viral {

GameBridge& GameBridge::instance() {
    static GameBridge bridge;
    return bridge;
}

void GameBridge::onFrame(FrameCallback callback) {
    std::lock_guard<std::mutex> lock(mutex);
    frameCallbacks.push_back(std::move(callback));
}

void GameBridge::onPlayerUpdate(PlayerCallback callback) {
    std::lock_guard<std::mutex> lock(mutex);
    playerCallbacks.push_back(std::move(callback));
}

void GameBridge::emitFrame(const FrameEvent& event) {
    std::vector<FrameCallback> callbacks;

    {
        std::lock_guard<std::mutex> lock(mutex);
        callbacks = frameCallbacks;
    }

    for (auto& callback : callbacks) {
        if (callback) callback(event);
    }
}

void GameBridge::emitPlayerUpdate(const PlayerEvent& event) {
    std::vector<PlayerCallback> callbacks;

    {
        std::lock_guard<std::mutex> lock(mutex);
        callbacks = playerCallbacks;
    }

    for (auto& callback : callbacks) {
        if (callback) callback(event);
    }
}

}
