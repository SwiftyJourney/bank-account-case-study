// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "BankSystemCore",
  products: [
    .library(
      name: "BankSystemCore",
      targets: ["BankSystemCore"]
    ),
  ],
  targets: [
    .target(
      name: "BankSystemCore"
    ),
    .testTarget(
      name: "BankSystemCoreTests",
      dependencies: ["BankSystemCore"]
    )
  ]
)
