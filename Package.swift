// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "oci-image",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "OCI Image", targets: ["OCI Image"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/oci-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "OCI Image",
            dependencies: [.product(name: "OCI", package: "oci-publications")]
        ),
        .testTarget(
            name: "OCI Image Tests",
            dependencies: [.target(name: "OCI Image")]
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
