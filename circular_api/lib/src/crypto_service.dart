/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This library is part of the Circular Protocol SDK for Dart.
/// It provides cryptographic operations for interacting with the Circular
/// Layer 1 Blockchain Protocol, including ECDSA signing, key generation,
/// and signature verification using the secp256k1 curve.
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis
///
/// Copyright: Circular Global Ledgers, Inc. - USA
/// License: Open Source for private and commercial use

library;

import 'dart:convert';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:hex/hex.dart';
import 'package:pointycastle/export.dart';
import 'package:asn1lib/asn1lib.dart';

import 'utils.dart';

/// Cryptographic service for the Circular Protocol SDK.
/// Handles message signing, key generation, and signature verification.
class CryptoService {
  final Utils _utils;

  /// Creates a CryptoService instance with the provided Utils dependency.
  CryptoService(this._utils);

  // --- Private Helper Methods ---

  static BigInt _decodeBigInt(List<int> bytes) {
    BigInt result = BigInt.from(0);
    for (int i = 0; i < bytes.length; i++) {
      result += BigInt.from(bytes[bytes.length - i - 1]) << (8 * i);
    }
    return result;
  }

  static BigInt _byteToBigInt(Uint8List bigIntBytes) {
    return _decodeBigInt(bigIntBytes);
  }

  String _uint8ListToHex(Uint8List input) {
    return HEX.encode(input);
  }

  void _throwError(String message) {
    throw Exception(message);
  }

  // --- Public API Methods ---

  /// Signs a message with a private key using ECDSA.
  /// 
  /// [plainMessage] - The message to sign
  /// [privateKey] - The private key in hex format (64-66 characters)
  /// 
  /// Returns the DER-encoded signature in hex format.
  String signMessage(String plainMessage, String privateKey) {
    if (privateKey.length < 64) {
      _throwError("Invalid private key length");
    }

    if (privateKey.length > 66) {
      _throwError("Invalid private key length");
    }

    String remove0x = _utils.hexFix(privateKey);

    // Hash the message to sign with SHA256
    Uint8List msgHash =
        sha256.convert(utf8.encode(plainMessage)).bytes as Uint8List;

    // Create a private key object from the private key string provided
    Uint8List key = Uint8List.fromList(HEX.decode(remove0x));
    ECPrivateKey pk =
        ECPrivateKey(_byteToBigInt(key), ECDomainParameters("secp256k1"));

    // Create a signer object and initialize with the private key object
    ECDSASigner ecdsaSigner = ECDSASigner(null, HMac(SHA256Digest(), 64));

    // Normalize the signer object for deterministic signatures
    NormalizedECDSASigner necdsaSigner = NormalizedECDSASigner(ecdsaSigner);

    // Initialize the signer object with the private key
    necdsaSigner.init(true, PrivateKeyParameter(pk));

    // Generate the signature
    ECSignature signature =
        necdsaSigner.generateSignature(msgHash) as ECSignature;

    // Encode the signature to DER format
    ASN1Sequence seq = ASN1Sequence();
    seq.add(ASN1Integer(signature.r));
    seq.add(ASN1Integer(signature.s));
    Uint8List derEncodedSignature = seq.encodedBytes;

    // Convert the DER-encoded signature to a hex string
    String hexSignature = HEX.encode(derEncodedSignature);

    return hexSignature;
  }

  /// Generates a public key, private key, and address from a seed phrase.
  /// 
  /// [seedPhrase] - A space-separated string of words
  /// 
  /// Returns a map containing 'publicKey', 'privateKey', 'address', and 'seedPhrase'.
  Map<String, String> getKeysFromString(String seedPhrase) {
    final String seed = seedPhrase.split(' ').join(' ');

    // Calculate the SHA-256 hash of the seed phrase
    final Uint8List seedHash =
        sha256.convert(utf8.encode(seed)).bytes as Uint8List;

    // Use PointyCastle to generate a private key from the secp256k1 curve
    final ECDomainParameters params = ECDomainParameters('secp256k1');
    final ECPrivateKey privateKey = ECPrivateKey(
        BigInt.parse(_uint8ListToHex(seedHash), radix: 16), params);

    // Obtain the public key from the private key
    final ECPublicKey publicKey = ECPublicKey(params.G * privateKey.d!, params);

    // Convert the public key to uncompressed format
    final String publicKeyHex = _uint8ListToHex(publicKey.Q!.getEncoded(false));
    final String privateKeyHex = _uint8ListToHex(seedHash);

    // Calculate the address from the public key using SHA-256
    final Uint8List addressHash =
        sha256.convert(utf8.encode(publicKeyHex)).bytes as Uint8List;

    return {
      'publicKey': publicKeyHex,
      'privateKey': privateKeyHex,
      'address': _uint8ListToHex(addressHash),
      'seedPhrase': seedPhrase
    };
  }

  /// Generates keys from a list of strings (words).
  /// 
  /// [seedPhrase] - A list of words that form the seed phrase
  /// 
  /// Returns a map containing 'publicKey', 'privateKey', 'address', and 'seedPhrase'.
  Map<String, String> getKeysFromListOfStrings(List<String> seedPhrase) {
    final String seed = seedPhrase.join(' ');
    return getKeysFromString(seed);
  }

  /// Verifies a signature with a public key.
  /// 
  /// [publicKey] - The public key in hex format (130 characters)
  /// [message] - The original message that was signed
  /// [signature] - The DER-encoded signature in hex format
  /// 
  /// Returns true if the signature is valid, false otherwise.
  bool verifySignature(String publicKey, String message, String signature) {
    if (publicKey.length != 130) {
      _throwError("Invalid public key length");
    }

    // Remove the 0x prefix from the public key
    String remove0x = _utils.hexFix(publicKey);

    // Hash the message to verify with SHA256
    Uint8List msgHash = sha256.convert(utf8.encode(message)).bytes as Uint8List;

    // Create a public key object from the public key string provided
    Uint8List key = Uint8List.fromList(HEX.decode(remove0x));

    // Create a public key object with secp256k1 curve parameters
    ECPublicKey pk = ECPublicKey(
        ECDomainParameters("secp256k1").curve.decodePoint(key) as ECPoint,
        ECDomainParameters("secp256k1"));

    // Create a signer object and initialize with the public key object
    ECDSASigner ecdsaSigner = ECDSASigner(null, HMac(SHA256Digest(), 64));
    NormalizedECDSASigner necdsaSigner = NormalizedECDSASigner(ecdsaSigner);
    necdsaSigner.init(false, PublicKeyParameter(pk));

    // Decode the signature from hex to bytes
    Uint8List signatureBytes = Uint8List.fromList(HEX.decode(signature));

    // Decode the signature from DER format
    ASN1Sequence seq = ASN1Sequence.fromBytes(signatureBytes);
    ECSignature ecsignature = ECSignature(
        (seq.elements[0] as ASN1Integer).valueAsBigInteger,
        (seq.elements[1] as ASN1Integer).valueAsBigInteger);

    // Verify the signature
    return necdsaSigner.verifySignature(msgHash, ecsignature);
  }

  /// Gets the public key from a private key.
  /// 
  /// [privateKey] - The private key in hex format (64-66 characters)
  /// 
  /// Returns the uncompressed public key in hex format.
  String getPublicKey(String privateKey) {
    if (privateKey.length < 64) {
      _throwError("Invalid private key length");
    }

    if (privateKey.length > 66) {
      _throwError("Invalid private key length");
    }

    // Remove the 0x prefix from the private key
    String remove0x = _utils.hexFix(privateKey);

    // Decode the private key from hex to bytes
    Uint8List key = Uint8List.fromList(HEX.decode(remove0x));

    // Create a domain parameter object with the secp256k1 curve
    final domainParams = ECDomainParameters('secp256k1');
    final privateKeyBigInt = _byteToBigInt(key);
    final ecPrivateKey = ECPrivateKey(privateKeyBigInt, domainParams);

    // Create a public key object from the private key object
    final ecPublicKey =
        ECPublicKey(domainParams.G * ecPrivateKey.d, domainParams);

    // Convert the public key to hex format and return it
    return _uint8ListToHex(ecPublicKey.Q!.getEncoded(false));
  }
}
