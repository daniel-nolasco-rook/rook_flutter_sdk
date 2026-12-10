# Contributing

Thanks for helping improve the ROOK Flutter SDKs. Please follow the [Code of Conduct](CODE_OF_CONDUCT.md).

We recommend opening an issue before a pull request, so we can discuss the problem and the approach first. Pull requests
are allowed.

## Where to report what

* **Bugs and feature requests:** open an issue, as described below.
* **Security vulnerabilities:** report privately as described in [SECURITY.md](SECURITY.md). Never open a public issue.
* **ROOK account support, pricing or contracts:** contact ROOK at https://tryrook.io/contact-us/.

## Opening an issue

* Search existing issues first, in case it is already reported.
* Pick the bug report or feature request form and fill in every field.
* Report one problem or idea per issue.
* For a bug, include the package and version, the platform and device, the output of `flutter --version`, the steps to
  reproduce, what you expected, and relevant logs.
* For a feature request, describe the problem you are trying to solve before the solution you propose.
* Never post health data, user identifiers, API keys, client secrets or tokens. Redact them from logs and screenshots.

A maintainer may ask for more information. ROOK decides what is prioritized and merged.

## Pull requests

1. Open an issue first and reference it in the pull request.
2. Fork the repository and create a branch from `develop`.
3. Make your change and run the checks below.
4. Open the pull request against `develop` and fill in the template. CI must pass.

Pull requests to `main` that do not come from the `develop` branch of this repository are closed automatically. Open
your pull request against `develop` instead. Changes reach `main` only after they are merged into `develop`.

### Checks

Run these for every package you changed:

```bash
dart format packages/<package>
dart analyze packages/<package> --fatal-infos
```

Run the package tests with `flutter test`, or `dart test` for `rook_sdk_core`. `scripts/verification.sh` runs all
checks, including pana and debug builds.

### Code standards

* Prefer simple, maintainable code over clever or heavily abstracted code.
* Follow `analysis_options.yaml` and `.editorconfig`. Use trailing commas in multi-line parameter lists and named
  constants instead of magic numbers.
* Document new public classes, functions and properties with concise DartDoc. Skip documentation that only restates
  the code.
* The platform SDKs (`rook_sdk_apple_health`, `rook_sdk_health_connect`, `rook_sdk_samsung_health`) must not depend on
  one another. Shared code belongs in `rook_sdk_core`.
* Write code, comments, documentation and tests in English.

### Tests

* Use `flutter_test` with `expect()`. Mock `MethodChannel` responses with `TestDefaultBinaryMessengerBinding`. Do not
  add mocking libraries such as `mockito` or `mocktail`.
* Group related tests with `group()` and name each test `GIVEN ... WHEN ... THEN ...`.

### Commits

* Use [Conventional Commits](https://www.conventionalcommits.org/), for example `fix: handle empty sync result`.
* Add an entry to the package `CHANGELOG.md` for user-facing changes.
* Keep pull requests focused on one change.
