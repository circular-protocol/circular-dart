/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This file, 'domain.dart', is part of the Circular Protocol Dart SDK.
/// Module: blockchain/domain
/// Purpose: Handles domain resolution operations.

part of '../blockchain_api.dart';

extension DomainMethods on BlockchainApi {
  /// Gets the domain from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  /// [name] - The domain name
  Future<dynamic> getDomain(String blockchain, String name) async {
    final url = Uri.parse('${_nagUrl}Circular_ResolveDomain_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Domain": name,
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }
}
