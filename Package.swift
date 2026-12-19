// swift-tools-version:5.9
import PackageDescription

let pluginId = "cordova-plugin-yandex-ads"

let package = Package(
    name: pluginId,
    platforms: [.iOS(.v15)],
    products: [
        .library(name: pluginId, targets: [pluginId])
    ],
    dependencies: [
        // Cordova replaces this reference with the app's local cordova-ios package.
        .package(url: "https://github.com/apache/cordova-ios.git", revision: "rel/8.2.0"),
        .package(url: "https://github.com/yandexmobile/yandex-ads-sdk-ios", exact: "8.8.1")
    ],
    targets: [
        .target(
            name: pluginId,
            dependencies: [
                .product(name: "Cordova", package: "cordova-ios"),
                .product(name: "YandexMobileAds", package: "yandex-ads-sdk-ios")
            ],
            path: "src/ios"
        )
    ]
)
