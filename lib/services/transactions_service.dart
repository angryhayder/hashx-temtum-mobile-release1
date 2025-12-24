import 'dart:convert';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/models/transaction/transaction.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class TransactionsService {
  Future<List<Transaction>> getTransactions(int page) async {
    final result = await ApiClient.get(
      Endpoints.transactions(page),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(data['result']).map((e) {
        return Transaction.fromJson(e);
      }).toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }
}
