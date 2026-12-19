# Lib-AMap

[简体中文](README.zh-CN.md)

Lib-AMap embeds AMap (高德地图) in HuxerUI apps through `PlatformView`. It uses `TextureMapView` on Android and `MAMapView` on iOS. On desktop and Web, `IsSupported()` returns `false` and the view displays a platform notice.

Control the camera, switch between standard and satellite views, show live traffic, configure gestures and the scale bar, and draw markers and polylines. The host app supplies the API key and obtains user consent. Location, place search, and routing are outside the scope of this library.

## Integration

```cmake
huxerui_use_library(my_app
    TARGET HuxerUI::AMap
    URL "https://github.com/HuxerUI/Lib-AMap.git"
    COMMIT "<full-commit-sha>"
)
```

Replace `<full-commit-sha>` with the full commit SHA from this repository. To pin a release instead, replace `COMMIT "<full-commit-sha>"` with `TAG "<release-tag>"`. Specify only one of the two.

Add `huxerui::amap::Install` to the application's `application_hooks`. The hook registers the platform factory. The SDK initializes when the map mounts with consent. Pass the actual consent state to the view and unmount the map if the user withdraws consent.

```cpp
#include <huxerui/huxerui.h>
#include <huxerui/amap.h>

#include <string>

using namespace huxerui;

View LandmarkMap(amap::PrivacyConsent consent, State<std::string> status) {
  if (!consent.Granted()) {
    return Text("Read and accept the AMap privacy policy to load the map.");
  }

  amap::MapOptions options;
  options.privacy = consent;
  options.camera = {{39.90923, 116.39748}, 14};
  options.markers = {{"landmark", options.camera.center, "Tiananmen", "Beijing"}};
  return amap::MapView(options)
      .On<amap::MapEvents::Clicked>([status](const amap::CoordinateEvent& event) {
        status = std::to_string(event.coordinate.latitude) + ", " + std::to_string(event.coordinate.longitude);
      })
      .On<amap::MapEvents::Failed>([status](const amap::MapError& error) {
        status = error.message;
      })
      .With(Frame{.height = 400.0F});
}
```

Pass coordinates in latitude, longitude order. For maps of mainland China, `amap::Coordinate` uses **GCJ-02**. Convert WGS-84 fixes from `Lib-Location` before displaying them on these maps. The same convention applies to markers, polylines, and gesture events. See the [API conventions](docs/interface-conventions.md).

## Android

The preview uses JDK 17, Android API 36, and NDK `29.0.14206865`. The minimum Android API level is 23. The Gradle module in `platform/android` depends on `com.amap.api:3dmap:10.0.600`. Use the `huxeruiAMapVersion` Gradle property to override the version. If you distribute a local AAR, declare the Maven dependency in the host app and keep the consumer rules.

Add the following entry inside `<application>` in the app manifest. Use a key registered for the app's package name and signing certificate.

```xml
<meta-data android:name="com.amap.api.v2.apikey" android:value="YOUR_AMAP_ANDROID_KEY" />
```

The `extractAMapNative` task extracts native libraries from the AMap JAR into `jniLibs`. The preview targets `arm64-v8a`. Check that the SDK ships binaries for your target ABI before switching architectures.

## iOS

The minimum deployment target is iOS 15. Supply `MAMapKit.framework` and `AMapFoundationKit.framework` for the device or simulator architecture. Set `HUXERUI_AMAP_IOS_FRAMEWORK_DIRS` to the framework search directories and `HUXERUI_AMAP_IOS_EXTRA_LIBRARIES` to absolute paths to any additional static libraries. Separate multiple entries with semicolons.

Set `HuxerUIAMapAPIKey` in `Info.plist`. Include `AMap.bundle` and any other required resources in the app. Follow the SDK's instructions for embedding and signing dynamic frameworks. `Package.swift` exposes the Swift package and CMake builds the Objective-C++ adapter. The iOS build and device behavior still need verification on macOS.

## Build and test

Set `HUXERUI_HOME` and run these commands from the library root.

```sh
cmake -S . -B build -DHUXERUI_AMAP_BUILD_TESTS=ON
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
```

Build the Android preview separately from the library root.

```sh
huxerui build android --config debug --abi arm64-v8a -e preview
```

The preview opens in English. Select **简体中文** in the upper right to switch languages.

See [preview setup](examples/preview/README.md) and [validation results](docs/validation.md).

This library uses the MIT license. The SDK and online services are subject to the terms of AMap. See the [Android SDK](https://a.amap.com/lbs/static/unzip/Android_Map_Doc/3D/com/amap/api/maps/MapsInitializer.html) and [iOS SDK](https://a.amap.com/lbs/static/unzip/iOS_Map_Doc/AMap_iOS_API_Doc_3D/interface_m_a_map_view.html).
