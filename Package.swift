// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationTTAdapter_Mix",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "TPNMediationTTAdapter_Mix",
            targets: ["TPNMediationTTAdapter_MixTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "8.0.2")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkTTAdapter_Mix",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkTTAdapter_Mix/80002.2.0/AnyThinkTTAdapter_Mix-80002.2.0.zip",
            checksum: "a6ed599d48dbd7397d6842b31be675a14a4e1328761446e4ba89bbaa8a6ab02e"
        ),
        .target(
            name: "TPNMediationTTAdapter_MixTarget",
            dependencies: [
                "AnyThinkTTAdapter_Mix",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "BUAdSDK", package: "Ads-CN"),
                .product(name: "CSJMediation", package: "Ads-CN")
            ],
            path: "Sources/TPNMediationTTAdapter_MixTarget"
        )
    ]
)
