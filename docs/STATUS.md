# Status

**2026-12-03: pre-release skeleton.** No package published, no tags, no releases.

## Works

- Project layout and build for Swift (Swift 6 · SwiftPM).
- Placeholder client: configuration (base URL `https://api.anypayx.com`, user agent `anypay-swift/0.0.0`, optional access
  token), a string form that redacts the token, and `com.anypayx` CloudEvents type validation. All covered by tests.
- CI: Linux (`swift:6.0-noble` container): `swift format lint`, build, test. macOS: build and test with Xcode's Swift 6. Plus a Conventional Commit check on PR titles.
- Dependabot weekly updates (grouped minor and patch), issue and PR templates, CODEOWNERS.
- Docs set: README, AGENTS, CONTRIBUTING, SECURITY, CHANGELOG, ARCHITECTURE, RELEASING, decision records.

## Next

1. Generated client from anypay-spec, once the shared shape settles in the Go (anypay-go PR #11), TypeScript and PHP
   clients and spec codegen (anypay-spec #9 and #10) lands: invoices, payment requests, account, money, errors.
2. Spec sync script and `SPEC.lock`; run the spec's test vectors in this test suite.
3. Typed `com.anypayx` events and a generated `events/CATALOG.md`.
4. Generated API docs: DocC (`swift package generate-documentation`), once the generated client lands.
5. Coverage floor in CI once there is real code to cover.
6. release-please and publishing to Swift Package Index (tagged releases; SwiftPM resolves straight from git), with Steven's yes.

## Known gaps

- No HTTP transport yet; the client cannot call the API.
- Package names and coordinates are planned, not reserved.
- Repository settings that need an owner (branch protection on `main`, private vulnerability reporting) are not set by
  this scaffold.

## Not yet from the repo standard

Coverage floor, release-please, signed and attested release artifacts, generated API docs, generated event catalog.
They wait for the generated client so they measure real code.
