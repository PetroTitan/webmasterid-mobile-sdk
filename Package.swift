// swift-tools-version: 5.9
//
// WebmasterID iOS SDK 1.5.0 — binary distribution.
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
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.5.0/WebmasterID.xcframework.zip",
            checksum: "04ccc63926c1e5eb7e5abd141989438f1cd3b4544ca03a9216fb5d52a64d76f1"
        ),
        .binaryTarget(
            name: "WebmasterIDStoreKit",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.5.0/WebmasterIDStoreKit.xcframework.zip",
            checksum: "ba396101e023807fd64ac95055a8f1cd91bec07d76a0f2fcce3c82bdfa3a3edc"
        ),
        .binaryTarget(
            name: "WebmasterIDSubscriptions",
            url: "https://github.com/PetroTitan/webmasterid-mobile-sdk/releases/download/1.5.0/WebmasterIDSubscriptions.xcframework.zip",
            checksum: "46495c9f6ff2882e6df824732ace2d8576deba0435ae179a829f83f9a7b5cee1"
        ),
    ]
)
