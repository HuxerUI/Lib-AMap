cmake_minimum_required(VERSION 3.20)

if (CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    project(amap_tests LANGUAGES CXX)
    enable_testing()
endif ()

add_executable(amap_model_tests model_tests.cpp)
add_test(NAME amap.model COMMAND amap_model_tests)

if (NOT TARGET HuxerUI::AMap)
    target_sources(amap_model_tests PRIVATE ../src/types.cpp)
    target_include_directories(amap_model_tests PRIVATE ../include)
    target_compile_features(amap_model_tests PRIVATE cxx_std_20)
    return()
endif ()

target_link_libraries(amap_model_tests PRIVATE HuxerUI::AMap)

add_executable(amap_payload_tests payload_tests.cpp)
target_include_directories(amap_payload_tests PRIVATE ../src)
target_link_libraries(amap_payload_tests PRIVATE HuxerUI::AMap)
add_test(NAME amap.payload COMMAND amap_payload_tests)
