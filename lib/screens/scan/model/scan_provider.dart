import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:tourist/data/app_exception.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/screens/explore/views/shops/product_details_screen.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/utils/toast_utils.dart';

class ScanProvider with ChangeNotifier {
  ProductModel? productModel;
  final _productService = GetIt.I.get<ProductService>();
  late MobileScannerController qrController;
  String qrCodeResult = '';
  bool _isLoading = false;

  bool _isScanning = false;

  bool get isScanning => _isScanning;

  set isScanning(bool value) {
    _isScanning = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> getProductById(BuildContext context) async {
    try {
      isLoading = true;
      productModel = await _productService.getProductsById(qrCodeResult);
      Navigator.of(context,rootNavigator: true).pushNamed(ProductDetailsScreen.routeName,arguments: {
        'product': productModel,
        'fromScan': true,
      },);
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

  Future handleQrDetection(BarcodeCapture capture, BuildContext context) async {
    final List<Barcode> barcodes = capture.barcodes.where((element) => element.rawValue != null).toList();
    qrCodeResult = barcodes.first.rawValue!;
    if (int.tryParse(qrCodeResult) != null) {
      if(!isLoading) {
        await getProductById(context);
      }
    } else {
      ToastUtils.show(
        color: Colors.red,
        'Invalid QR code !',
      );
    }

    isScanning = false;
    qrController.dispose();
  }
}
