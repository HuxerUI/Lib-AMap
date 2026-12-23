#if defined(__APPLE__)
#include <TargetConditionals.h>
#endif

#if !defined(__ANDROID__) && !(defined(__APPLE__) && defined(TARGET_OS_IPHONE) && TARGET_OS_IPHONE)

#include <huxerui/amap.h>

namespace huxerui::amap {

bool IsSupported() noexcept {
  return false;
}

void Install(ApplicationContext&) {}

} // namespace huxerui::amap

#endif
