#include "map_internal.h"

#include <huxerui/android/platform_registry.h>

namespace huxerui::amap {

bool IsSupported() noexcept {
  return true;
}

void Install(ApplicationContext& context) {
  context.RegisterPlatformView<detail::MapProperties>(
      detail::map_type,
      android::JavaPlatformViewFactory<detail::MapProperties>{
          .class_name = "org.huxerui.lib.amap.AMapFactory",
      });
}

} // namespace huxerui::amap
