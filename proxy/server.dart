import 'dart:io';
import 'dart:convert';
import '../circular_api/lib/circular_api.dart';

const int PORT = 8081;

void main() async {
  // Initialize SDK
  final api = CircularApi();
  
  final server = await HttpServer.bind(InternetAddress.anyIPv4, PORT);
  print('Dart SDK Adapter listening on port $PORT');

  await for (HttpRequest request in server) {
    try {
      // Handle CORS preflight
      if (request.method == 'OPTIONS') {
        _addCorsHeaders(request.response);
        request.response.statusCode = HttpStatus.ok;
        await request.response.close();
        continue;
      }

      // Extract CEP action
      final cep = request.uri.queryParameters['cep'];
      if (cep == null || cep.isEmpty) {
        request.response.statusCode = HttpStatus.badRequest;
        request.response.write('Missing cep query parameter');
        await request.response.close();
        continue;
      }

      // Parse JSON body
      final content = await utf8.decoder.bind(request).join();
      Map<String, dynamic> args = {};
      if (content.isNotEmpty) {
        try {
          args = jsonDecode(content);
        } catch (e) {
          request.response.statusCode = HttpStatus.badRequest;
          request.response.write('Invalid JSON body');
          await request.response.close();
          continue;
        }
      }

      dynamic result;

      switch (cep) {
        case 'Circular_CheckWallet_':
          result = await api.checkWallet(args['Blockchain'], args['Address']);
          break;
        case 'Circular_GetWallet_':
          result = await api.getWallet(args['Blockchain'], args['Address']);
          break;
        case 'Circular_GetWalletNonce_':
          result = await api.getWalletNonce(args['Blockchain'], args['Address']);
          break;
        case 'Circular_GetLatestTransactions_':
          // Note: Dart SDK uses getLatestTransaction (singular) in facade?
          // Let's check the file view from Step 326.
          // Line 145: Future<Map<String, dynamic>> getLatestTransaction(
          result = await api.getLatestTransaction(args['Blockchain'], args['Address']);
          break;
        case 'Circular_GetWalletBalance_':
          result = await api.getWalletBalance(args['Blockchain'], args['Address'], args['Asset']);
          break;
        case 'Circular_AddTransaction_':
          result = await api.sendTransaction(
            args['ID'], args['From'], args['To'], args['Timestamp'],
            args['Type'], args['Payload'], int.parse(args['Nonce']), args['Signature'],
            args['Blockchain']
          );
          break;
        case 'Circular_GetBlock_':
          result = await api.getBlock(args['Blockchain'], int.parse(args['BlockNumber']));
          break;
        case 'Circular_GetBlockHeight_':
          result = await api.getBlockCount(args['Blockchain']);
          break;
        case 'Circular_GetBlockRange_':
          result = await api.getBlockRange(args['Blockchain'], int.parse(args['Start']), int.parse(args['End']));
          break;
        case 'Circular_GetAssetList_':
          result = await api.getAssetList(args['Blockchain']);
          break;
        case 'Circular_GetAsset_':
          result = await api.getAsset(args['Blockchain'], args['AssetName']);
          break;
        case 'Circular_GetAssetSupply_':
          result = await api.getAssetSupply(args['Blockchain'], args['AssetName']);
          break;
        case 'Circular_ResolveDomain_':
          result = await api.getDomain(args['Blockchain'], args['Domain']);
          break;
        case 'Circular_GetVoucher_':
          result = await api.getVoucher(args['Blockchain'], int.parse(args['Code']));
          break;
        case 'Circular_GetAnalytics_':
          result = await api.getAnalytics(args['Blockchain']);
          break;
        case 'Circular_GetPendingTransaction_':
          result = await api.getPendingTransaction(args['Blockchain'], args['ID']);
          break;
        case 'Circular_GetTransactionbyID_':
          result = await api.getTransactionByID(args['Blockchain'], args['ID'], int.parse(args['Start']), int.parse(args['End']));
          break;
        case 'Circular_GetTransactionbyNode_':
          result = await api.getTransactionByNode(args['Blockchain'], args['NodeID'], int.parse(args['Start']), int.parse(args['End']));
          break;
        case 'Circular_GetTransactionbyAddress_':
          result = await api.getTransactionByAddress(args['Blockchain'], args['Address'], int.parse(args['Start']), int.parse(args['End']));
          break;
        case 'Circular_GetTransactionbyDate_':
          result = await api.getTransactionByDate(args['Blockchain'], args['Address'], args['StartDate'], args['EndDate']);
          break;
        case 'Circular_TestContract_':
          result = await api.testContract(args['Blockchain'], args['From'], args['Project']);
          break;
        case 'Circular_CallContract_':
          result = await api.callContract(args['Blockchain'], args['From'], args['Address'], args['Request']);
          break;
        default:
          request.response.statusCode = HttpStatus.badRequest;
          request.response.write('Unknown action: $cep');
          await request.response.close();
          continue;
      }

      // Send response
      request.response.headers.contentType = ContentType.json;
      _addCorsHeaders(request.response);
      request.response.write(jsonEncode(result));
      await request.response.close();

    } catch (e) {
      print('Adapter Error: $e');
      request.response.statusCode = HttpStatus.internalServerError;
      _addCorsHeaders(request.response);
      request.response.write(jsonEncode({'error': e.toString()}));
      await request.response.close();
    }
  }
}

void _addCorsHeaders(HttpResponse response) {
  response.headers.add('Access-Control-Allow-Origin', '*');
  response.headers.add('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
  response.headers.add('Access-Control-Allow-Headers', 'Content-Type');
}
