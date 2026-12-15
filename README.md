# ROOK Flutter SDK

Flutter SDKs to integrate apps with the ROOK health data platform: Apple Health, Health Connect, Samsung Health and
cloud-to-cloud data sources. Each SDK is a Flutter plugin that wraps the matching native ROOK SDK.

## Packages

| Package                                                                       | Platform     | Purpose                                                                    |
|:------------------------------------------------------------------------------|:-------------|:---------------------------------------------------------------------------|
| [`rook_sdk_core`](https://pub.dev/packages/rook_sdk_core)                     | Android, iOS | Shared types, connection state and OAuth flows for cloud-to-cloud sources. |
| [`rook_sdk_apple_health`](https://pub.dev/packages/rook_sdk_apple_health)     | iOS          | Apple Health data synchronization and write.                               |
| [`rook_sdk_health_connect`](https://pub.dev/packages/rook_sdk_health_connect) | Android      | Health Connect and Android Steps data synchronization and write.           |
| [`rook_sdk_samsung_health`](https://pub.dev/packages/rook_sdk_samsung_health) | Android      | Samsung Health data synchronization and write.                             |

Usage guides and API references are in the [ROOK documentation](https://docs.tryrook.io/docs/category/sdks).

## Repository layout

* `packages/`: the SDK packages above.
* `lib/`: demo application used to test all the SDKs.
* `scripts/`: verification and automation scripts.

## Running the demo app

Requirements: Flutter 3.47.0 or newer (Dart 3.13.0 or newer), and your own ROOK client credentials.

Create the git-ignored file `lib/secrets.dart` with your credentials:

```dart
class Secrets {
    static String clientUUID = 'your-client-uuid';
    static String secret = 'your-secret';
    static String packageName = 'your.android.package';
    static String bundleId = 'your.ios.bundle.id';
}
```

Then run:

```bash
flutter pub get
flutter run
```

## Running the checks

Run the tests of a package from its folder. Use `dart test` for `rook_sdk_core` and `flutter test` for the rest:

```bash
cd packages/rook_sdk_core && dart test
cd packages/rook_sdk_health_connect && flutter test
```

`scripts/verification.sh` runs formatting, analysis, pana, tests and debug builds for all packages.

## Contributing and support

* Found a bug or have an idea? Open an issue. Read [CONTRIBUTING.md](CONTRIBUTING.md) first, and follow the
  [Code of Conduct](CODE_OF_CONDUCT.md).
* Report security vulnerabilities privately as described in [SECURITY.md](SECURITY.md).
* For ROOK account support, pricing or contracts, contact ROOK at https://tryrook.io/contact-us/.

## License

Licensed under the [Apache License 2.0](LICENSE). The license does not grant permission to use the ROOK name or logos.
