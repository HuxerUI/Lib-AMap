# Supply directories containing the extracted device/simulator .framework slices.
# These directories must also contain each SDK's dependent frameworks.
set(HUXERUI_AMAP_IOS_FRAMEWORK_DIRS "" CACHE STRING "Semicolon-separated map SDK framework directories")
set(HUXERUI_AMAP_IOS_EXTRA_LIBRARIES "" CACHE STRING "Additional vendor static libraries")
target_compile_options(huxerui_amap PRIVATE "$<$<COMPILE_LANGUAGE:OBJCXX>:-fobjc-arc>")
set_target_properties(huxerui_amap PROPERTIES OBJCXX_STANDARD 20 OBJCXX_STANDARD_REQUIRED ON)
target_link_libraries(huxerui_amap PRIVATE
    "-framework UIKit" "-framework CoreLocation" "-framework QuartzCore"
    "-framework SystemConfiguration" "-framework CoreTelephony" "-framework Security"
    "-framework CoreGraphics" "-framework CoreText" "-framework AVFAudio" "-framework OpenGLES" "-framework Metal" "-framework MetalKit"
    "-framework GLKit" "-framework CoreMotion" "-framework Accelerate" z sqlite3)
target_link_options(huxerui_amap PUBLIC "LINKER:-ObjC")
if(HUXERUI_AMAP_IOS_EXTRA_LIBRARIES)
    target_link_libraries(huxerui_amap PRIVATE ${HUXERUI_AMAP_IOS_EXTRA_LIBRARIES})
endif()
foreach(_dir IN LISTS HUXERUI_AMAP_IOS_FRAMEWORK_DIRS)
    target_compile_options(huxerui_amap PRIVATE "-F${_dir}")
    target_link_options(huxerui_amap PUBLIC "SHELL:-F\"${_dir}\"")
endforeach()
foreach(_framework IN ITEMS MAMapKit AMapFoundationKit)
    find_library(_amap_${_framework} NAMES ${_framework} PATHS ${HUXERUI_AMAP_IOS_FRAMEWORK_DIRS} REQUIRED)
    target_link_libraries(huxerui_amap PRIVATE "${_amap_${_framework}}")
endforeach()
