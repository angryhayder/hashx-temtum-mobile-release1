import 'dart:convert';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/models/history/reservation_history_model.dart';
import 'package:tourist/models/order/order_model.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class OrdersService {
  Future<List<OrderModel>> getOrdersHistory() async {
    final result = await ApiClient.get(
        Endpoints.ordersHistory, isAuthRequired: true);
    final data = json.decode(result.body);
    if (result.statusCode == 200) {
      return List.from(data['result'])
          .map((e) => OrderModel.fromJson(e))
          .toList();
    } else {
      throw AppException(errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<List<ReservationModel>> getReservationHistory() async {
    final result = await ApiClient.get(
        Endpoints.reservationHistory, isAuthRequired: true);
    final data = json.decode(result.body);
    if (result.statusCode == 200) {
      return List.from(data['result'])
          .map((e) => ReservationModel.fromJson(e))
          .toList();
    } else {
      throw AppException(errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

}
