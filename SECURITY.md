# Security policy

## Supported versions

anypay-swift has no releases yet. Security fixes land on `main`. Once releases start, the latest minor version gets
fixes.

## Reporting a vulnerability

Please **do not** open a public issue, pull request or discussion for a security problem.

Report it privately through GitHub: on this repository's **Security** tab choose **Report a vulnerability**
(<https://github.com/anypay/anypay-swift/security/advisories/new>). Include what you found, how to reproduce it, and the
impact you expect. We will acknowledge the report, keep you updated while we fix it, and credit you in the advisory if
you want.

Problems in the Anypay API itself or in the shared contract can be reported the same way on
[anypay-spec](https://github.com/anypay/anypay-spec).

## How this repository handles secrets

- No secrets, tokens, keys or real customer data in the repository, its history, issues, logs or test fixtures. Tests
  use obviously fake values.
- Maintainers and agents keep secrets in Bitwarden Secrets Manager or CI secrets, list environment variable **names**
  only (`compgen -e`), and never echo a value.
- The SDK never logs credentials, and its configuration's string form redacts them (covered by a test).
- If a secret leaks: stop spreading it, do not paste it again, and tell the maintainers right away with the secret's
  name, where it appeared and when. They decide on revoking and rotating.
- GitHub secret scanning and Dependabot alerts are on for the anypay organization; Dependabot version updates are
  configured in `.github/dependabot.yml`.

## Payment safety notes for integrators

- Anypay webhooks are not signed. Before fulfilling an order, re-read the invoice from the API and trust that status.
- Keep access tokens server-side. Do not ship a merchant access token inside a mobile or desktop app.
