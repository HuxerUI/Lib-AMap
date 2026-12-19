#pragma once

#include <huxerui/amap.h>

namespace huxerui::amap::detail {

inline constexpr char map_type[] = "huxerui.amap/MapView";

struct MapProperties {
  MapOptions options;

  static PlatformPayload Encode(const MapProperties& properties);

  bool operator==(const MapProperties&) const = default;
};

} // namespace huxerui::amap::detail
