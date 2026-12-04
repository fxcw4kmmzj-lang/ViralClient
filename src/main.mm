
#import <Foundation/Foundation.h>
#include "VCConfig.hpp"
#include "VCGameBridge.hpp"
#include "VCLogger.hpp"

static std::atomic<uint64_t> frameCount{0};

extern "C" __attribute__((visibility("default")))
void VCInitialize() {
    static std::once_flag initialized;

    std::call_once(initialized, [] {
        Viral::Logger::info("Viral Client initialized");

        Viral::GameBridge::instance().onFrame(
            [](const Viral::FrameEvent& event) {
                if (!Viral::config.enabled ||
                    !Viral::config.telemetry) return;

                frameCount = event.frameNumber;
            }
        );
    });
}

extern "C" __attribute__((visibility("default")))
uint64_t VCGetFrameCount() {
    return frameCount.load();
}

extern "C" __attribute__((visibility("default")))
void VCSubmitFrame(float deltaTime, uint64_t frame) {
    Viral::GameBridge::instance().emitFrame({deltaTime, frame});
}
