# exponentialcms-client-swift

The Swift client of the [Exponential](https://github.com/se7enxweb/exponential) content REST API
(`/api/content/v1`), generated from the kernel's headless contract: the OpenAPI 3.1 document every installation serves
at `/api/openapi.json` and the kernel keeps as `share/api/exponential-core.openapi.json` (copied to `schema/`, with
its source commit and schema hash in `schema/SOURCE.json`).

The Swift client (`Sources/ExponentialClient`) is not written by hand: `scripts/generate.sh` runs
[OpenAPI Generator](https://openapi-generator.tech) with the settings in `openapi-generator.yaml`, and CI fails when
the committed client differs from what the contract generates. The Contract workflow takes the kernel's current
contract every day, validates it as OpenAPI 3.1, regenerates the client and opens a pull request. Written by hand are
`Package.swift`, the Objective-C bridge (`Sources/ExponentialClientObjC`), the examples, the scripts, the tests and
this page.

## Use

A Swift Package Manager package (Swift 6 toolchain, Xcode 16 or later; macOS, iOS, iPadOS, Mac Catalyst, tvOS, watchOS
and Linux). Releases are the semver tags of this repository (`0.0.2`); no package registry is involved, and there is no
CocoaPods spec (the CocoaPods trunk is read-only).

It has two library products:

| Product | For | What it is |
|---|---|---|
| `ExponentialClient` | Swift, SwiftUI, AppKit, UIKit | The client generated from the contract: `async` functions, `Codable` structs |
| `ExponentialClientObjC` | Objective-C (and Swift code that wants NSObject values) | `EXP*` classes over the Swift client, with completion handlers and `NSError` |

### Xcode

1. File, Add Package Dependencies.
2. Enter `https://github.com/se7enxweb/exponentialcms-client-swift` and choose the rule "Up to Next Minor Version"
   from `0.0.2` (before 1.0 a minor version may change the API).
3. Add `ExponentialClient` to a Swift target, `ExponentialClientObjC` to a target with Objective-C code, or both.

### Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/se7enxweb/exponentialcms-client-swift.git", from: "0.0.2"),
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "ExponentialClient", package: "exponentialcms-client-swift"),
    ]),
]
```

## Cocoa

### Swift

```swift
import ExponentialClient

let api = ExponentialClientAPIConfiguration(basePath: "https://demo.exponential.earth/api/content/v1")

let version = try await ContractAPI.getVersion(apiConfiguration: api)
print(version.schemaHash)

// The top of the content tree is location 2.
let children = try await ContentAPI.listChildren(locationId: 2, limit: 20, apiConfiguration: api)
for item in children.items {
    print(item.location.id, item.name, item.classIdentifier)
}

let item = try await ContentAPI.getLocation(locationId: children.items[0].location.id, apiConfiguration: api)
if case let .dictionary(body)? = item.fields["body"], case let .string(text)? = body["text"] {
    print(text)
}

let hits = try await ContentAPI.search(q: "fitness", limit: 10, apiConfiguration: api)
```

Errors are `ErrorResponse.error(status, data, response, underlying)`; `data` holds the RFC 9457 problem the server
sent, which decodes as `Problem`. Instead of passing a configuration, setting
`ExponentialClientAPIConfiguration.shared.basePath` once works too: every function defaults to the shared one.

### Objective-C

Add the product `ExponentialClientObjC`; the classes are `EXPClient`, `EXPContent`, `EXPLocation`, `EXPContentPage`,
`EXPVersion` and `EXPClientError` (the error domain and user info keys). Completion handlers run on the main queue
unless `completionQueue` says otherwise.

```objc
@import ExponentialClientObjC;

EXPClient *client = [[EXPClient alloc] initWithBaseURL:@"https://demo.exponential.earth"];
client.language = @"eng-US";            // optional; default: the siteaccess languages in order
client.bearerToken = nil;               // optional; sent as Authorization: Bearer

[client fetchChildrenOfLocation:2 limit:20 offset:0 completion:^(EXPContentPage *page, NSError *error) {
    if (error) {
        // error.domain is EXPClientError.domain, error.code the HTTP status,
        // error.userInfo[EXPClientError.problemCodeKey] the problem code (not_found, unauthorized ...)
        NSLog(@"%@", error.localizedDescription);
        return;
    }
    for (EXPContent *item in page.items) {
        NSLog(@"%ld %@ (%@)", (long)item.location.locationId, item.name, item.classIdentifier);
    }
}];

[client fetchLocationWithId:2 completion:^(EXPContent *content, NSError *error) {
    NSLog(@"%@: %@", content.name, content.plainText);          // the text of its rich text fields
    NSLog(@"%@", [content fieldWithIdentifier:@"title"]);        // fields as NSString, NSNumber, NSArray, NSDictionary
}];

[client searchWithQuery:@"fitness" parentLocationId:0 limit:10 offset:0
             completion:^(EXPContentPage *page, NSError *error) { /* ... */ }];
```

The other operations are `fetchVersionWithCompletion:`, `fetchContentWithId:completion:`,
`fetchContentWithRemoteId:completion:` and `fetchContentAtPath:completion:`. A `limit` of 0 takes the server's
default. Each class keeps the Swift value as `swiftValue`, so Swift and Objective-C code can share them.
[Examples/ObjectiveC](Examples/ObjectiveC) is a command line program using all of it (`swift run` there).

### SwiftUI and AppKit: the example reader

[Examples/ExponentialReader](Examples/ExponentialReader) is a small reader: the outline of a site's content tree
(children read when a branch is opened) beside the selected item (title, class, date, address and text). It opens
https://demo.exponential.earth by default; the site button below the outline takes another address, which is
remembered.

- `ExponentialReaderKit`: the SwiftUI views and the model, shared by every platform.
- macOS (AppKit + SwiftUI): an `NSApplication` whose window hosts the SwiftUI view.
  `cd Examples/ExponentialReader && swift run ExponentialReaderMac`, or open `Package.swift` in Xcode and run the
  scheme `ExponentialReaderMac`.
- iPhone, iPad and Mac Catalyst (SwiftUI): the Xcode project generated by [XcodeGen](https://github.com/yonaskolb/XcodeGen)
  from `iOS/project.yml`: `cd Examples/ExponentialReader/iOS && brew install xcodegen && xcodegen generate`, open
  `ExponentialReader.xcodeproj`, choose an iPhone or iPad simulator or "My Mac (Mac Catalyst)" and run. For a device,
  choose your team under Signing.

The examples refer to this package by path, so they build in a git clone of the repository (the directory name
`exponentialcms-client-swift` is the package's name for them). CI builds all of them on GitHub-hosted macOS runners:
`swift build` for the macOS reader and the Objective-C program, `xcodebuild` without signing for the iOS Simulator and
Mac Catalyst.

## Your own classes

This client covers the kernel's core contract: the operations and value types every installation has. For your
site's own content classes, generate from its document: `scripts/generate.sh` with
`schema/exponential-core.openapi.json` replaced by `https://www.example.com/api/openapi.json`.

## Other clients

The same contract, generated for other platforms. The contract itself is described in the
[headless guides](https://github.com/se7enxweb/exponential/tree/main/doc/eng-us/headless) and on
[eZpedia](https://ezpedia.exponential.earth/en/exp/headless).

- TypeScript: [@exponentialcms/client-typescript](https://www.npmjs.com/package/@exponentialcms/client-typescript) on npm
- Dart and Flutter: [exponentialcms_client](https://pub.dev/packages/exponentialcms_client) on pub.dev
- PHP: [se7enxweb/exponentialcms-client-php](https://packagist.org/packages/se7enxweb/exponentialcms-client-php) on Packagist
- Python: [exponentialcms-client](https://pypi.org/project/exponentialcms-client/) on PyPI
- Ruby: [exponentialcms-client](https://rubygems.org/gems/exponentialcms-client) on RubyGems
- Rust: [exponentialcms-client](https://crates.io/crates/exponentialcms-client) on crates.io
- Go: [exponentialcms-client-go](https://pkg.go.dev/github.com/se7enxweb/exponentialcms-client-go)
- .NET (C#): [ExponentialCMS.Client](https://www.nuget.org/packages/ExponentialCMS.Client) on NuGet
- PowerShell: [ExponentialCMS](https://www.powershellgallery.com/packages/ExponentialCMS) on the PowerShell Gallery, built on the .NET client
- Kotlin and Java (Android, JVM): [earth.exponential:exponentialcms-client](https://central.sonatype.com/artifact/earth.exponential/exponentialcms-client) on Maven Central
- C++/Qt (KDE): [exponentialcms-client-qt](https://github.com/se7enxweb/exponentialcms-client-qt)
- Vala/GObject (GNOME): [exponentialcms-client-vala](https://github.com/se7enxweb/exponentialcms-client-vala)
- C++/WinRT (Windows 10 and 11): [exponentialcms-client-cppwinrt](https://github.com/se7enxweb/exponentialcms-client-cppwinrt)
- C for Windows (WinHTTP; Windows 2000 to 11): [exponentialcms-client-win32](https://github.com/se7enxweb/exponentialcms-client-win32)
- C for 32-bit DOS (DJGPP, Watt-32): [exponentialcms-client-dos](https://github.com/se7enxweb/exponentialcms-client-dos)
- Haiku: [exponentialcms-client-haiku](https://github.com/se7enxweb/exponentialcms-client-haiku), native C++ on the Network Kit
- Amiga: [exponentialcms-client-amiga](https://github.com/se7enxweb/exponentialcms-client-amiga), AmigaOS 3.x, 4.x and MorphOS
- A Flutter reader app built on the Dart client: [exponentialcms-example-flutter](https://github.com/se7enxweb/exponentialcms-example-flutter)

## Versions

The current version is in `VERSION`; the changes are in [CHANGELOG.md](CHANGELOG.md). A version is a tag `<version>` (plain semver, as Swift Package Manager reads it) on `main`; a published version is never
changed or replaced.

## Licensing

MIT OR LGPL-2.1-or-later OR GPL-2.0-or-later, at your choice. See [LICENSING.md](LICENSING.md).
