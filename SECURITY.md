# Security Policy

## Supported Versions

We release patches for security vulnerabilities in the following versions:

| Version | Supported          |
| ------- | ------------------ |
| 1.0.x   | :white_check_mark: |
| < 1.0   | :x:                |

## Reporting a Vulnerability

We take the security of the Circular Protocol Dart SDK seriously. If you believe you have found a security vulnerability, please report it to us as described below.

### Where to Report

**Please do NOT report security vulnerabilities through public GitHub issues.**

Instead, please report them via email to:
- **Email**: security@circularlabs.io

If you prefer encrypted communication, please request our PGP key.

### What to Include

Please include the following information in your report:

- **Type of vulnerability** (e.g., cryptographic weakness, input validation issue, etc.)
- **Full paths of source file(s)** related to the manifestation of the vulnerability
- **Location of the affected source code** (tag/branch/commit or direct URL)
- **Step-by-step instructions** to reproduce the issue
- **Proof-of-concept or exploit code** (if possible)
- **Impact of the vulnerability**, including how an attacker might exploit it
- **Your contact information** for follow-up questions

### Response Timeline

- **Initial Response**: Within 48 hours of report submission
- **Vulnerability Assessment**: Within 5 business days
- **Fix Timeline**: Depends on severity and complexity
  - Critical: Within 7 days
  - High: Within 14 days
  - Medium: Within 30 days
  - Low: Next scheduled release

### Security Update Process

1. **Confirmation**: We confirm the vulnerability and determine its severity
2. **Fix Development**: We develop a fix in a private repository
3. **Testing**: Thorough testing of the fix
4. **Release**: Security patch released with credit to reporter (unless anonymity requested)
5. **Disclosure**: Public disclosure after patch is available

### Security Best Practices

When using the Circular Protocol Dart SDK:

#### Private Key Management

**NEVER** store private keys in:
- Source code or version control
- Environment variables in public repositories
- Client-side code or frontend applications (especially Flutter web/mobile)
- Log files or error messages
- Configuration files committed to git
- SharedPreferences or local storage (unencrypted)

**DO** store private keys in:
- Secure key management systems (AWS Secrets Manager, HashiCorp Vault, etc.)
- Hardware security modules (HSMs)
- Encrypted environment variables (with restricted access)
- Platform-specific secure storage (iOS Keychain, Android KeyStore)
- Flutter Secure Storage for mobile apps

```dart
// ❌ NEVER DO THIS
const privateKey = 'c87509a1c067bbde78beb793e6fa76530b6382a4c0241e5e4a9ec0a0f44dc0d3';

// ✅ DO THIS - Server-side Dart
final privateKey = Platform.environment['WALLET_PRIVATE_KEY'];
if (privateKey == null || privateKey.isEmpty) {
  throw Exception('Private key not configured');
}

// ✅ DO THIS - Flutter mobile app
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final storage = FlutterSecureStorage();
final privateKey = await storage.read(key: 'wallet_private_key');
if (privateKey == null) {
  throw Exception('Private key not found in secure storage');
}
```

#### Input Validation

Always validate and sanitize inputs:

```dart
/// Validate a Circular Protocol address
bool isValidAddress(String address) {
  // Remove 0x prefix if present
  final cleanAddress = address.replaceFirst('0x', '');
  final regex = RegExp(r'^[a-fA-F0-9]{64}$');
  return regex.hasMatch(cleanAddress);
}

/// Validate blockchain identifier
const validBlockchains = [
  'Circular Main Public',
  'Circular Secondary Public',
  'Circular Documark Public',
  'Circular SandBox'
];

void validateBlockchain(String blockchain) {
  if (!validBlockchains.contains(blockchain)) {
    throw ArgumentError('Invalid blockchain identifier: $blockchain');
  }
}

// Usage
if (!isValidAddress(address)) {
  throw ArgumentError('Invalid address format');
}
validateBlockchain(blockchain);
```

#### Transaction Verification

Always verify transaction parameters before signing:

```dart
// Verify transaction before signing
final nonce = await api.getWalletNonce(blockchain, fromAddress);
print('Transaction Details:');
print('From: $fromAddress');
print('To: $toAddress');
print('Amount: $amount');
print('Nonce: $nonce');

// Confirm before proceeding
final signature = api.signMessage(transactionHash, privateKey);
```

#### Network Security

- **Use HTTPS**: Always use HTTPS endpoints for NAG communication
- **Certificate Pinning**: Consider implementing certificate pinning for Flutter apps
- **Verify Endpoints**: Ensure NAG endpoint URLs are from trusted sources
- **Rate Limiting**: Implement client-side rate limiting to prevent abuse
- **Timeout Handling**: Set appropriate timeouts for HTTP requests

```dart
import 'package:http/http.dart' as http;

// ✅ Good - uses HTTPS with timeout
final api = CircularAPI();
final client = http.Client();

try {
  final response = await client
      .get(Uri.parse('https://nag.circularlabs.io/NAG.php?cep='))
      .timeout(Duration(seconds: 10));
} finally {
  client.close();
}

// ❌ Never use: http:// (unencrypted)
```

#### Dependency Security

- Keep dependencies up to date
- Regularly check for vulnerabilities
- Review dependency changes before updating
- Use `dart pub outdated` to check for updates

```bash
# Check for outdated packages
dart pub outdated

# Update dependencies
dart pub upgrade

# Analyze code for issues
dart analyze
```

#### Flutter-Specific Security

For Flutter applications:

```dart
// ✅ Use debugPrint in production to avoid leaking sensitive data
debugPrint('Transaction: $transactionId');

// ✅ Disable debug mode in production builds
assert(() {
  // This code only runs in debug mode
  print('Debug mode enabled');
  return true;
}());

// ✅ Obfuscate your Flutter app builds
// flutter build apk --obfuscate --split-debug-info=/<directory>
// flutter build ios --obfuscate --split-debug-info=/<directory>
```

## Known Security Considerations

### Cryptographic Operations

This SDK uses:
- **PointyCastle** for cryptographic operations
- **secp256k1** elliptic curve (same as Bitcoin/Ethereum)
- **SHA256** hashing via the `crypto` package
- **ASN.1 encoding** for signatures

These are industry-standard cryptographic primitives. However:

- **Randomness**: Ensure your environment has sufficient entropy for key generation
- **Side-channel attacks**: Private keys should never be exposed to untrusted code
- **Secure Random**: PointyCastle uses Dart's secure random number generator

### Platform-Specific Considerations

#### Flutter Web
**⚠️ WARNING**: Flutter Web applications expose all code to the browser

- Never use private keys in Flutter Web applications
- Implement a backend API to handle signing
- Use server-side authentication
- Consider using wallet extensions or hardware wallets

#### Flutter Mobile (iOS/Android)
- Use platform-specific secure storage (Keychain/KeyStore)
- Implement proper authentication (biometrics, PIN)
- Enable code obfuscation in release builds
- Be cautious with clipboard operations

#### Pure Dart (Server-Side)
- More suitable for private key operations
- Ensure proper file permissions
- Use environment variables for secrets
- Implement proper logging without exposing secrets

### Dart SDK Version

- **Minimum Dart SDK 3.5.0** is required
- Keep Dart SDK updated to receive security patches
- Check your Dart version:

```bash
dart --version
```

### Type Safety

Dart's strong type system helps prevent many bugs:

```dart
// ✅ Use strong typing
String getAddress(Wallet wallet) {
  return wallet.address;
}

// ✅ Use null safety
String? maybeGetAddress(Wallet? wallet) {
  return wallet?.address;
}

// ✅ Avoid dynamic types when possible
// dynamic data = someFunction(); // Avoid this
```

## Security Advisories

Security advisories will be published at:
- [GitHub Security Advisories](https://github.com/circular-protocol/circular-dart/security/advisories)
- Release notes with `[SECURITY]` tag
- CHANGELOG.md with security section

## Bug Bounty Program

Currently, we do not have a formal bug bounty program. However:
- Significant vulnerabilities may be eligible for recognition
- Contributors will be credited in release notes (unless anonymity requested)
- We appreciate responsible disclosure

## Contact

For security concerns or questions:
- **Security Email**: security@circularlabs.io
- **General Support**: support@circularlabs.io
- **GitHub Issues**: For non-security bugs only

## Additional Resources

- [Dart Security Best Practices](https://dart.dev/guides/libraries/secure-apis)
- [Flutter Security](https://docs.flutter.dev/security)
- [Circular Protocol Documentation](https://circular-protocol.gitbook.io/standard-apis)

## Acknowledgments

We would like to thank the following individuals for responsibly disclosing security vulnerabilities:

*No vulnerabilities reported yet*

---

**Last Updated**: 2025-12-13
