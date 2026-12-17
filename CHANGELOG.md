# Changelog

## 0.0.3

- Updated: The client is generated from the kernel's extended contract `share/api/exponential-extended.openapi.json`
  (schema `50720e4973cc`, se7enxweb/exponential `d867300022`), every kernel feature set, instead of the core document (schema
  `da5fb4df49c5`). The scripts take `CONTRACT=core|extended`; this client defaults to extended.
- Added: The operations of the editorial, media and access feature sets (drafts, versions, diff, locks, locations,
  translations, approval, scheduling, preview tokens, uploads, image aliases and focal points, access checks) and every
  other kernel feature set of the extended contract.
- Updated: `GET /resolve` takes `urlAlias`; `path` is deprecated and still accepted.
- Updated: `Content` is one object schema instead of an `allOf`, every cacheable GET takes `If-None-Match`, and eztags
  fields carry `<field>_tags`.
- Updated: `scripts/prepare-contract.py` writes the slash of a pattern as `\x2F` in the copy of the contract the
  generator reads: the swift6 generator escapes it as `\/`, which is not a valid escape in a Swift string literal
  (the media upload type and two other patterns of the extended contract).
- Updated: `Content` follows the contract without `allOf`: `published`, `modified`, `ownerId`, `sectionId`,
  `mainLocationId`, `url` and `location` are optional (the contract has always allowed null for them), and `fields` is
  a `JSONValue`. In the Objective-C bridge `EXPContent.published`, `modified`, `url` and `location` are nullable and the
  ids are 0 when the contract gives none; the example reader handles both.

## 0.0.2

- Added: The library product `ExponentialClientObjC`, an Objective-C bridge over the Swift client: `EXPClient` (version,
  content by id, remote id and path, location, children, search; completion handlers on a chosen queue; language and
  bearer token), `EXPContent`, `EXPLocation`, `EXPContentPage`, `EXPVersion` and `EXPClientError` (errors as `NSError`
  with the HTTP status and the RFC 9457 problem code). The Swift API is unchanged.
- Added: The example reader `Examples/ExponentialReader`: SwiftUI views over the content tree of a site
  (https://demo.exponential.earth by default), in an AppKit application on macOS and a SwiftUI application for iPhone,
  iPad and Mac Catalyst (XcodeGen project).
- Added: The Objective-C example program `Examples/ObjectiveC`.
- Added: Tests of the Objective-C bridge against the mock server.
- Updated: CI builds both libraries for macOS, the iOS Simulator and Mac Catalyst, runs the tests and builds every
  example on GitHub-hosted macOS runners.
- Updated: `Package.swift` is written by hand (and left alone by the generator); the README has a Cocoa section (Swift,
  Objective-C, SwiftUI, AppKit) and the Xcode steps. Its Swift example of 0.0.1 set `ExponentialClientAPI.basePath`,
  which does not exist; it now uses a configuration (or `ExponentialClientAPIConfiguration.shared`).

## 0.0.1

- Added: The Swift client of the content REST API `/api/content/v1`, generated from the kernel's core contract
  (OpenAPI 3.1, schema da5fb4df49c5) with OpenAPI Generator 7.17.0.
- Added: CI validates the contract, checks that the generated client is current and builds it; the Contract workflow
  regenerates it from the kernel's current contract and opens a pull request.
