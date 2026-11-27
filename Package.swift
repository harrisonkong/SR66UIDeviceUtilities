// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SR66UIDeviceUtilities",
    
    platforms: [
        .iOS(.v13)
    ],
    
    products: [
        .library(
            name: "SR66UIDeviceUtilities",
            targets: ["SR66UIDeviceUtilities"]
        )
    ],
    targets: [
        .target(
            name: "SR66UIDeviceUtilities"
        )
    ]
)
