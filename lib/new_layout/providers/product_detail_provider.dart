import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/utils/toast_utils.dart';

import '../../data/app_exception.dart';

class ProductDetailProvider extends ChangeNotifier {
  final _productService = GetIt.I.get<ProductService>();
  ProductModel? productModel;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> getProductById(BuildContext context,String id) async {
    try {
      productModel == null;
      isLoading = true;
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
    }
  }

}