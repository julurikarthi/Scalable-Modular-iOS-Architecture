// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "PLPFeature",
    products: [
        .library(
            name: "PLPFeature",
            targets: ["PLPFeature"]
        ),
    ],
    dependencies: [
        .package(path: "../Plugin"),
        .package(path: "../Container")
    ],
    targets: [
        .target(
            name: "PLPFeature",
            dependencies: [
                "Plugin",
                "Container"
            ]
        ),
        .testTarget(
            name: "PLPFeatureTests",
            dependencies: ["PLPFeature"]
        ),
    ]
)
