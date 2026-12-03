<p align="center">
  <a href="https://www.anypayx.com"><img src="docs/assets/banner.svg" alt="Anypay for Swift: Swift client for the Anypay API and CloudEvents." width="100%" /></a>
</p>

<p align="center">
  <a href="https://www.anypayx.com"><img src="https://img.shields.io/badge/Anypay-Bitcoin%20%26%20Stablecoin%20Payments-0077C0?style=for-the-badge&labelColor=161616" alt="Anypay" /></a>
  <img src="https://img.shields.io/badge/Swift-SDK-E9574F?style=for-the-badge&logo=swift&logoColor=white&labelColor=161616" alt="Swift SDK" />
  <img src="https://img.shields.io/badge/status-pre--release%20skeleton-F5C867?style=for-the-badge&labelColor=161616" alt="Status: pre-release skeleton" />
  <a href="https://github.com/anypay/anypay-swift/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/anypay/anypay-swift/ci.yml?branch=main&style=for-the-badge&label=CI&labelColor=161616" alt="CI" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-069354?style=for-the-badge&labelColor=161616" alt="MIT License" /></a>
</p>

<p align="center">
  <a href="https://www.anypayx.com">Website</a> ·
  <a href="https://www.anypayx.com/docs">Docs</a> ·
  <a href="https://github.com/anypay/anypay-spec">Spec</a> ·
  <a href="docs/STATUS.md">Status</a> ·
  <a href="AGENTS.md">Agents</a> ·
  <a href="https://github.com/anypay">GitHub</a>
</p>

<p align="center">
  <b>Take Bitcoin and stablecoin payments from Swift code.</b><br>
  The official Swift client for the Anypay API and its <code>com.anypayx</code> CloudEvents.<br>
  Same contract, same shapes as every other Anypay SDK: one spec, every language.
</p>

> [!NOTE]
> **Status, 2026-12-03: pre-release skeleton.** This repository has the project layout, build, CI and docs, plus a small
> placeholder client with passing tests. The real client (invoices, payment requests, accounts, webhooks, events) will be
> generated from [anypay-spec](https://github.com/anypay/anypay-spec) once the Go, TypeScript and PHP clients settle the
> API shape. Nothing is published to a package registry and there are no tags or releases yet.

<p align="center"><img src="docs/assets/h-01.svg" alt="// 01 Get it" width="100%" /></p>

**Prerequisites:** Swift 6.0 or newer (Xcode 16+ on macOS, or a swift.org toolchain on Linux).

```swift
// Package.swift
dependencies: [
    .package(url: "https://github.com/anypay/anypay-swift", branch: "main"),
],
targets: [
    .target(name: "YourApp", dependencies: [
        .product(name: "Anypay", package: "anypay-swift"),
    ]),
]
```

There are no tagged versions yet, so pin to `main` (or a commit) until the first release.

<p align="center"><img src="docs/assets/h-02.svg" alt="// 02 Use it" width="100%" /></p>

What works today is deliberately small: configuration, a string form that redacts the access token, and the CloudEvents type check that every
Anypay SDK shares.

```swift
import Anypay

let client = AnypayClient(accessToken: ProcessInfo.processInfo.environment["ANYPAY_ACCESS_TOKEN"])

print(client.configuration.baseURL)    // https://api.anypayx.com
print(client.configuration.userAgent)  // anypay-swift/0.0.0
print(client.configuration)            // the token is redacted: accessToken: <redacted>

Anypay.isEventType("com.anypayx.invoice.paid.v1")  // true
Anypay.isEventType("com.anypay.invoice.paid.v1")   // false: the namespace is com.anypayx
```

### The planned surface

The generated client will follow the same shape as [anypay-go](https://github.com/anypay/anypay-go), so code reads the
same in every language. None of this exists in this repository yet.

| Area | What it will do | Contract |
|---|---|---|
| Invoices | Create, get, list, cancel; payment URIs | OpenAPI `invoices` |
| Payment requests | `POST /r` templates | OpenAPI `payment-requests` |
| Account and tokens | Login, access tokens, addresses | OpenAPI `account` |
| Money | Exact decimals, never floats; requests send decimal strings | Spec money vectors |
| Credentials | Access token, app token, email and password, JWT, each used only where the spec names it | OpenAPI security schemes |
| Errors | Typed API errors with status, message and raw body | Spec HTTP vectors |
| Events | Parse and validate `com.anypayx.<resource>.<action>.v<N>` CloudEvents | `events/schemas/` |
| Webhooks | Helpers to re-read the invoice before trusting a webhook (webhooks are not signed) | Spec webhooks notes |

<p align="center"><img src="docs/assets/h-03.svg" alt="// 03 How it works" width="100%" /></p>

<p align="center">
  <img src="docs/assets/architecture.svg" alt="anypay-spec feeds a planned code generator, which produces anypay-swift; the client talks to api.anypayx.com and parses com.anypayx CloudEvents" width="100%" />
</p>

```mermaid
flowchart LR
  spec["anypay-spec<br/>OpenAPI 3.1 · JSON Schema · vectors"] --> gen["codegen<br/>(planned)"]
  gen --> sdk["anypay-swift"]
  sdk -- "HTTPS + auth" --> api[("api.anypayx.com")]
  hooks["webhooks / event streams"] -- "CloudEvents" --> sdk
  classDef spec fill:#161616,stroke:#0077C0,color:#fff
  classDef gen fill:#161616,stroke:#F5C867,color:#fff
  classDef sdk fill:#161616,stroke:#E9574F,color:#fff,stroke-width:3px
  classDef ext fill:#161616,stroke:#8D5CA7,color:#fff
  class spec spec
  class gen gen
  class sdk sdk
  class api,hooks ext
```

[anypay-spec](https://github.com/anypay/anypay-spec) is the single source of truth: the OpenAPI document for the REST
API, a JSON Schema for every CloudEvent type, and language-neutral test vectors. Each SDK copies a pinned snapshot of
those files, generates its types from them, and runs every vector in its own test suite, so a behaviour change shows up
as a failing test in every language at once.

Today the client in this repository is written by hand and covers only configuration and the event-type check. See
[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the layout the generated client will slot into.

### The SDK family

| Repository | Language | Status (2026-12-03) |
|---|---|---|
| [anypay-spec](https://github.com/anypay/anypay-spec) | The contract | OpenAPI 3.1, CloudEvents JSON Schemas, test vectors |
| [anypay-go](https://github.com/anypay/anypay-go) | Go | In progress (spec-based client, PR #11) |
| [anypay-ts](https://github.com/anypay/anypay-ts) | TypeScript | In progress (spec-based client, PR #23) |
| anypay-php | PHP | Planned |
| [anypay-python](https://github.com/anypay/anypay-python) | Python | Skeleton |
| **anypay-swift** (you are here) | Swift | Skeleton |
| [anypay-kotlin](https://github.com/anypay/anypay-kotlin) | Kotlin / JVM | Skeleton |
| [anypay-dotnet](https://github.com/anypay/anypay-dotnet) | C# / .NET | Skeleton |
| [anypay-cpp](https://github.com/anypay/anypay-cpp) | C++ | Skeleton |

<p align="center"><img src="docs/assets/h-04.svg" alt="// 04 Develop" width="100%" /></p>

| Task | Command | Expected |
|---|---|---|
| Build | `swift build` | `Build complete!` |
| Test | `swift test` | every test passes |
| Lint / format check | `swift format lint --strict --recursive Package.swift Sources Tests` | no output |
| Format | `swift format --in-place --recursive Package.swift Sources Tests` | files rewritten in place |
| Everything CI runs | `make check` | lint, build and test all pass |

Run every check before you push; CI runs the same ones. Linux (`swift:6.0-noble` container): `swift format lint`, build, test. macOS: build and test with Xcode's Swift 6.

| Path | What it is |
|---|---|
| `Package.swift` | SwiftPM manifest: one library product, `Anypay` |
| `Sources/Anypay/` | The client. `Anypay.swift` holds constants and the event-type check, `AnypayClient.swift` the placeholder client |
| `Tests/AnypayTests/` | Swift Testing suite |
| `.swift-format` | Formatter and linter rules (`swift format`, bundled with the toolchain) |
| `Makefile` | `make check` runs what CI runs |

**Configuration.** The SDK reads no environment variables and stores nothing. The examples read
`ANYPAY_ACCESS_TOKEN` (a secret: keep it in your secret store, never in code or logs). Secrets never go in this repository;
see [SECURITY.md](SECURITY.md).

<p align="center"><img src="docs/assets/h-05.svg" alt="// 05 Events" width="100%" /></p>

Every Anypay event is a [CloudEvent 1.0](https://cloudevents.io) whose `type` is
`com.anypayx.<resource>.<action>.v<N>`, for example `com.anypayx.invoice.paid.v1`, with a JSON Schema in anypay-spec.
The type check in this SDK uses the same pattern as the spec's linter. Typed event payloads and the generated
`events/CATALOG.md` arrive with the generated client; until then see [events/README.md](events/README.md).

> [!TIP]
> **B-sides (ideas, not commitments):** SwiftUI `PayButton` and a payment sheet; `async` event streams with `AsyncSequence`; a server-side Vapor middleware that verifies invoice state before fulfilling an order.

> [!IMPORTANT]
> **Honest caveats.** This is a skeleton: there is no HTTP client yet, so it cannot create or read invoices. The API
> contract in anypay-spec is itself a draft (event schemas are `status: draft`). Package names and coordinates in this
> README are planned, not reserved. Anypay webhooks are not signed; when the client lands, re-read the invoice before
> acting on a webhook.

[STATUS](docs/STATUS.md) · [ARCHITECTURE](docs/ARCHITECTURE.md) · [RELEASING](docs/RELEASING.md) · [AGENTS](AGENTS.md) ·
[CONTRIBUTING](CONTRIBUTING.md) · [SECURITY](SECURITY.md) · [CHANGELOG](CHANGELOG.md) · [LICENSE](LICENSE)

License: MIT. Owner: [Anypay](https://github.com/anypay).

<p align="center">
  <a href="https://www.anypayx.com"><img src="docs/assets/footer.svg" alt="anypay-swift · pre-release skeleton · MIT · anypayx.com" width="100%" /></a>
</p>
