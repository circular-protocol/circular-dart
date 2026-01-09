/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This file, 'block.dart', is part of the Circular Protocol Dart SDK.
/// Module: blockchain/block
/// Purpose: Handles block operations.

part of '../blockchain_api.dart';

extension BlockMethods on BlockchainApi {
  /// Gets the list of available blockchains.
  Future<dynamic> getBlockchains() async {
    final url = Uri.parse('${_nagUrl}Circular_GetBlockchains_');
    final data = <String, dynamic>{};
    return await _utils.sendRequest(url, data);
  }

  /// Gets a block from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  /// [blockNumber] - The block number to retrieve
  Future<dynamic> getBlock(String blockchain, int blockNumber) async {
    final url = Uri.parse('${_nagUrl}Circular_GetBlock_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "BlockNumber": blockNumber.toString(),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Retrieves the blockchain block height.
  /// 
  /// [blockchain] - The blockchain ID
  Future<dynamic> getBlockCount(String blockchain) async {
    final url = Uri.parse('${_nagUrl}Circular_GetBlockHeight_');

    final data = {"Blockchain": _utils.hexFix(blockchain), "Version": _version};

    return await _utils.sendRequest(url, data);
  }

  /// Retrieves all blocks in a specified range.
  /// 
  /// [blockchain] - The blockchain ID
  /// [start] - The start block number
  /// [end] - The end block number (if 0, start is number of blocks from the last)
  Future<dynamic> getBlockRange(String blockchain, int start, int end) async {
    final url = Uri.parse('${_nagUrl}Circular_GetBlockRange_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "Start": start.toString(),
      "End": end.toString(),
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }
}
