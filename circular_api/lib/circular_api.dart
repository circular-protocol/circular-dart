///********************************************************************************
///                                                                             ///
///     CIRCULAR LAYER 1 BLOCKCHAIN PROTOCOL INTERFACE LIBRARY                  ///
///     License : Open Source for private and commercial use                    ///
///                                                                             ///
///     CIRCULAR GLOBAL LEDGERS, INC. - USA                                     ///
///                                                                             ///
///                                                                             ///
///     Version : 1.0.8                                                         ///
///     Package : 1.0.4                                                         ///
///                                                                             ///
///     Creation: 16/09/2024                                                    ///
///     Update  : 12/12/2024                                                    ///
///                                                                             ///
///      Originator: Danny De Novi                                              ///
///      Contributors: Gianluca De Novi, PhD                                    ///
///                                                                             ///
///*******************************************************************************///

/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This library defines the CircularApi class, which acts as the main
/// non-breaking Facade for the Circular Protocol SDK in Dart. It manages
/// configuration and delegates all public method calls to its internal,
/// modular components (WalletApi, ContractApi, BlockchainApi, TransactionApi,
/// CryptoService), ensuring backward compatibility for external users
/// interacting with the Circular Layer 1 Blockchain Protocol.
///
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis

// ignore_for_file: slash_for_doc_comments

library;

// Internal service imports
import 'src/utils.dart';
import 'src/crypto_service.dart';
import 'src/wallet_api.dart';
import 'src/blockchain_api.dart';
import 'src/contract_api.dart';
import 'src/transaction_api.dart';

/// The main non-breaking Facade for the Circular Protocol SDK.
/// All public methods delegate their logic to internal, modular classes.
class CircularApi {
  // --- Private State Variables ---
  String _nagKey = '';
  String _nagUrl = 'https://nag.circularlabs.io/NAG.php?cep=';
  final String _version = '1.0.8';
  final String _packageVersion = '1.0.4';

  // --- Internal Service Delegates ---
  late final Utils _utils;
  late final CryptoService _cryptoService;
  late final WalletApi _walletApi;
  late final BlockchainApi _blockchainApi;
  late final ContractApi _contractApi;
  late final TransactionApi _transactionApi;

  /// Creates a new CircularApi instance with all internal services initialized.
  CircularApi() {
    // Initialize shared utilities
    _utils = Utils.withDefaultClient();

    // Initialize internal modular components with dependency injection
    _cryptoService = CryptoService(_utils);
    _walletApi = WalletApi(_nagUrl, _version, _utils);
    _blockchainApi = BlockchainApi(_nagUrl, _version, _utils);
    _contractApi = ContractApi(_nagUrl, _version, _utils);
    _transactionApi = TransactionApi(_nagUrl, _version, _utils);
  }

  // --- Public Getters and Setters (Preserved API) ---

  set nagKey(String key) {
    _nagKey = key;
  }

  set nagUrl(String url) {
    _nagUrl = url;
    // Reinitialize services with new URL
    _walletApi = WalletApi(_nagUrl, _version, _utils);
    _blockchainApi = BlockchainApi(_nagUrl, _version, _utils);
    _contractApi = ContractApi(_nagUrl, _version, _utils);
    _transactionApi = TransactionApi(_nagUrl, _version, _utils);
  }

  String get nagKey => _nagKey;
  String get nagUrl => _nagUrl;
  String get version => _version;
  String get packageVersion => _packageVersion;

  // --- Utility Methods (Preserved Public API) ---

  /// Removes the '0x' prefix from a hex string if present.
  String hexFix(String hex) {
    return _utils.hexFix(hex);
  }

  /// Returns the current UTC timestamp in the format 'yyyy:MM:dd-HH:mm:ss'.
  String get formattedTimestamp => _utils.formattedTimestamp;

  // --- Cryptographic Methods (Delegated to CryptoService) ---

  /// Signs a message with a private key using ECDSA.
  String signMessage(String plainMessage, String privateKey) {
    return _cryptoService.signMessage(plainMessage, privateKey);
  }

  /// Generates a public key, private key, and address from a seed phrase.
  Map<String, String> getKeysFromString(String seedPhrase) {
    return _cryptoService.getKeysFromString(seedPhrase);
  }

  /// Generates keys from a list of strings (words).
  Map<String, String> getKeysFromListOfStrings(List<String> seedPhrase) {
    return _cryptoService.getKeysFromListOfStrings(seedPhrase);
  }

  /// Verifies a signature with a public key.
  bool verifySignature(String publicKey, String message, String signature) {
    return _cryptoService.verifySignature(publicKey, message, signature);
  }

  /// Gets the public key from a private key.
  String getPublicKey(String privateKey) {
    return _cryptoService.getPublicKey(privateKey);
  }

  // --- Wallet Methods (Delegated to WalletApi) ---

  /// Checks if a wallet exists on a blockchain.
  Future<Map<String, dynamic>> checkWallet(
      String blockchain, String address) async {
    return _walletApi.checkWallet(blockchain, address);
  }

  /// Gets a wallet from a blockchain.
  Future<Map<String, dynamic>> getWallet(
      String blockchain, String address) async {
    return _walletApi.getWallet(blockchain, address);
  }

  /// Gets the latest transaction for a wallet on a blockchain.
  Future<Map<String, dynamic>> getLatestTransaction(
      String blockchain, String address) async {
    return _walletApi.getLatestTransaction(blockchain, address);
  }

  /// Gets the balance of a wallet on a blockchain.
  Future<dynamic> getWalletBalance(
      String blockchain, String address, String asset) async {
    return _walletApi.getWalletBalance(blockchain, address, asset);
  }

  /// Gets the nonce of a wallet on a blockchain.
  Future<dynamic> getWalletNonce(String blockchain, String address) async {
    return _walletApi.getWalletNonce(blockchain, address);
  }

  /// Registers a wallet on a desired blockchain.
  Future<dynamic> registerWallet(String blockchain, String publicKey) async {
    return _walletApi.registerWallet(
        blockchain, publicKey, sendTransaction);
  }

  // --- Blockchain Methods (Delegated to BlockchainApi) ---

  /// Gets the list of available blockchains.
  Future<dynamic> getBlockchains() async {
    return _blockchainApi.getBlockchains();
  }

  /// Gets a block from a blockchain.
  Future<dynamic> getBlock(String blockchain, int blockNumber) async {
    return _blockchainApi.getBlock(blockchain, blockNumber);
  }

  /// Retrieves the blockchain block height.
  Future<dynamic> getBlockCount(String blockchain) async {
    return _blockchainApi.getBlockCount(blockchain);
  }

  /// Retrieves all blocks in a specified range.
  Future<dynamic> getBlockRange(String blockchain, int start, int end) async {
    return _blockchainApi.getBlockRange(blockchain, start, end);
  }

  /// Gets an asset from a blockchain.
  Future<dynamic> getAsset(String blockchain, String name) async {
    return _blockchainApi.getAsset(blockchain, name);
  }

  /// Gets the list of assets from a blockchain.
  Future<dynamic> getAssetList(String blockchain) async {
    return _blockchainApi.getAssetList(blockchain);
  }

  /// Gets the supply of an asset from a blockchain.
  Future<dynamic> getAssetSupply(String blockchain, String name) async {
    return _blockchainApi.getAssetSupply(blockchain, name);
  }

  /// Gets the domain from a blockchain.
  Future<dynamic> getDomain(String blockchain, String name) async {
    return _blockchainApi.getDomain(blockchain, name);
  }

  /// Gets a voucher from a blockchain.
  Future<dynamic> getVoucher(String blockchain, int code) async {
    return _blockchainApi.getVoucher(blockchain, code);
  }

  /// Gets analytics data from a blockchain.
  Future<dynamic> getAnalytics(String blockchain) async {
    return _blockchainApi.getAnalytics(blockchain);
  }

  // --- Contract Methods (Delegated to ContractApi) ---

  /// Tests a contract on a blockchain.
  Future<Map<String, dynamic>> testContract(
      String blockchain, String from, String project) async {
    return _contractApi.testContract(blockchain, from, project);
  }

  /// Calls a contract on a blockchain sending a function request.
  Future<Map<String, dynamic>> callContract(
      String blockchain, String from, String project, String request) async {
    return _contractApi.callContract(blockchain, from, project, request);
  }

  /// Calls a contract and returns the plain console output.
  Future<dynamic> callContractWithPlainConsoleOutput(
      String blockchain, String from, String project, String request) async {
    return _contractApi.callContractWithPlainConsoleOutput(
        blockchain, from, project, request);
  }

  // --- Transaction Methods (Delegated to TransactionApi) ---

  /// Sends a transaction to a blockchain.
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
    return _transactionApi.sendTransaction(
        id, from, to, timestamp, type, payload, nonce, signature, blockchain);
  }

  /// Searches a transaction by ID between the pending transactions.
  Future<dynamic> getPendingTransaction(String blockchain, String TxID) async {
    return _transactionApi.getPendingTransaction(blockchain, TxID);
  }

  /// Searches a Transaction by its ID.
  Future<dynamic> getTransactionByID(
      String blockchain, String TxID, int start, int end) async {
    return _transactionApi.getTransactionByID(blockchain, TxID, start, end);
  }

  /// Searches all transactions broadcasted by a specified node.
  Future<dynamic> getTransactionByNode(
      String blockchain, String nodeID, int start, int end) async {
    return _transactionApi.getTransactionByNode(blockchain, nodeID, start, end);
  }

  /// Searches all transactions by a specified address.
  Future<dynamic> getTransactionByAddress(
      String blockchain, String address, int start, int end) async {
    return _transactionApi.getTransactionByAddress(
        blockchain, address, start, end);
  }

  /// Searches transactions by address within a date range.
  Future<dynamic> getTransactionByDate(String blockchain, String address,
      String startDate, String endDate) async {
    return _transactionApi.getTransactionByDate(
        blockchain, address, startDate, endDate);
  }
}
