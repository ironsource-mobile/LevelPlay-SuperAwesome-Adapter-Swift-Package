// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-SuperAwesome-Adapter-Swift-Package",
  platforms: [.iOS(.v13)],
  products: [
    .library(name: "SuperAwesomeAdapter", targets: ["SuperAwesomeAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/superawesome-org/sa-mobile-sdk-ios-spm", exact: "10.2.5"),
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
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/superawesome-adapter/5.4.0/ISSuperAwesomeAdapter5.4.0.zip",
      checksum: "cf4ca6afc2298ad8b978161bc3d828183131ecfddec1bd25877c56e96972e304"
    )
  ]
)
