# exponentialcms-client-swift

The Swift client of the [Exponential](https://github.com/se7enxweb/exponential) content REST API
(`/api/content/v1`), generated from the kernel's headless contract: the OpenAPI 3.1 document every installation serves
at `/api/openapi.json` and the kernel keeps as `share/api/exponential-core.openapi.json` (copied to `schema/`, with
its source commit and schema hash in `schema/SOURCE.json`).

Nothing here is written by hand except the scripts, the tests and this page: `scripts/generate.sh` runs
[OpenAPI Generator](https://openapi-generator.tech) with the settings in `openapi-generator.yaml`, and CI fails when
the committed client differs from what the contract generates. The Contract workflow takes the kernel's current
contract every day, validates it as OpenAPI 3.1, regenerates the client and opens a pull request.

## Use

A Swift Package Manager package (Swift 5.9 or later; macOS, iOS, tvOS, watchOS and Linux). Releases are the semver tags
of this repository (`0.0.1`); no package registry is involved.

In Xcode: File, Add Package Dependencies, enter `https://github.com/se7enxweb/exponentialcms-client-swift` and add the
product `ExponentialClient` to your target.

In `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/se7enxweb/exponentialcms-client-swift.git", from: "0.0.1"),
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "ExponentialClient", package: "exponentialcms-client-swift"),
    ]),
]
```

```swift
import ExponentialClient

ExponentialClientAPI.basePath = "https://www.example.com/api/content/v1"
let version = try await ContractAPI.getVersion()
print(version.schemaHash)
```

Every answer carries the server's schema hash (`X-Exponential-Schema`); compare it with `schemaHash` in
`schema/SOURCE.json` to know when the client should be regenerated.

## Your own classes

This client covers the kernel's core contract: the operations and value types every installation has. For your
site's own content classes, generate from its document: `scripts/generate.sh` with
`schema/exponential-core.openapi.json` replaced by `https://www.example.com/api/openapi.json`.

## Versions

The first version is 0.0.1 (`VERSION`). A version is a tag `<version>` (plain semver, as Swift Package Manager reads it) on `main`; a published version is never
changed or replaced.

## Licensing

MIT OR LGPL-2.1-or-later OR GPL-2.0-or-later, at your choice. See [LICENSING.md](LICENSING.md).
