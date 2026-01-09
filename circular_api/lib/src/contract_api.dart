/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This library is part of the Circular Protocol SDK for Dart.
/// It provides smart contract operations for interacting with the Circular
/// Layer 1 Blockchain Protocol, including contract testing and invocation.
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis
///
/// Copyright: Circular Global Ledgers, Inc. - USA
/// License: Open Source for private and commercial use

library;

import 'dart:convert';

import 'utils.dart';

/// Contract API service for the Circular Protocol SDK.
/// Handles smart contract testing and invocation.
class ContractApi {
  final String _nagUrl;
  final String _version;
  final Utils _utils;

  /// Creates a ContractApi instance with NAG configuration and utilities.
  ContractApi(this._nagUrl, this._version, this._utils);

  /// Tests a contract on a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  /// [from] - The address of the contract's owner (developer)
  /// [project] - The address of the project
  Future<Map<String, dynamic>> testContract(
      String blockchain, String from, String project) async {
    final url = Uri.parse('${_nagUrl}Circular_TestContract_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "From": _utils.hexFix(from),
      "Timestamp": _utils.formattedTimestamp,
      "Project": _utils.stringToHex(project),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Calls a contract on a blockchain sending a function request.
  /// 
  /// [blockchain] - The blockchain ID
  /// [from] - The address of the contract's owner (developer)
  /// [project] - The address of the project
  /// [request] - The request to send to the contract
  Future<Map<String, dynamic>> callContract(
      String blockchain, String from, String project, String request) async {
    final url = Uri.parse('${_nagUrl}Circular_CallContract_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "From": _utils.hexFix(from),
      "Address": _utils.hexFix(project),
      "Request": _utils.stringToHex(request),
      "Timestamp": _utils.formattedTimestamp,
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Calls a contract and returns the plain console output.
  /// 
  /// [blockchain] - The blockchain ID
  /// [from] - The address of the contract's owner (developer)
  /// [project] - The address of the project
  /// [request] - The request to send to the contract
  Future<dynamic> callContractWithPlainConsoleOutput(
      String blockchain, String from, String project, String request) async {
    final result = await callContract(blockchain, from, project, request);

    final decodedResponse = result["Response"];
    final output = _utils.hexToString(
        jsonDecode(_utils.hexToString(decodedResponse))["_Console_Output"]);

    return output;
  }
}
