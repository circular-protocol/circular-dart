/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This library is part of the Circular Protocol SDK for Dart.
/// It provides shared utility functions for interacting with the Circular
/// Layer 1 Blockchain Protocol. These utilities handle hex encoding/decoding,
/// timestamp formatting, and common HTTP request patterns.
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis
///
/// Copyright: Circular Global Ledgers, Inc. - USA
/// License: Open Source for private and commercial use

library;

import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:hex/hex.dart';
import 'package:http/http.dart' as http;

/// Shared utility class for the Circular Protocol SDK.
/// Contains helper functions used across all API modules.
class Utils {
  final http.Client _httpClient;

  /// Creates a Utils instance with an HTTP client for making requests.
  Utils(this._httpClient);

  /// Creates a Utils instance with a default HTTP client.
  factory Utils.withDefaultClient() => Utils(http.Client());

  /// Removes the '0x' prefix from a hex string if present.
  /// 
  /// Example:
  /// ```dart
  /// hexFix('0x1234') // returns '1234'
  /// hexFix('1234')   // returns '1234'
  /// ```
  String hexFix(String hex) {
    return hex.startsWith("0x") ? hex.substring(2) : hex;
  }

  /// Returns the current UTC timestamp in the format 'yyyy:MM:dd-HH:mm:ss'.
  String get formattedTimestamp {
    final now = DateTime.now().toUtc();
    final formatter = DateFormat('yyyy:MM:dd-HH:mm:ss');
    return formatter.format(now);
  }

  /// Converts a plain string to its hex representation.
  String stringToHex(String input) {
    final bytes = utf8.encode(input);
    return HEX.encode(bytes);
  }

  /// Converts a hex string to its plain string representation.
  String hexToString(String input) {
    final bytes = HEX.decode(hexFix(input));
    return utf8.decode(bytes);
  }

  /// Sends a POST request to the NAG API endpoint.
  /// 
  /// [url] - The full URL to send the request to
  /// [data] - The JSON data to send in the request body
  /// 
  /// Returns the decoded JSON response or an error map.
  Future<dynamic> sendRequest(Uri url, Map<String, dynamic> data) async {
    final headers = {'Content-Type': 'application/json'};
    final body = jsonEncode(data);

    final response = await _httpClient.post(url, headers: headers, body: body);

    if (response.statusCode != 200) {
      try {
        return jsonDecode(response.body);
      } catch (e) {
        return {'error': 'Network response was not ok'};
      }
    }

    return jsonDecode(response.body);
  }

  /// Closes the HTTP client. Call when done with the Utils instance.
  void close() {
    _httpClient.close();
  }
}
