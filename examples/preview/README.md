# AMap Preview

[简体中文](README.zh-CN.md)

Try the AMap camera, map layers, gestures, overlays, and events. Set `HUXERUI_HOME` and run the commands below from this directory. Register keys for `org.huxerui.lib.amap.preview` and the signing identity you use.

## Language

The preview starts in English each time. Select **简体中文** in the upper right to switch to Simplified Chinese, then **English** to switch back. The controls, sample markers, and status messages follow this setting. The map SDK controls place names on the base map and its own diagnostic messages.

## Android

Set `AMAP_ANDROID_API_KEY` in your environment or add `amap.apiKey=YOUR_AMAP_ANDROID_KEY` to `platform/android/local.properties`. Git ignores that file. The environment variable takes precedence.

```sh
huxerui build android --abi arm64-v8a
huxerui run android --abi arm64-v8a
```

## iOS

On macOS, copy `platform/ios/Config/Local.xcconfig.example` to `Local.xcconfig` in the same directory. Set the development team, `HUXERUI_HOME`, and `AMAP_IOS_API_KEY`. Point `HUXERUI_AMAP_IOS_FRAMEWORK_DIRS` to the frameworks for the target architecture and `HUXERUI_AMAP_IOS_RESOURCE_DIRS` to the directory containing `AMap.bundle`. Set `HUXERUI_AMAP_IOS_EXTRA_LIBRARIES` if the SDK needs additional static libraries.

```sh
huxerui build ios
huxerui run ios
```

## Desktop preview

Run `huxerui run windows`, `huxerui run macos`, or `huxerui run linux`. The desktop preview shows the toolbar and a platform notice.

## Device checks

- Confirm that the map stays unmounted until the user consents. Then check Tiananmen's `GCJ-02` coordinates, zoom, satellite mode, live traffic, markers, and polylines.
- Pan the map and toggle traffic and overlays. The camera should stay in place. Taps, long presses, and marker taps should update the status line.
- Unmount and remount the map. Background and resume the app. Check rendering, callbacks, and resource release. Withdrawing consent should unmount the map.
- Confirm that a missing key produces a configuration error. Check the SDK logs and the rendered map to verify authentication.
