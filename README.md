# WebmasterID for iOS — Swift package (binary)

Consent-first analytics events from an iOS app to WebmasterID, and — optionally —
Apple-signed purchase evidence for server-side verification.

This repository holds **only** the Swift package manifest and documentation. The
SDK ships as three binary XCFrameworks attached to each release; Xcode downloads
them and checks each one against the SHA-256 the manifest names. No GitHub
account, token or access request is needed.

| | |
| --- | --- |
| Products | `WebmasterID` (analytics; Foundation and Security only, never StoreKit) · `WebmasterIDStoreKit` (optional: Apple's signed transactions, verified on WebmasterID's servers) · `WebmasterIDSubscriptions` (optional, from 1.4.0: the purchase engine — shadow mode by default, it never finishes a transaction until the dashboard approved the cutover) |
| Platforms | iOS 15+ (device arm64; Simulator arm64 and x86_64) |
| Toolchain | Built and tested with Xcode 26.6 |
| Language | Swift. No Objective-C header is shipped and Objective-C is not supported. |

## Start here

Open [Apps → SDK Setup](https://dashboard.webmasterid.com/apps/setup), select the iOS app for this build environment and copy its public property ID. Use the version below for automatic collection.

## Install

Xcode: **File → Add Package Dependencies…**, paste
`https://github.com/PetroTitan/webmasterid-mobile-sdk.git`, and add **WebmasterID**
to your app target — **WebmasterIDStoreKit** only if your app sells something.

`Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/PetroTitan/webmasterid-mobile-sdk.git", from: "1.8.0")
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [.product(name: "WebmasterID", package: "webmasterid-mobile-sdk")]
    )
]
```


## Device time and delivery

A clock more than ten minutes ahead can cause a fresh event to be refused.
If the collector identifies that event as `event_in_future` and supplies a
consistent HTTPS response date within five seconds, the SDK can use server
time for **new events** for up to five minutes. A second consistent response
accepting an entire corrected batch can extend this to at most fifteen
minutes from that response. The reference stays in memory. Relaunching,
returning from the background or changing consent clears it. A duplicate
activation while already in the foreground leaves the reference intact.
If another batch contains only pre-correction events refused as future-dated,
a consistent server date preserves the reference without extending it.

The SDK leaves the device clock, purchase dates and previously queued
timestamps untouched. It never resubmits a refused event with a new date.
A slow clock, an offset over 24 hours, an old event or an unverifiable
response cannot establish a reference. Check automatic date and time on
the device, then capture a new event in your development build with
collection permitted. Check the matching app and environment in Apps → Events.

Read the current process counters after delivery from an async context.

```swift
let status = await client.diagnostics()
let clockRefusals = status.rejectedInFuture + status.rejectedTooOld
let corrected = status.correctedEvents
let correctingNow = status.usesServerTime
```

A correction counts a timestamp chosen at capture. Use the accepted,
duplicate and rejected counts to verify delivery separately.

## Campaign attribution in 1.5.0

After analytics consent, your site's server records an `app_install_click` for the linked app.
Pass its unique UUIDv4 event ID as `wm_click_id` in a Universal Link.
Validate your HTTPS host, route and a single value before use. Call this once on first launch,
before an automatic or manual `app_open`.

```swift
if let clickID = UUID(uuidString: validatedClickID) {
    let queued = try await client.trackInstallOpen(clickID: clickID)
    // A queued event does not guarantee server attribution.
}
```

Do not send a second opening. A normal App Store launch may not include a link.
If the ID is missing, keep the normal opening and leave the campaign unknown.
See **Apps → Attribution → Acquisition & profit** in the [dashboard](https://dashboard.webmasterid.com/apps/attribution?view=growth).

### Verify a campaign opening with 1.8.0

A test link for a site that supplies both fields looks like this. Use a fresh
server-issued click ID for every actual click. The sample cannot earn credit.

```text
https://links.example.com/open?wmcid=cmp_0123456789abcdef&wm_click_id=c4e2d3a5-6f70-4b8c-9dae-1f2a3b4c5d6e
```

For this format, compare the HTTPS endpoint against a fixed app setting.
Require just the two literal ASCII fields above in either order. The campaign
tag starts with `cmp_` followed by 16 lower-case letters or digits. Reject
duplicate keys, percent-encoded aliases, fragments and non-v4 UUIDs before
calling the existing UUID API. Keep the link and its identifiers out of logs.

- Test a consented, fresh launch. Verify one queued opening, then check delivery
  and campaign credit separately. The opening alone cannot prove a download.
- Try a duplicate key and a normal icon launch. Use the usual opening path
  once, with no campaign ID. A late link must never replace a recorded opening.
- Deny analytics and check that no click ID is submitted. On a subsequent
  foreground, use the normal lifecycle path without replaying the link.

## Automatic events since 1.4.0

Automatic events are off by default. Update your app and opt in once. Create one client early in app launch, using the decision saved by the consent manager. With no decision, pass `.notDetermined`. Do not invent an analytics grant to preserve a launch.

```swift
import SwiftUI
import WebmasterID

func makeAnalytics(id: String, decision: WebmasterIDConsentState) throws -> WebmasterIDClient {
    var configuration = try WebmasterIDConfiguration(appPropertyID: id, consent: decision)
    configuration.automaticEvents = true
    return WebmasterIDClient(configuration: configuration)
}

struct Home: View {
    let client: WebmasterIDClient
    var body: some View {
        Text("Home").webmasterIDScreen("Home", client: client)
    }
}
```

Forward later consent changes with `await client.setConsent(decision)` where `decision` is a `WebmasterIDConsent`. Automatic events require `.analyticsAllowed`. There is no replay of a view or opening before permission.

- `app_open` records the first activation and returns from background. Dismissing an alert in an active app does not open it again.
- `session_start` precedes the first permitted event in a session. A return inside 30 minutes continues the session. A withdrawal ends the reported session.
- Use one modifier per route. In UIKit, call `Task { await client.screenAppeared("Home") }` on actual appearance. Use a fixed public identifier without account data. Never forward a dynamic URL or an on-screen title.
- Remove any manual open and session calls. Do not also call `screenView` for a marked view. Keep explicit business events and the separate StoreKit purchase integration.

In **Apps → SDK Setup**, choose a development property. Accept analytics in the test app, open Home and check delivery. A second foreground within 30 minutes should add an opening without a second session. After withdrawal, verify that another opening adds no automatic events. Validate purchases separately with the sandbox and the configured notification receiver.

## Automatic session starts for apps that already send openings

With iOS SDK 1.7.0 or later, keep one existing `app_open` producer and turn on session starts alone. Use one client. Leave `automaticEvents` off and remove any manual `session_start` calls.

```swift
import WebmasterID

func makeSessionClient(id: String, decision: WebmasterIDConsentState) throws -> WebmasterIDClient {
    var configuration = try WebmasterIDConfiguration(appPropertyID: id, consent: decision)
    configuration.automaticSessionStarts = true
    return WebmasterIDClient(configuration: configuration)
}
```

Pass the saved choice or `.notDetermined` and forward later changes through `await client.setConsent(decision)`. The SDK places one `session_start` immediately before the first event of each session with analytics consent. A consent change by itself sends nothing. Compare the ID of the start with the next event in Apps → Events.

If a bridge creates your client, first confirm the embedded iOS dependency is 1.7.0 or later. Set the Boolean `WebmasterIDAutomaticSessionStarts` to true in the host app’s Info.plist. This sets the default for all clients in that app. Swift callers can override it per client. Build and install the updated app before testing.

## Manual events

```swift
import WebmasterID

// Your property's PUBLIC id from the WebmasterID dashboard. It ships inside
// your app; it addresses your property and is not a credential.
// Set it per build configuration (one value per environment); the init throws
// for a malformed id, and a placeholder is caught by your guard, not the SDK.
let client = WebmasterIDClient(
    configuration: try WebmasterIDConfiguration(appPropertyID: myPropertyID, consent: .notDetermined)
)
// Only after permission, pass the actual decision from your consent manager.
await client.setConsent(.analyticsAllowed)
try await client.identify(externalUserID: "<your-account-key>")   // never an e-mail
try await client.track(.screenView, context: .init(screen: "BookingDetail"))
// No flush() needed from 1.3.0 — see Delivery below.
```

**Delivery (1.3.0).** While the app is running, events leave on their own:
about 5 seconds after the first queued event, and shortly after the next launch
for anything an earlier launch left. Going to the background delivers at once,
best effort (the client observes UIKit's transitions itself; iOS may suspend the
app first). Failures are retried on a timer the client arms while it runs: at
most 5 minutes apart, and never sooner than a 429's `Retry-After` (honoured in
full, bounded only by the 7-day event age). `flush()` stays for boundaries you
choose. Nothing is promised after suspension, force-quit or termination;
undelivered events stay on disk until the app runs again.
`diagnostics()` tells you what happened: `queuedEvents` is what is still on the
device (earlier launches included), `acknowledged` what the server stored from
this launch's requests.

The WebmasterID dashboard shows these steps for your own property, including the
lifecycle, sign-out and in-app purchase snippets, and tells you when the first
event has arrived.

**In-app purchases (1.2.0).** A purchase is attributed to a user only when the
`appAccountToken` Apple signed into the transaction equals the one registered
with `identify(externalUserID:appAccountToken:)`. Pass the same random,
per-account UUID to both. The evidence-only WebmasterIDStoreKit module never finishes a transaction and sends nothing
for an `.unverified` result. It forwards Apple's signed transaction unread; the
WebmasterID service verifies it and records the product, price and currency.

## Privacy

Each framework carries its own `PrivacyInfo.xcprivacy` at its root: tracking is
false, no tracking domains, no required-reason APIs; both `WebmasterIDStoreKit` and
`WebmasterIDSubscriptions` declare Purchase History. An app that adds only `WebmasterID` does not link
StoreKit.

## Versions and support

Releases are immutable: a tag, its assets and their checksums never change — a
fix is a new version. Pin with `exact:` to hold a version; the previous version
stays installable. WebmasterID supports the latest release. Report a security
problem privately (see SECURITY.md).

Compiled code can be inspected; the SDK holds no secret and none is needed.

## License

The frameworks are licensed under the terms in `LICENSE`; third-party notices are
in `THIRD_PARTY_NOTICES.md`. Use of the WebmasterID service is governed by its
Terms of Service (https://webmasterid.com/terms).
