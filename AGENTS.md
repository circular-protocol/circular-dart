# AGENTS Guidelines for This Repository

This repository contains the Dart SDK for the Circular Protocol API. When working on the project interactively with an agent (e.g., Codex CLI, Gemini CLI, Cursor, Claude Code, Open Code or other AI coding assistants), please follow the guidelines below to ensure a smooth development experience.

## 1. Development Environment Setup

* **Ensure Dart SDK 3.5.0 or higher** is installed:
  ```bash
  dart --version
  ```

* **Install dependencies** using pub:
  ```bash
  dart pub get
  ```

* **Local development** - This package is designed to be used as a path dependency. In your project's `pubspec.yaml`:
  ```yaml
  dependencies:
    circular_api:
      path: ./circular_api
  ```

## 2. Code Quality and Standards

* **Follow Dart style guide** - Use the official [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines.

* **Use the Dart analyzer**:
  ```bash
  dart analyze
  ```

* **Format your code** before committing:
  ```bash
  dart format .
  ```

* **Use type annotations** - Dart's strong type system helps catch errors early.

* **Write documentation comments** using `///` for public APIs:
  ```dart
  /// Brief description of the function.
  ///
  /// More detailed explanation if needed.
  /// 
  /// Returns the result of the operation.
  String exampleFunction() {
    // Implementation
  }
  ```

## 3. Project Structure

* `circular_api/` - Main package directory containing the SDK
  - `lib/` - Public library code
  - `pubspec.yaml` - Package configuration
* `docs/` - Auto-generated documentation

## 4. Testing and Verification

* **Run tests** using the Dart test framework:
  ```bash
  dart test
  ```

* **Run specific tests**:
  ```bash
  dart test test/specific_test.dart
  ```

* **Generate and view documentation**:
  ```bash
  dart doc
  # Documentation will be in doc/api/
  ```

## 5. Dependencies

Current dependencies:
- `crypto` (^3.0.5) - Cryptographic functions
- `hex` (^0.2.0) - Hexadecimal encoding/decoding
- `http` (^1.2.2) - HTTP client
- `intl` (^0.19.0) - Internationalization and localization
- `pointycastle` (^3.9.1) - Cryptographic library
- `convert` (^3.1.1) - Encoding and decoding
- `asn1lib` (^1.5.6) - ASN.1 encoding/decoding

Dev dependencies:
- `lints` (^4.0.0) - Official Dart lints
- `test` (^1.24.0) - Testing framework

## 6. Useful Commands Recap

| Command                        | Purpose                                              |
| ------------------------------ | ---------------------------------------------------- |
| `dart pub get`                 | Install/update dependencies                          |
| `dart analyze`                 | Run static analysis                                  |
| `dart format .`                | Format all Dart files                                |
| `dart test`                    | Run all tests                                        |
| `dart doc`                     | Generate API documentation                           |
| `dart pub upgrade`             | Upgrade dependencies to latest versions              |
| `dart pub outdated`            | Check for outdated dependencies                      |
| `dart run <file.dart>`         | Run a Dart file                                      |

## 7. Linting

This project uses the official Dart lints package. The linter will:
- Enforce code style consistency
- Catch common errors
- Suggest best practices

Fix lint issues before committing:
```bash
dart fix --apply
```

## 8. API Documentation

* Refer to the [Circular Protocol Documentation](https://circular-protocol.gitbook.io/standard-apis) for API endpoints and usage patterns.
* Keep README.md examples up to date with any API changes.
* This SDK is based on the [official JavaScript implementation](https://circularlabs.io/CircularSDK/CircularJS.js).

## 9. Flutter Compatibility

This Dart package is designed to work with both:
- **Pure Dart** applications
- **Flutter** mobile/web/desktop applications

When testing Flutter compatibility, ensure you test on relevant platforms.

## 10. Import Usage

Import the package in your Dart code:

```dart
import 'package:circular_api/circular.dart';
```

---

Following these practices ensures that agent-assisted development remains efficient and maintains code quality. Always run the analyzer and formatter before committing to catch issues early.
