



import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/data/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/services/restaurant_service.dart';

import '../data/app_exception.dart';
import '../utils/toast_utils.dart';

class RestaurantNotifier with ChangeNotifier{
  final _restaurantService = GetIt.I.get<RestaurantService>();

  bool _hasError = false;
  bool _isLoading = false;
  RestaurantServiceModel? _restaurantServiceModel=null;
  List<RestaurantServiceModel> _restaurantServices=[];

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

  Future<void> getRestaurantServiceById(int serviceId) async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _restaurantServiceModel = await _restaurantService.getRestaurantServiceById(serviceId);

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


  Future<void> getRestaurantServices(int merchantId) async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _restaurantServices = await _restaurantService.getRestaurantServices(merchantId);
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