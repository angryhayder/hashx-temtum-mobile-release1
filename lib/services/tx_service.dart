import 'dart:convert';
import 'package:tourist/data/app_exception.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class TxService {
  Future<String> purchase({required double amount, required String paymentMethodId}) async {


    final result = await ApiClient.post(
      Endpoints.purchase,
      isAuthRequired: true,
      body: {"amount": amount, "payment_method_id": paymentMethodId},
    );

    final data = json.decode(result.body) as Map<String, dynamic>;

    if (result.statusCode == 201) {
      return data['result']['client_secret'];
    } else {
      throw AppException(errorCode: result.statusCode, message: data['error'] ?? "Unknown Error!");
    }
  }
}
