/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This file, 'voucher.dart', is part of the Circular Protocol Dart SDK.
/// Module: blockchain/voucher
/// Purpose: Handles voucher operations.

part of '../blockchain_api.dart';

extension VoucherMethods on BlockchainApi {
  /// Gets a voucher from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  /// [code] - The voucher code
  Future<dynamic> getVoucher(String blockchain, int code) async {
    final url = Uri.parse('${_nagUrl}Circular_GetVoucher_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "AssetName": code.toString(),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }
}
