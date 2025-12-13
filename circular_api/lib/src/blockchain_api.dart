/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This library is part of the Circular Protocol SDK for Dart.
/// It provides blockchain query operations for interacting with the Circular
/// Layer 1 Blockchain Protocol, including block retrieval, asset queries,
/// domain resolution, and analytics.
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis
///
/// Copyright: Circular Global Ledgers, Inc. - USA
/// License: Open Source for private and commercial use

library;

import 'utils.dart';

part 'blockchain/block.dart';
part 'blockchain/asset.dart';
part 'blockchain/domain.dart';
part 'blockchain/voucher.dart';
part 'blockchain/analytics.dart';

/// Blockchain API service for the Circular Protocol SDK.
/// Handles blockchain query operations.
class BlockchainApi {
  final String _nagUrl;
  final String _version;
  final Utils _utils;

  /// Creates a BlockchainApi instance with NAG configuration and utilities.
  BlockchainApi(this._nagUrl, this._version, this._utils);
}
