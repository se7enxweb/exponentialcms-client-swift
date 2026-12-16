// swift-tools-version:6.0

// Written by hand since 0.0.2 (listed in .openapi-generator-ignore): the generator made the first version, which had
// only the ExponentialClient target. ExponentialClient stays generated; ExponentialClientObjC is the hand-written
// Objective-C bridge over it for Cocoa code.

import PackageDescription

let package = Package(
    name: "ExponentialClient",
    platforms: [
        .iOS(.v12),
        .macOS(.v10_13),
        .tvOS(.v12),
        .watchOS(.v4),
    ],
    products: [
        // The Swift client, generated from the kernel's contract.
        .library(
            name: "ExponentialClient",
            targets: ["ExponentialClient"]
        ),
        // NSObject classes over the Swift client, for Objective-C (Apple platforms; empty elsewhere).
        .library(
            name: "ExponentialClientObjC",
            targets: ["ExponentialClientObjC"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "ExponentialClient",
            dependencies: [],
            path: "Sources/ExponentialClient"
        ),
        .target(
            name: "ExponentialClientObjC",
            dependencies: ["ExponentialClient"],
            path: "Sources/ExponentialClientObjC"
        ),
        .testTarget(
            name: "ExponentialClientObjCTests",
            dependencies: ["ExponentialClientObjC"],
            path: "Tests/ExponentialClientObjCTests"
        ),
    ],
    swiftLanguageModes: [.v6]
)
