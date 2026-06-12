// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "XTDesignSystem",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "XTDesignSystem",
            targets: ["XTDesignSystem"]
        ),
    ],
    targets: [
        .target(
            name: "XTDesignSystem",
            resources: [
                .process("Resources/XTColors.xcassets"),
            ]
        ),
    ]
)
