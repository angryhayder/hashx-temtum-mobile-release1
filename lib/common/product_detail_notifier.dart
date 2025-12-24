import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/utils/toast_utils.dart';

import '../models/app_exception.dart';

class ProductDetailNotifier extends ChangeNotifier {
  final _productService = GetIt.I.get<ProductService>();
  ProductModel? productModel;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  int _quantity = 1;
  int get quantity => _quantity;
  set quantity(int value) {
    _quantity = value;
    notifyListeners();
  }

  List<ProductModel> _products = [];

  List<ProductModel> get products => _products;

  Future<void> getProductById(String id) async {
    try {
      productModel == null;
      isLoading = true;
      notifyListeners();
      productModel = await _productService.getProductsById(id);
    } catch (e) {
      ToastUtils.show(
        color: Colors.red,
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getMerchantProducts(int merchantId) async {
    try {
      isLoading = true;
      notifyListeners();
      _products = await _productService.getProductsByMerchant(merchantId);
    } catch (e) {
      ToastUtils.show(
        color: Colors.red,
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
