# Architecture

## Today

anypay-swift is a skeleton. It has one hand-written placeholder client:

- **Configuration**: base URL (default `https://api.anypayx.com`), user agent (`anypay-swift/<version>`), and an
  optional access token. Its string form redacts the token.
- **Event type check**: `com.anypayx.<resource>.<action>.v<N>`, using the same pattern as anypay-spec's event linter
  (`tools/events-lib.mjs`), with the `com.anypayx` namespace.

There is no HTTP transport yet.

## Where it is going

```mermaid
flowchart LR
  subgraph spec["anypay-spec (pinned by SPEC.lock)"]
    oa["openapi/anypay.yaml"]
    es["events/schemas/*.json"]
    tv["vectors/*"]
  end
  oa --> gen["codegen"]
  es --> gen
  gen --> models["generated models and operations"]
  models --> client["hand-written client core: transport, auth, errors, money"]
  tv --> tests["conformance tests"]
  tests --> client
```

The plan mirrors [anypay-go](https://github.com/anypay/anypay-go):

1. **Sync.** A script copies a pinned snapshot of anypay-spec (OpenAPI, event schemas, vectors) into the repo and
   records the spec commit in `SPEC.lock`. Copied files are never edited here.
2. **Generate.** Models, operations and event payload types are generated from the snapshot. CI fails if generated
   code is stale.
3. **Hand-write the core.** Transport, credentials (each operation uses the auth scheme the spec names), errors and an
   exact decimal money type stay hand-written and idiomatic for Swift.
4. **Conform.** Every language-neutral test vector runs in this test suite. A spec change that this SDK does not handle
   fails here.

## Principles

- The spec decides shapes; the SDK decides ergonomics.
- Same concepts and names across languages, adjusted only for each language's conventions.
- No floats for money. No secrets in logs. No surprise network calls.
