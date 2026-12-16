// swift-tools-version:6.0

// An Objective-C command line program using the ExponentialClientObjC product: `swift run ExponentialObjCExample`.

import PackageDescription

let package = Package(
    name: "ExponentialObjCExample",
    platforms: [
        .macOS(.v10_15),
    ],
    dependencies: [
        // The clone of this repository two levels up (SwiftPM names it after its directory).
        .package(path: "../.."),
    ],
    targets: [
        .executableTarget(
            name: "ExponentialObjCExample",
            dependencies: [.product(name: "ExponentialClientObjC", package: "exponentialcms-client-swift")]
        ),
    ]
)
