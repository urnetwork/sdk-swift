// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "URnetworkSdk",
    platforms: [.iOS(.v16), .macOS("13.5")],
    products: [.library(name: "URnetworkSdk", targets: ["URnetworkSdk", "URnetworkSdkSupport"])],
    targets: [
        .binaryTarget(name: "URnetworkSdk", url: "https://github.com/urnetwork/build/releases/download/v2026.12.30-1138333630/URnetworkSdk-2026.12.30-1138333630.xcframework.zip", checksum: "f956e7ee4397c7458464584debcc50c016a984986fc1a44a474eea2ba7f91f1e"),
        .target(name: "URnetworkSdkSupport", path: ".", sources: ["URnetworkSdkSupport.swift"], linkerSettings: [.linkedLibrary("resolv")])
    ]
)
