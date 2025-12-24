import 'dart:convert';

import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/models/transaction_receipt/transaction_receipt.dart';

import '../models/app_exception.dart';
import '../models/product/product_model.dart';
import '../utils/api_client.dart';
import '../utils/endpoints.dart';

class WalletService {
  Future<List<ProductModel>> getProducts(String filter) async {
    final result = await ApiClient.get(
      Endpoints.products(filter),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);
    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((product) => ProductModel.fromJson(product))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<RestaurantServiceModel>> getServices(String filter) async {
    final result = await ApiClient.get(
      Endpoints.services(filter),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);
    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((service) => RestaurantServiceModel.fromJson(service))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<TransactionReceipt> getTransactionReceipt(int txnId) async {
    final result = await ApiClient.get(
      Endpoints.transactionReceipt(txnId),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 201) {
      return TransactionReceipt.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }
}
