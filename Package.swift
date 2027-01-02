// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iso-9075-2",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ISO 9075-2", targets: ["ISO 9075-2"]),
        .library(name: "ISO 9075-2 Test Support", targets: ["ISO 9075-2 Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iso-9075", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
    ],
    targets: [
        .target(
            name: "ISO 9075-2",
            dependencies: [
                .product(name: "ISO 9075", package: "iso-9075"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Time", package: "time"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "Ordinal", package: "ordinal"),
            ]
        ),
        .target(
            name: "ISO 9075-2 Test Support",
            dependencies: [.target(name: "ISO 9075-2"), .product(name: "Ordinal", package: "ordinal")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "ISO 9075-2 Tests",
            dependencies: [
                .target(name: "ISO 9075-2 Test Support"),
                .target(name: "ISO 9075-2"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "Time", package: "time"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
