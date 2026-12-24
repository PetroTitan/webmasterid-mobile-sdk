// swift-tools-version: 5.9
//
// WebmasterID iOS SDK 1.7.1 — binary distribution.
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
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.7.1/WebmasterID.xcframework.zip",
            checksum: "d320e7652f6487838468cc8a17f7da7ecc74723b583294e54df8cc6256be7f99"
        ),
        .binaryTarget(
            name: "WebmasterIDStoreKit",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.7.1/WebmasterIDStoreKit.xcframework.zip",
            checksum: "519c30c691a2f0e8c8ebbce57deaae27aefcb0babfe0a5cd34bb3192e9c0dfa6"
        ),
        .binaryTarget(
            name: "WebmasterIDSubscriptions",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.7.1/WebmasterIDSubscriptions.xcframework.zip",
            checksum: "90a8bed58d8707bb35e7ada8236daf1ea0b882d11cdebacb96d6cfed700810cb"
        ),
    ]
)
