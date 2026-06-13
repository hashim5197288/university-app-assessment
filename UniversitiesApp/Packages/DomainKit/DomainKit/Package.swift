// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "DomainKit",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "DomainKit",
            targets: ["DomainKit"]
        )
    ],
    targets: [
        .target(
            name: "DomainKit"
        )
    ]
)
