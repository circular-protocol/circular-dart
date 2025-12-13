/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This file, 'asset.dart', is part of the Circular Protocol Dart SDK.
/// Module: blockchain/asset
/// Purpose: Handles asset operations.

part of '../blockchain_api.dart';

extension AssetMethods on BlockchainApi {
  /// Gets an asset from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  /// [name] - The name of the asset
  Future<dynamic> getAsset(String blockchain, String name) async {
    final url = Uri.parse('${_nagUrl}Circular_GetAsset_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "AssetName": name,
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }

  /// Gets the list of assets from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  Future<dynamic> getAssetList(String blockchain) async {
    final url = Uri.parse('${_nagUrl}Circular_GetAssetList_');

    final data = {"Blockchain": _utils.hexFix(blockchain), "Version": _version};

    return await _utils.sendRequest(url, data);
  }

  /// Gets the supply of an asset from a blockchain.
  /// 
  /// [blockchain] - The blockchain ID
  /// [name] - The asset name
  Future<dynamic> getAssetSupply(String blockchain, String name) async {
    final url = Uri.parse('${_nagUrl}Circular_GetAssetSupply_');

    final data = {
      "Blockchain": _utils.hexFix(blockchain),
      "AssetName": name,
      "Version": _version
    };

    return await _utils.sendRequest(url, data);
  }
}
