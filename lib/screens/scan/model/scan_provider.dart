import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:tourist/data/app_exception.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/data/merchant/merchant_model.dart';
import 'package:tourist/screens/explore/views/shops/product_details_screen.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/services/restaurant_service.dart';
import 'package:tourist/utils/toast_utils.dart';

import '../../../new_layout/screens/product_detail/product_one_detail_page.dart';
import '../../../new_layout/screens/restaurant_service_page.dart';
import '../../explore/models/explore_provider.dart';
import '../../explore/views/service_items_screen.dart';

class ScanProvider with ChangeNotifier {
  ProductModel? productModel;
  final _productService = GetIt.I.get<ProductService>();
  final _restaurantService = GetIt.I.get<RestaurantService>();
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


  Future<String> getMerchantById(BuildContext context) async {
    try {
      isLoading = true;
      MerchantModel merchantModel = await _productService.getMerchantData(qrCodeResult);
      return merchantModel.shop_name;
    } catch (e) {
      return "";
    } finally {
      isLoading = false;
    }
  }

  // Future<void> getRestaurantById(BuildContext context) async {
  //   try {
  //     isLoading = true;
  //     productModel = await _productService.getServicesByMerchant(qrCodeResult);
  //     Navigator.of(context,rootNavigator: true).pushNamed(ProductDetailsScreen.routeName,arguments: {
  //       'product': productModel,
  //       'fromScan': true,
  //     },);
  //   } catch (e) {
  //     ToastUtils.show(
  //       color: Colors.red,
  //       e is SocketException
  //           ? "Unable to reach the server. Check your internet connection!"
  //           : e is AppException
  //           ? e.message
  //           : "Unknown error!",
  //     );
  //     debugPrint(e.toString());
  //   } finally {
  //     isLoading = false;
  //   }
  // }

  Future handleQrDetection(BarcodeCapture capture, BuildContext context) async {
    final List<Barcode> barcodes = capture.barcodes.where((element) => element.rawValue != null).toList();
    String type="";
    if(barcodes.first.rawValue!.contains("-")){
      type=barcodes.first.rawValue!.split("-")[0];
      qrCodeResult=barcodes.first.rawValue!.split("-")[1];
    }else{
      qrCodeResult = barcodes.first.rawValue!;
    }

    if (int.tryParse(qrCodeResult) != null) {
      if(!isLoading) {
        if(type=="PRODUCT"){
          await getProductById(context);
        }else if(type=="SHOP"){
          context.read<ExploreProvider>().showServiceDetails(0);
          String merchantName=await getMerchantById(context);
          Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
            'serviceId': int.parse(qrCodeResult),
            'shopName': merchantName,
          });
        }else if(type=="RESTAURANT"){
          String merchantName=await getMerchantById(context);
          Navigator.of(context,rootNavigator: true).pushNamed(RestaurantServicePage.routeName, arguments: {'merchantId': int.parse(qrCodeResult),'merchantName': merchantName},);
        }else if(type=="RESTAURANT_SERVICE"){
          Navigator.of(context,
              rootNavigator: true)
              .pushNamed(
            ProductOneDetailPage.routeName,
            arguments: {
              'serviceId': int.parse(qrCodeResult)
            },
          );
        }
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
