# 0001. Start from a skeleton that follows the Anypay SDK family

Date: 2026-12-03
Status: accepted

## Context

Steven created `anypay-swift` as one of five new SDK repositories (Swift, Kotlin, .NET, C++, Python). The real clients will be
generated from anypay-spec after the Go, TypeScript and PHP clients settle the shared API shape and spec codegen lands.
The repos should meet the house repo standard from day one so the generated code drops into a working build, CI and
docs set.

## Decision

- Use the idiomatic toolchain for Swift: Swift 6 · SwiftPM.
- Ship a hand-written placeholder client (configuration, redacted string form, `com.anypayx` event type check) with
  tests, so CI proves the build works end to end.
- Carry the full docs set (README, AGENTS, CLAUDE, CONTRIBUTING, SECURITY, CHANGELOG, STATUS, ARCHITECTURE, RELEASING)
  and the Anypay brand README art (five-colour palette, triangle mark, animated SVG with a reduced-motion still frame).
- MIT license, matching the other public Anypay repositories.
- Pin GitHub Actions to commit SHAs, least-privilege workflow permissions, Dependabot weekly.

## Consequences

- Coverage floor, release-please, API doc generation and the event catalog wait for real code (listed in
  `docs/STATUS.md`).
- Planned package coordinates are documented as planned until they are reserved.
