import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/models/restaurant_service_model/service_variant_model.dart';
import 'package:tourist/services/restaurant_service.dart';

import '../models/app_exception.dart';
import '../utils/toast_utils.dart';

class RestaurantNotifier with ChangeNotifier {
  final _restaurantService = GetIt.I.get<RestaurantService>();

  bool _hasError = false;
  bool _isLoading = false;
  RestaurantServiceModel? _restaurantServiceModel = null;
  List<RestaurantServiceModel> _restaurantServices = [];

  bool get hasError => _hasError;
  bool get isLoading => _isLoading;
  RestaurantServiceModel? get restaurantServiceModel => _restaurantServiceModel;
  List<RestaurantServiceModel> get restaurantServices => _restaurantServices;

  int _quantity = 1;
  int get quantity => _quantity;
  set quantity(int value) {
    _quantity = value;
    notifyListeners();
  }

  int _guestCount = 1;
  int get guestCount => _guestCount;
  set guestCount(int value) {
    _guestCount = value;
    notifyListeners();
  }

  String _date = DateFormat("yyyy-MM-dd").format(DateTime.now());
  String get date => _date;
  set date(String value) {
    _date = value;
    notifyListeners();
  }

  String _fromTime = DateFormat(
    "hh:00 a",
  ).format(DateTime.now().add(Duration(hours: 1)));
  String get fromTime => _fromTime;
  set fromTime(String value) {
    _fromTime = value;
    notifyListeners();
  }

  String _toTime = DateFormat(
    "hh:00 a",
  ).format(DateTime.now().add(Duration(hours: 2)));
  String get toTime => _toTime;
  set toTime(String value) {
    _toTime = value;
    notifyListeners();
  }

  List<ServiceVariantModel> _addOns = [];
  List<ServiceVariantModel> get addOns => _addOns;
  set addOns(List<ServiceVariantModel> value) {
    _addOns = value;
    notifyListeners();
  }

  List<ServiceVariantModel> _beverages = [];
  List<ServiceVariantModel> get beverages => _beverages;
  set beverages(List<ServiceVariantModel> value) {
    _beverages = value;
    notifyListeners();
  }

  Future<void> getRestaurantServiceById(int serviceId) async {
    try {
      _hasError = false;
      _isLoading = true;
      _restaurantServiceModel = null;
      notifyListeners();
      _restaurantServiceModel = await _restaurantService
          .getRestaurantServiceById(serviceId);
    } catch (e) {
      _hasError = true;
      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getRestaurantServices(int merchantId, String filter) async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      if (filter.isNotEmpty) {
        filter = "?product_type=" + filter;
      }
      _restaurantServices = await _restaurantService.getRestaurantServices(
        merchantId,
        filter,
      );
    } catch (e) {
      _hasError = true;
      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}