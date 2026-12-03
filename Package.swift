// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "anypay-swift",
  platforms: [
    .macOS(.v12),
    .iOS(.v15),
    .tvOS(.v15),
    .watchOS(.v8),
    .visionOS(.v1),
  ],
  products: [
    .library(name: "Anypay", targets: ["Anypay"])
  ],
  targets: [
    .target(name: "Anypay"),
    .testTarget(name: "AnypayTests", dependencies: ["Anypay"]),
  ],
  swiftLanguageModes: [.v6]
)
