// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "URnetworkSdk",
    platforms: [.iOS(.v16), .macOS("13.5")],
    products: [.library(name: "URnetworkSdk", targets: ["URnetworkSdk", "URnetworkSdkSupport"])],
    targets: [
        .binaryTarget(name: "URnetworkSdk", url: "https://github.com/urnetwork/build/releases/download/v2026.12.22-1131888770/URnetworkSdk-2026.12.22-1131888770.xcframework.zip", checksum: "40b1a8dcee3d7a5001b936cbbb9fdcbad0c034edaf43e21da71ba20700f0b3de"),
        .target(name: "URnetworkSdkSupport", path: ".", sources: ["URnetworkSdkSupport.swift"], linkerSettings: [.linkedLibrary("resolv")])
    ]
)
