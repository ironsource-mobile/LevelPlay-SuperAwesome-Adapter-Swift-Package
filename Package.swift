// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-SuperAwesome-Adapter-Swift-Package",
  platforms: [.iOS(.v13)],
  products: [
    .library(name: "SuperAwesomeAdapter", targets: ["SuperAwesomeAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/superawesome-org/sa-mobile-sdk-ios-spm", exact: "10.2.6"),
    .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", "9.0.0"..<"10.0.0"),
  ],
  targets: [
    .target(
      name: "SuperAwesomeAdapter",
      dependencies: [
        "SuperAwesomeAdapterSDK",
        .product(name: "SuperAwesome", package: "sa-mobile-sdk-ios-spm"),
        .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
      ]
    ),
    .binaryTarget(
      name: "SuperAwesomeAdapterSDK",
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/superawesome-adapter/5.5.0/ISSuperAwesomeAdapter5.5.0.zip",
      checksum: "1b9e74e99010c41adb2a188c2dde7bb064167cdf6024639e412407e2c87f9466"
    )
  ]
)
