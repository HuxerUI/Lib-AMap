// swift-tools-version: 5.9
import PackageDescription

// HuxerUI's library graph requires an iOS package product for every library with iOS support.
// The actual C++/Objective-C++ SDK adapter is built and linked by CMake.
let package = Package(
    name: "AMap",
    platforms: [.iOS(.v15)],
    products: [.library(name: "AMap", targets: ["AMap"])],
    targets: [.target(name: "AMap")]
)
