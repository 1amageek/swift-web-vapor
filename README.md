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

## Development

`Package.swift` references swift-web by local path (`../swift-web`) while both
packages evolve together. Before tagging a release, switch the dependency to
the released swift-web URL + version — never tag with a path reference.
