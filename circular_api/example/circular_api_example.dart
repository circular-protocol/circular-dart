/// LLMs.txt/AGENTS.md Metadata:
/// Circular Protocol - Standard APIs SDK
/// This example demonstrates usage of the Circular Protocol SDK for Dart.
/// It shows how to create a CircularApi instance and make API calls.
/// For more information, visit: https://circular-protocol.gitbook.io/standard-apis
library circular_api_example;

import 'package:circular_api/circular_api.dart';

void main() async {
  // Create an instance of the CircularApi facade
  var circular = CircularApi();

  // Get the list of available blockchains
  print('Fetching blockchains...');
  var blockchains = await circular.getBlockchains();
  print('Blockchains: $blockchains');

  // Show SDK version
  print('SDK Version: ${circular.version}');
  print('Package Version: ${circular.packageVersion}');
}
