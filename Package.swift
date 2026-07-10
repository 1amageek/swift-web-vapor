// swift-tools-version: 6.3

import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("ApproachableConcurrency"),
]

let package = Package(
    name: "swift-web-vapor",
    platforms: [
        .macOS("26.2"),
    ],
    products: [
        .library(name: "SwiftWebVapor", targets: ["SwiftWebVapor"]),
        .library(name: "SwiftWebVaporWebActors", targets: ["SwiftWebVaporWebActors"]),
    ],
    dependencies: [
        // 0.3.0 renamed SwiftWebHostKit to SwiftWebHost, which this adapter uses.
        .package(url: "https://github.com/1amageek/swift-web.git", from: "0.3.0"),
        .package(url: "https://github.com/1amageek/swift-actor-runtime.git", exact: "0.6.0"),
        .package(url: "https://github.com/vapor/vapor.git", revision: "fff4892930e69b49ea2612699bed9583721723dc"),
        .package(url: "https://github.com/vapor/routing-kit.git", from: "5.0.0-beta"),
        .package(url: "https://github.com/vapor/websocket-kit.git", from: "2.13.0"),
        .package(url: "https://github.com/apple/swift-nio.git", from: "2.82.0"),
        .package(url: "https://github.com/apple/swift-http-types", from: "1.0.0"),
        .package(url: "https://github.com/apple/swift-log.git", from: "1.6.0"),
    ],
    targets: [
        .target(
            name: "SwiftWebVapor",
            dependencies: [
                .product(name: "Vapor", package: "vapor"),
                .product(name: "RoutingKit", package: "routing-kit"),
                .product(name: "WebSocketKit", package: "websocket-kit"),
                .product(name: "NIOCore", package: "swift-nio"),
                .product(name: "HTTPTypes", package: "swift-http-types"),
                .product(name: "Logging", package: "swift-log"),
                .product(name: "SwiftWebCore", package: "swift-web"),
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "SwiftWebVaporWebActors",
            dependencies: [
                .product(name: "ActorRuntime", package: "swift-actor-runtime"),
                .product(name: "HTTPTypes", package: "swift-http-types"),
                .product(name: "SwiftWebActors", package: "swift-web"),
                .product(name: "SwiftWebCore", package: "swift-web"),
                "SwiftWebVapor",
            ],
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "SwiftWebVaporTests",
            dependencies: [
                .product(name: "ActorRuntime", package: "swift-actor-runtime"),
                .product(name: "VaporTesting", package: "vapor"),
                .product(name: "SwiftWeb", package: "swift-web"),
                .product(name: "SwiftWebBrowserRuntime", package: "swift-web"),
                .product(name: "SwiftWebUI", package: "swift-web"),
                "SwiftWebVapor",
                "SwiftWebVaporWebActors",
            ],
            swiftSettings: swiftSettings
        ),
    ]
)
