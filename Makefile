.PHONY: generate iOS iOSRun

LIBTORRENT = Submodules/LibTorrent-Swift
LIBTORRENT_PROJECT = $(LIBTORRENT)/libtorrent-build/libtorrent.xcodeproj

$(LIBTORRENT_PROJECT):
	cmake $(LIBTORRENT)/Thirdparty/libtorrent \
		-B$(LIBTORRENT)/libtorrent-build \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_CXX_STANDARD=17 \
		-G Xcode \
		-DCMAKE_XCODE_ATTRIBUTE_IPHONEOS_DEPLOYMENT_TARGET=15.0 \
		-DCMAKE_OSX_DEPLOYMENT_TARGET=12.0 \
		-DCMAKE_CXX_FLAGS="-DTORRENT_HAVE_MMAP=0 -DNDEBUG" \
		-Ddeprecated-functions=OFF \
		-Dwebtorrent=OFF \
		-DBUILD_SHARED_LIBS=OFF \
		-DCMAKE_XCODE_ATTRIBUTE_ARCHS="\$$(ARCHS_STANDARD)" \
		-DCMAKE_XCODE_ATTRIBUTE_SUPPORTED_PLATFORMS="macosx iphonesimulator iphoneos"

generate: $(LIBTORRENT_PROJECT)
	xcodegen generate

iOS: generate
	xcodebuild -scheme iTorrent -destination 'platform=iOS Simulator,name=iPhone Air' -derivedDataPath build -skipMacroValidation build

iOSRun: iOS
	xcrun simctl boot 'iPhone Air' || true
	xcrun simctl install 'iPhone Air' build/Build/Products/RelWithDebInfo-iphonesimulator/iTorrent.app
	xcrun simctl launch 'iPhone Air' com.ssig33.iTorrent
