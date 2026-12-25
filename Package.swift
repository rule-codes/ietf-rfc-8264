// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-8264",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 8264", targets: ["IETF RFC 8264"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5892", branch: "main"),
        .package(url: "https://github.com/rule-codes/unicode-normalization", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 8264",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 5892", package: "ietf-rfc-5892"),
                .product(name: "Unicode Normalization", package: "unicode-normalization"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 8264 Tests",
            dependencies: [
                .target(name: "IETF RFC 8264"),
                .product(name: "IETF RFC 5892", package: "ietf-rfc-5892"),
                .product(name: "Unicode Normalization", package: "unicode-normalization"),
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
