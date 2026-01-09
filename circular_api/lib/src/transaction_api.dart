/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This library is part of the Circular Protocol SDK for Dart.
/// It provides transaction operations for interacting with the Circular
/// Layer 1 Blockchain Protocol, including transaction submission and querying.
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis
///
/// Copyright: Circular Global Ledgers, Inc. - USA
/// License: Open Source for private and commercial use

library;

import 'dart:convert';

import 'utils.dart';

/// Transaction API service for the Circular Protocol SDK.
/// Handles transaction submission and query operations.
class TransactionApi {
  final String _nagUrl;
  final String _version;
  final Utils _utils;

  /// Creates a TransactionApi instance with NAG configuration and utilities.
  TransactionApi(this._nagUrl, this._version, this._utils);

  /// Sends a transaction to a blockchain.
  /// 
  /// [id] - The ID of the transaction
  /// [from] - The address of the sender
  /// [to] - The address of the receiver
  /// [timestamp] - The timestamp of the transaction
  /// [type] - The type of the transaction
  /// [payload] - The payload of the transaction in hex format
  /// [nonce] - The nonce of the transaction
  /// [signature] - The signature of the transaction in hex format
  /// [blockchain] - The blockchain to send the transaction to
  Future<dynamic> sendTransaction(
      String id,
      String from,
      String to,
      String timestamp,
      String type,
      String payload,
      int nonce,
      String signature,
      String blockchain) async {
    final url = Uri.parse('${_nagUrl}Circular_AddTransaction_');

    final hashedPayload = _utils.stringToHex(jsonEncode(payload));

    final data = {
      "ID": _utils.hexFix(id),
      "From": _utils.hexFix(from),
      "To": _utils.hexFix(to),
      "Timestamp": timestamp,
      "Payload": _utils.hexFix(hashedPayload),
      "Nonce": nonce.toString(),
      "Signature": _utils.hexFix(signature),
      "Blockchain": _utils.hexFix(blockchain),
      "Type": type,
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Searches a transaction by ID between the pending transactions.
  /// 
  /// [blockchain] - The blockchain ID
  /// [txID] - The ID of the transaction
  Future<dynamic> getPendingTransaction(String blockchain, String txID) async {
    final url = Uri.parse('${_nagUrl}Circular_GetPendingTransaction_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "ID": _utils.hexFix(txID),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Searches a Transaction by its ID in pending transactions and blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  /// [txID] - The ID of the transaction
  /// [start] - The start block number
  /// [end] - The end block number
  Future<dynamic> getTransactionByID(
      String blockchain, String txID, int start, int end) async {
    final url = Uri.parse('${_nagUrl}Circular_GetTransactionbyID_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "ID": _utils.hexFix(txID),
      "Start": start.toString(),
      "End": end.toString(),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Searches all transactions broadcasted by a specified node.
  /// 
  /// [blockchain] - The blockchain ID
  /// [nodeID] - The ID of the node
  /// [start] - The start block number
  /// [end] - The end block number
  Future<dynamic> getTransactionByNode(
      String blockchain, String nodeID, int start, int end) async {
    final url = Uri.parse('${_nagUrl}Circular_GetTransactionbyNode_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "NodeID": _utils.hexFix(nodeID),
      "Start": start.toString(),
      "End": end.toString(),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Searches all transactions by a specified address.
  /// 
  /// [blockchain] - The blockchain ID
  /// [address] - The address
  /// [start] - The start block number
  /// [end] - The end block number
  Future<dynamic> getTransactionByAddress(
      String blockchain, String address, int start, int end) async {
    final url = Uri.parse('${_nagUrl}Circular_GetTransactionbyAddress_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Address": _utils.hexFix(address),
      "Start": start.toString(),
      "End": end.toString(),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Searches transactions by address within a date range.
  /// 
  /// [blockchain] - The blockchain ID
  /// [address] - The address
  /// [startDate] - The start date
  /// [endDate] - The end date
  Future<dynamic> getTransactionByDate(String blockchain, String address,
      String startDate, String endDate) async {
    final url = Uri.parse('${_nagUrl}Circular_GetTransactionbyDate_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Address": _utils.hexFix(address),
      "StartDate": startDate,
      "EndDate": endDate,
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }
}
