// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DetailsFeature",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "DetailsFeature",
            targets: ["DetailsFeature"]
        )
    ],
    dependencies: [
        .package(path: "../DomainKit/DomainKit"),
        .package(path: "../CommonUI/CommonUI")
    ],
    targets: [
        .target(
            name: "DetailsFeature",
            dependencies: ["DomainKit", "CommonUI"],
            path: "Sources/DetailsFeature"
        )
    ]
)
