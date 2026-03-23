


import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/product/product_model.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/models/transaction_receipt/transaction_receipt.dart';
import 'package:tourist/services/wallet_service.dart';

import '../models/app_exception.dart';
import '../utils/toast_utils.dart';

class WalletNotifier extends ChangeNotifier{
  final _walletService = GetIt.I.get<WalletService>();

  bool _hasError = false;
  bool _isLoading = false;
  List<ProductModel> _products = [];
  List<RestaurantServiceModel> _services = [];
  TransactionReceipt? _transactionReceipt=null;

  bool get hasError => _hasError;
  bool get isLoading => _isLoading;
  List<ProductModel> get products => _products;
  List<RestaurantServiceModel> get services => _services;
  TransactionReceipt? get transactionReceipt=>_transactionReceipt;


  Future<void> getProducts(String filter) async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _products = await _walletService.getProducts(filter);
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


  Future<void> getServices(String filter) async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _services = await _walletService.getServices(filter);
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


  Future<void> getTransactionReceipt(int txnId) async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _transactionReceipt = await _walletService.getTransactionReceipt(txnId);
    } catch (e) {
      print("Error in parsing");
      print(e.toString());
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