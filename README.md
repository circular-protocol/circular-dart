# Circular Protocol - Dart SDK

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

The **Circular Protocol Dart SDK** is the official Dart library for seamless integration with the Circular blockchain ecosystem. This open-source SDK provides a comprehensive suite of tools for efficient and secure interaction with blockchain networks, managing wallets, assets, smart contracts, and more.

## 🔥 Key Features

- **Blockchain Interaction**: Connect and interact with Circular's blockchain networks
- **Smart Contracts**: Deploy, test, and interact with smart contracts
- **Wallet Management**: Create, retrieve, and manage blockchain wallets with balance tracking
- **Asset Management**: Issue and manage assets, handle transfers, and retrieve supply information
- **Domain Management**: Resolve blockchain domain names to wallet addresses
- **Transaction Management**: Send transactions, track status, and search the blockchain
- **Analytics**: Access blockchain performance data and insights
- **Cryptographic Helpers**: Built-in utilities for key generation, signing, and hashing
- **Dart Support**: Compatible with Dart 3.5+ and Flutter

```bash
dart pub add circular_api
```

## 🚀 Quick Start

```dart
import 'package:circular_api/circular_api.dart';

void main() async {
  // Initialize the API client
  final api = CircularApi();

  // Optional: Configure URL if not using default MainNet
  // api.nagUrl = 'https://nag.circularlabs.io/NAG.php?cep=';

  try {
    // Method: Positional parameters
    final result = await api.checkWallet(
      'MainNet',
      '0xd55872dbe508fd27445889b9d81bbc9411bb0f1353153a249f2fb34ef2690310',
    );

    print('Wallet response: $result');
  } catch (e) {
    print('API Error: $e');
  }
}
```

### Key Features

- **Facade Pattern**: Single entry point (`CircularApi`) for all operations
- **Auto-Preprocessing**: Hex values automatically normalized ('0x' prefix optional)
- **Version Auto-Injection**: No need to specify version in requests

## 📜 API Reference

The Circular Protocol Dart SDK provides **39 methods** across multiple categories for comprehensive blockchain interaction.

### Wallet Operations (5 methods)

- **`checkWallet`** - Verify wallet existence on the blockchain
- **`getWallet`** - Retrieve complete wallet details and metadata
- **`getLatestTransaction`** - Get recent wallet activity and transaction history
- **`getWalletBalance`** - Query current wallet balance across assets
- **`getWalletNonce`** - Get transaction nonce for the wallet

### Transaction Operations (6 methods)

- **`sendTransaction`** - Submit new transaction to the blockchain
- **`getPendingTransaction`** - Check transaction status in the mempool
- **`getTransactionByID`** - Query transaction by unique identifier
- **`getTransactionByNode`** - Query transactions by validator node
- **`getTransactionByAddress`** - Query all transactions for a wallet address
- **`getTransactionByDate`** - Query transactions within a date range

### Block Operations (4 methods)

- **`getBlock`** - Retrieve block data by block number or hash
- **`getBlockRange`** - Query multiple blocks within a range
- **`getBlockCount`** - Get current blockchain height (latest block number)
- **`getAnalytics`** - Retrieve blockchain performance metrics and analytics

### Contract Operations (3 methods)

- **`testContract`** - Validate smart contract logic before deployment
- **`callContract`** - Execute smart contract function call
- **`callContractWithPlainConsoleOutput`** - Execute contract and get raw console output

### Asset Operations (4 methods)

- **`getAssetList`** - List all available assets on the blockchain
- **`getAsset`** - Get detailed asset information and metadata
- **`getAssetSupply`** - Query total and circulating supply for an asset
- **`getVoucher`** - Retrieve voucher data and redemption details

### Domain Operations (1 method)

- **`getDomain`** - Query blockchain domain registry (resolve domain to address)

### Network Operations (1 method)

- **`getBlockchains`** - List all supported blockchain networks

---

### Cryptographic Helpers (5 methods)

- **`signMessage`** - Generate ECDSA secp256k1 signatures (DER format)
- **`verifySignature`** - Verify message signatures against public keys
- **`getPublicKey`** - Derive public key from private key (128 hex characters, uncompressed, no 0x04 prefix)
- **`getKeysFromString`** - Generate key pair from seed phrase
- **`getKeysFromListOfStrings`** - Generate key pair from list of seed words

**Implementation Details:**
- **Dart**: `pointycastle` + `crypto`

---

### Utility Helpers (2 methods)

- **`hexFix`** - Normalize hex strings (remove `0x` prefix if present)
- **`formattedTimestamp`** - Get current UTC timestamp in Circular Protocol format (`YYYY:MM:DD-HH:mm:ss`)

---

### Convenience Methods (1 method)

- **`registerWallet`** - Simplified wallet registration (wraps `sendTransaction`)

**Implementation:**
- Automatically derives `From` and `To` addresses via `SHA256(publicKey)`
- Constructs transaction payload: `{"Action": "CP_WALLET", "PublicKey": "..."}`
- Sets default values: `Nonce="00000000"`, `Type="C"`, `Signature="0000..."`
- Calculates transaction ID as SHA-256 hash of transaction fields
- Returns same response structure as `sendTransaction`

---

## 📊 Total Methods: 41

- **24** API Endpoint Methods
- **5** Cryptographic Helpers
- **2** Utility Helpers
- **4** Configuration Methods (get/set nagUrl, get/set nagKey)
- **1** Convenience Method

> **Note**: For detailed parameter types, response structures, and advanced usage examples, refer to the **[Dart SDK Documentation](https://circular-protocol.gitbook.io/circular-sdk/api-docs/dart)**.

## 🤝 Contributing

Contributions are welcome! Please see the [CONTRIBUTING.md](https://github.com/circular-protocol/circular-canonical/blob/main/CONTRIBUTING.md) file in the canonical repository for guidelines.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📚 Resources

- **[Dart SDK Documentation](https://circular-protocol.gitbook.io/circular-sdk/api-docs/dart)** - Complete API reference
- **[Circular Protocol Docs](https://circular-protocol.gitbook.io)** - Protocol documentation
- **[Circular Canonical](https://github.com/circular-protocol/circular-canonical)** - Single source of truth
- **[Package on Pub.dev](https://pub.dev/packages/circular_api)** - Official Dart package

## ℹ️ About

**Version**: 1.0.x
**License**: MIT
**Maintained**: Manually maintained to ensure compatibility with circular-js-npm while adding Dart enhancements

---

© 2025 Circular Global Ledgers, Inc. - Open source for private and commercial use
