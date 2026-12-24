// swift-tools-version: 5.9
//
// WebmasterID iOS SDK 1.8.0 — binary distribution.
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
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.8.0/WebmasterID.xcframework.zip",
            checksum: "f9dd4680ee0af828a44b95389c02090f0d79540097de05fb20300fcac755c314"
        ),
        .binaryTarget(
            name: "WebmasterIDStoreKit",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.8.0/WebmasterIDStoreKit.xcframework.zip",
            checksum: "489e25e9aee1b8a9d59ae2d253bec4a2974a0069cf32f06e27a9f0fb7970e54c"
        ),
        .binaryTarget(
            name: "WebmasterIDSubscriptions",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.8.0/WebmasterIDSubscriptions.xcframework.zip",
            checksum: "3e4f0a0eacf2df65659de7382aa36b78e6b02d354d6f9cfcfebbc8cb6e799455"
        ),
    ]
)
