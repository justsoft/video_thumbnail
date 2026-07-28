// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "video_thumbnail_gdx_plus",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(
            name: "video-thumbnail-gdx-plus",
            targets: ["video_thumbnail_gdx_plus"]
        )
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(
            url: "https://github.com/SDWebImage/libwebp-Xcode.git",
            from: "1.5.0"
        )
    ],
    targets: [
        .target(
            name: "video_thumbnail_gdx_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "libwebp", package: "libwebp-xcode")
            ],
            cSettings: [
                .headerSearchPath("include/video_thumbnail_gdx_plus")
            ]
        )
    ]
)
