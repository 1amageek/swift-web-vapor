# swift-web-vapor

The optional Vapor host adapter for [swift-web](https://github.com/1amageek/swift-web).

swift-web's core is host-neutral and its default host is `swift-http-server`
(`SwiftWebHTTPServerHost`). This package maps the same `App`/`Scene`/`Page`
model onto Vapor for projects that want the Vapor ecosystem:

- `SwiftWebVapor` — `AppRunner`, `VaporWebApplication` (route lowering,
  middleware bridge, request/response conversion, sessions).
- `SwiftWebVaporWebActors` — the `/_swiftweb/actors/invoke` gateway on Vapor.

```swift
import SwiftWebVapor

@main
struct MyApp: App { ... }   // App.run() serves through Vapor
```

## Installation

This package depends on the released swift-web (`exact: "0.2.1"`), but carries
**no version tag itself**: every published Vapor 5 prerelease still depends on
unstable-version packages, and SwiftPM refuses to resolve such a graph behind a
version requirement. Until Vapor 5 ships a release with stable dependencies,
depend on this package by branch:

```swift
.package(url: "https://github.com/1amageek/swift-web-vapor.git", branch: "main"),
```
