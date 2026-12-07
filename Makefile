.PHONY: generate iOS iOSRun

LIBTORRENT = Submodules/LibTorrent-Swift
LIBTORRENT_PROJECT = $(LIBTORRENT)/libtorrent-build/libtorrent.xcodeproj
DEPLOYMENT_TARGET := $(shell sed -n 's/^ *iOS: "\(.*\)"/\1/p' project.yml)

SIM ?= iPhone Duo
BUNDLE_ID ?= com.ssig33.iTorrent

$(LIBTORRENT_PROJECT):
	cmake $(LIBTORRENT)/Thirdparty/libtorrent \
		-B$(LIBTORRENT)/libtorrent-build \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_CXX_STANDARD=17 \
		-G Xcode \
		-DCMAKE_XCODE_ATTRIBUTE_IPHONEOS_DEPLOYMENT_TARGET=$(DEPLOYMENT_TARGET) \
		-DCMAKE_OSX_DEPLOYMENT_TARGET=$(DEPLOYMENT_TARGET) \
		-DCMAKE_CXX_FLAGS="-DTORRENT_HAVE_MMAP=0 -DNDEBUG" \
		-Ddeprecated-functions=OFF \
		-Dwebtorrent=OFF \
		-DBUILD_SHARED_LIBS=OFF \
		-DCMAKE_XCODE_ATTRIBUTE_ARCHS="\$$(ARCHS_STANDARD)" \
		-DCMAKE_XCODE_ATTRIBUTE_SUPPORTED_PLATFORMS="macosx iphonesimulator iphoneos"

generate: $(LIBTORRENT_PROJECT)
	xcodegen generate

iOS: generate
	xcodebuild -scheme iTorrent -destination 'platform=iOS Simulator,name=$(SIM)' -derivedDataPath build -skipMacroValidation build

iOSRun: iOS
	xcrun simctl boot '$(SIM)' || true
	xcrun simctl install '$(SIM)' build/Build/Products/RelWithDebInfo-iphonesimulator/iTorrent.app
	xcrun simctl launch '$(SIM)' $(BUNDLE_ID)
