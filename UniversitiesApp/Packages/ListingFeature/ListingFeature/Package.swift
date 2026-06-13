// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "ListingFeature",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "ListingFeature",
            targets: ["ListingFeature"]
        )
    ],
    dependencies: [
        .package(path: "../DomainKit/DomainKit"),
        .package(path: "../CommonUI/CommonUI"),
        .package(path: "../NetworkKit/NetworkKit"),
        .package(path: "../PersistenceKit/PersistenceKit")
    ],
    targets: [
        .target(
            name: "ListingFeature",
            dependencies: ["DomainKit", "CommonUI", "NetworkKit", "PersistenceKit"],
            path: "Sources/ListingFeature"
        )
    ]
)
