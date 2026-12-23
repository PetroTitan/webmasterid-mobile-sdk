// swift-tools-version: 5.9
//
// WebmasterID iOS SDK 1.6.0 — binary distribution.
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
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.6.0/WebmasterID.xcframework.zip",
            checksum: "1211f805798d9d6f73b5200815b1ef82135de8bc919341e19ba0f63d32d02f67"
        ),
        .binaryTarget(
            name: "WebmasterIDStoreKit",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.6.0/WebmasterIDStoreKit.xcframework.zip",
            checksum: "bbd5cb2d1861a7d98c88969509c4395174fc2c3552a8d74a650efa0a088f90e3"
        ),
        .binaryTarget(
            name: "WebmasterIDSubscriptions",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.6.0/WebmasterIDSubscriptions.xcframework.zip",
            checksum: "4c21005fe987a6b6c37d983bf1dbd0f1c26c6087bcb8437033636e9c0d16f1fe"
        ),
    ]
)
