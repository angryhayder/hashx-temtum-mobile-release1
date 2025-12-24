import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/history/reservation_history_model.dart';
import 'package:tourist/models/order/order_model.dart';
import 'package:tourist/services/orders_service.dart';

class HistoryProvider with ChangeNotifier {
  final _ordersService = GetIt.I.get<OrdersService>();
  List<OrderModel> orders = [];
  List<ReservationModel> reservations = [];
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> getOrdersHistory() async {
    try {
      isLoading = true;
      orders = await _ordersService.getOrdersHistory();
      orders = orders.reversed.toList();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
    }
  }

  Future<void> getReservationHistory() async {
    try {
      isLoading = true;
      reservations = await _ordersService.getReservationHistory();
      reservations = reservations.reversed.toList();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
    }
  }
}
