# Releasing

**There are no releases yet.** Nothing is published until Steven says yes.

## When the first release is approved

1. Make sure `main` is green and `docs/STATUS.md`, the README and `CHANGELOG.md` describe what ships.
2. Versioning is semver, starting at `0.1.0`. Breaking changes bump the minor version while below 1.0.
3. Releases will be cut by release-please (a release PR with the changelog; merging it tags `vX.Y.Z`). Never tag by
   hand.
4. Publishing target: Swift Package Index (tagged releases; SwiftPM resolves straight from git). Publishing runs from CI with short-lived credentials (trusted publishing or
   OIDC where the registry supports it), never with a token copied into the repo.
5. Release assets get checksums and GitHub artifact attestations.
6. After publishing, check the install line in the README from a clean project.

Follow the knowledge base checklist `processes/engineering/templates/release-distribution-checklist.md`.
