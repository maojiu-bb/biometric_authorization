// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "biometric_authorization",
    platforms: [.macOS("10.15")],
    products: [
        .library(name: "biometric-authorization", targets: ["biometric_authorization"])
    ],
    dependencies: [
        // Flutter generates this sibling package in the host app.
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "biometric_authorization",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
