import 'dart:convert';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/models/payment_method/payment_method.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class PaymentMethodsService {
  Future<List<PaymentMethod>> getPaymentMethods() async {
    final result = await ApiClient.get(Endpoints.paymentMethods, isAuthRequired: true);

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(data['result']).map((e) => PaymentMethod.fromJson(e)).toList();
    } else {
      throw AppException(errorCode: result.statusCode, message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<String?> addPaymentMethod() async {
    final result = await ApiClient.post(Endpoints.paymentMethods, isAuthRequired: true);

    final data = json.decode(result.body) as Map<String, dynamic>;

    if (result.statusCode == 201) {
      return data['result']['client_secret'];
    } else {
      throw AppException(errorCode: result.statusCode, message: data['error'] ?? "Unknown Error!");
    }
  }
}
