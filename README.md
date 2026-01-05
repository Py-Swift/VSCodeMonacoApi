# VSCodeMonacoApi

Swift package providing Monaco Editor API bindings for Swift WebAssembly projects.

## Targets

- **MonacoApi**: Core Monaco Editor type definitions and protocols
- **MonacoJSK**: JavaScriptKit integration for Monaco Editor API

## Dependencies

- [JavaScriptKit](https://github.com/swiftwasm/JavaScriptKit) (0.19.0+)

## Usage

Add this package as a dependency in your `Package.swift`:

```swift
dependencies: [
    .package(path: "../VSCodeMonacoApi")
]
```

Then add the targets you need:

```swift
.target(
    name: "YourTarget",
    dependencies: [
        .product(name: "MonacoApi", package: "VSCodeMonacoApi"),
        .product(name: "MonacoJSK", package: "VSCodeMonacoApi"),
    ]
)
```
