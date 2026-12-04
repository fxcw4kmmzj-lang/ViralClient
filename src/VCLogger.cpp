
#include "VCLogger.hpp"
#include <os/log.h>

namespace Viral {

static os_log_t logger =
    os_log_create("com.viral.client", "Runtime");

void Logger::info(const std::string& message) {
    os_log_info(
        logger,
        "%{public}s",
        message.c_str()
    );
}

void Logger::warning(const std::string& message) {
    os_log_error(
        logger,
        "%{public}s",
        message.c_str()
    );
}

void Logger::error(const std::string& message) {
    os_log_fault(
        logger,
        "%{public}s",
        message.c_str()
    );
}

}
