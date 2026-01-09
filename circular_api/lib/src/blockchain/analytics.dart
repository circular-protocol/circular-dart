/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This file, 'analytics.dart', is part of the Circular Protocol Dart SDK.
/// Module: blockchain/analytics
/// Purpose: Handles analytics operations.

part of '../blockchain_api.dart';

extension AnalyticsMethods on BlockchainApi {
  /// Gets analytics data from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  Future<dynamic> getAnalytics(String blockchain) async {
    final url = Uri.parse('${_nagUrl}Circular_GetAnalytics_');

    final data = {"Blockchain": _utils.hexFix(blockchain), "Version": _version};

    return await _utils.sendRequest(url, data);
  }
}
