# Security Policy

## Supported versions

Security fixes are released for the `4.x.x` versions of these packages until March 31, 2027:

| Package                   | Platform                     |
|:--------------------------|:-----------------------------|
| `rook_sdk_core`           | Android, iOS                 |
| `rook_sdk_apple_health`   | iOS                          |
| `rook_sdk_health_connect` | Android                      |
| `rook_sdk_samsung_health` | Android                      |

Each major release is supported for six months. The period may be extended if no new major release is published within
that time or if demand is high.

## Reporting a vulnerability

**Do not open a public issue, pull request or discussion for a security problem.**

Report it privately through GitHub: open the **Security** tab of this repository and choose **Report a vulnerability**.

Include:

* The affected package and version.
* The platform and OS version.
* Steps to reproduce, or a minimal proof of concept.
* The impact you expect.

Do **not** include real health data, personal information, user identifiers, API keys, client secrets or tokens in a
report. Use synthetic data and redact credentials.

## What to expect

We acknowledge reports, investigate, and keep you informed until the issue is resolved. Fixes are published as a new
package release with a note in the package `CHANGELOG.md`. We ask that you give us a reasonable chance to release a fix
before disclosing the issue publicly.

## Scope

This policy covers the code in this repository. For issues with the ROOK platform or APIs rather than the SDKs, contact
ROOK through https://tryrook.io/contact-us/.
