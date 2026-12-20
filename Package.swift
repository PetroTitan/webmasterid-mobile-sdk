// swift-tools-version: 5.9
//
// WebmasterID iOS SDK 1.4.0 — binary distribution.
//
// GENERATED from the release's build manifest. Each URL is an immutable
// release asset and each checksum is the SHA-256 SwiftPM verifies before it
// unpacks anything. A change is a new version, never an edited one.
//
// Products:
//   WebmasterID          consent-first analytics events. Foundation and
//                        Security only — it does not link StoreKit.
//   WebmasterIDStoreKit  OPTIONAL. Apple-signed purchase evidence for
//                        server-side verification. Add it only if the app
//                        sells something.
import PackageDescription

let package = Package(
    name: "WebmasterID",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "WebmasterID", targets: ["WebmasterID"]),
        // The StoreKit module links the core, so its product carries both.
        .library(name: "WebmasterIDStoreKit", targets: ["WebmasterIDStoreKit", "WebmasterID"]),
        // The purchase engine links the core too — and not the StoreKit evidence module.
        .library(name: "WebmasterIDSubscriptions", targets: ["WebmasterIDSubscriptions", "WebmasterID"]),
    ],
    targets: [
        .binaryTarget(
            name: "WebmasterID",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.4.0/WebmasterID.xcframework.zip",
            checksum: "b3af80058f92c5bd37e193029a85db19c26430e83924269c81de11684492c164"
        ),
        .binaryTarget(
            name: "WebmasterIDStoreKit",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.4.0/WebmasterIDStoreKit.xcframework.zip",
            checksum: "922783ee1e22caf8813d434e1920b1b38b8d1ae9acb3df255f80041fd517331d"
        ),
        .binaryTarget(
            name: "WebmasterIDSubscriptions",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.4.0/WebmasterIDSubscriptions.xcframework.zip",
            checksum: "3d2ddae198a91f7a8fa5027a3e499ac77bed5f39fe4083eed332a956d90d7697"
        ),
    ]
)
