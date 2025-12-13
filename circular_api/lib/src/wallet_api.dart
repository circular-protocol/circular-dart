/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This library is part of the Circular Protocol SDK for Dart.
/// It provides wallet operations for interacting with the Circular
/// Layer 1 Blockchain Protocol, including wallet checking, balance queries,
/// nonce retrieval, and wallet registration.
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis
///
/// Copyright: Circular Global Ledgers, Inc. - USA
/// License: Open Source for private and commercial use

library;

import 'dart:convert';
import 'package:crypto/crypto.dart';

import 'utils.dart';

/// Wallet API service for the Circular Protocol SDK.
/// Handles wallet-related operations on the blockchain.
class WalletApi {
  final String _nagUrl;
  final String _version;
  final Utils _utils;

  /// Creates a WalletApi instance with NAG configuration and utilities.
  WalletApi(this._nagUrl, this._version, this._utils);

  /// Checks if a wallet exists on a blockchain.
  /// 
  /// [blockchain] - The blockchain ID to check the wallet on
  /// [address] - The wallet address to check
  /// 
  /// Returns a map containing the API response.
  Future<Map<String, dynamic>> checkWallet(
      String blockchain, String address) async {
    final url = Uri.parse('${_nagUrl}Circular_CheckWallet_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Address": _utils.hexFix(address),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Gets a wallet from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID to get the wallet from
  /// [address] - The wallet address to get
  /// 
  /// Returns a map containing the API response.
  Future<Map<String, dynamic>> getWallet(
      String blockchain, String address) async {
    final url = Uri.parse('${_nagUrl}Circular_GetWallet_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Address": _utils.hexFix(address),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Gets the latest transaction for a wallet on a blockchain.
  /// 
  /// [blockchain] - The blockchain ID to query
  /// [address] - The wallet address
  /// 
  /// Returns a map containing the API response.
  Future<Map<String, dynamic>> getLatestTransaction(
      String blockchain, String address) async {
    final url = Uri.parse('${_nagUrl}Circular_GetLatestTransactions_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Address": _utils.hexFix(address),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Gets the balance of a wallet on a blockchain.
  /// 
  /// [blockchain] - The blockchain ID to query
  /// [address] - The wallet address
  /// [asset] - The asset to get the balance for (defaults to 'CIRX')
  /// 
  /// Returns the API response.
  Future<dynamic> getWalletBalance(
      String blockchain, String address, String asset) async {
    final url = Uri.parse('${_nagUrl}Circular_GetWalletBalance_');

    if (asset.isEmpty) {
      asset = 'CIRX';
    }

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Address": _utils.hexFix(address),
      "Asset": asset,
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Gets the nonce of a wallet on a blockchain.
  /// 
  /// [blockchain] - The blockchain ID to query
  /// [address] - The wallet address
  /// 
  /// Returns the nonce value.
  Future<dynamic> getWalletNonce(String blockchain, String address) async {
    final url = Uri.parse('${_nagUrl}Circular_GetWalletNonce_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Address": _utils.hexFix(address),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Registers a wallet on a desired blockchain.
  /// The same wallet can be registered on multiple blockchains.
  /// 
  /// [blockchain] - The blockchain ID to register on
  /// [publicKey] - The public key of the wallet to register
  /// [sendTransaction] - Function to call for sending the transaction
  /// 
  /// Returns the transaction response.
  Future<dynamic> registerWallet(
      String blockchain,
      String publicKey,
      Future<dynamic> Function(
        String id,
        String from,
        String to,
        String timestamp,
        String type,
        String payload,
        int nonce,
        String signature,
        String blockchain,
      ) sendTransaction) async {
    final from = sha256.convert(utf8.encode(_utils.hexFix(publicKey))).toString();
    final to = from;
    final nonce = 0;
    final type = "C_TYPE_REGISTERWALLET";
    final payloadObj = {
      "Action": "CP_REGISTERWALLET",
      "PublicKey": _utils.hexFix(publicKey),
    };
    final jsonStr = jsonEncode(payloadObj);
    final payload = _utils.stringToHex(jsonStr);
    final timestamp = _utils.formattedTimestamp;
    final signature = "";
    final ID = sha256
        .convert(utf8.encode(_utils.hexFix(blockchain) +
            from +
            to +
            payload +
            nonce.toString() +
            signature +
            timestamp))
        .toString();

    return await sendTransaction(
        ID, from, to, timestamp, type, payload, nonce, signature, blockchain);
  }
}
