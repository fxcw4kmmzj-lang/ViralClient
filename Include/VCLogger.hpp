
#pragma once
#include <string>

namespace Viral {
class Logger {
public:
    static void info(const std::string&);
    static void warning(const std::string&);
    static void error(const std::string&);
};
}
