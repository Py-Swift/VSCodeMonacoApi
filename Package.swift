// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "VSCodeMonacoApi",
    platforms: [.macOS(.v13)],
    products: [
        .library(
            name: "MonacoApi",
            targets: ["MonacoApi"]
        ),
        .library(
            name: "MonacoJSK",
            targets: ["MonacoJSK"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/swiftwasm/JavaScriptKit", from: "0.19.0"),
    ],
    targets: [
        .target(
            name: "MonacoApi",
            dependencies: []
        ),
        .target(
            name: "MonacoJSK",
            dependencies: [
                .product(name: "JavaScriptKit", package: "JavaScriptKit"),
                "MonacoApi",
            ]
        )
    ]
)
