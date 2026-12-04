
SDK := $(shell xcrun --sdk iphoneos --show-sdk-path)
CXX := xcrun --sdk iphoneos clang++

SOURCES := src/main.mm \
           src/ViralPanel.mm \
           src/VCGameBridge.cpp \
           src/VCLogger.cpp

all:
	mkdir -p build
	$(CXX) -dynamiclib \
		-arch arm64 \
		-isysroot $(SDK) \
		-miphoneos-version-min=14.0 \
		-std=c++17 \
		-fobjc-arc \
		-Iinclude \
		$(SOURCES) \
		-framework Foundation \
		-framework UIKit \
		-framework OSLog \
		-install_name @rpath/ViralClient.dylib \
		-o build/ViralClient.dylib

clean:
	rm -rf build
