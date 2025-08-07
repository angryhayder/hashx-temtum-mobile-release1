import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/data/basket/basket_model.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/services/basket_service.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/utils/toast_utils.dart';

import '../../data/app_exception.dart';

class BasketProvider extends ChangeNotifier {
  final _basketService = GetIt.I.get<BasketService>();
  List<BasketModel> basketsResult = [];
  bool _isLoading = false;

  BasketModel? _basketModel=null;
  BasketModel? get basketModel=>_basketModel;

  set basketModel(BasketModel? value){
    _basketModel=value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> addToBasket(int productId, int quantity) async {
    try {
      isLoading = true;
      notifyListeners();
      BasketModel basketModel = await _basketService.addToBasket(productId, quantity);
      // basketsResult.add(basketModel);
      getTouristBasket();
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

  Future<bool> updateBasketItem(int itemId, int quantity) async {
    try {
      isLoading = true;
      notifyListeners();
      bool result=await _basketService.updateBasketItemQuantity(itemId, quantity);
      // for(int i=0;i<basketsResult.length;i++){
      //   for(int j=0;j<basketsResult.elementAt(i).items.length;j++){
      //     if(basketsResult.elementAt(i).items.elementAt(j).id==itemId){
      //       if(quantity==0){
      //         basketsResult[i].items.removeAt(j);
      //       }else{
      //         basketsResult[i].items[j] = basketsResult[i].items[j].copyWith(
      //           quantity: quantity,
      //         );
      //       }
      //       basketsResult[i]=basketsResult[i].copyWith(
      //         items_count: basketsResult[i].items.length
      //       );
      //     }
      //     if(basketsResult.elementAt(i).items.isEmpty){
      //       basketsResult.removeAt(i);
      //     }
      //   }
      // }
      getTouristBasket();
      return result;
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
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }



  int getServiceBasketCount(int serviceId){
    int quantity=0;

    for(int i=0;i<basketsResult.length;i++){
      for(int j=0;j<basketsResult.elementAt(i).items.length;j++){
        if(basketsResult.elementAt(i).items.elementAt(j).id==serviceId){
          quantity=basketsResult.elementAt(i).items.elementAt(j).quantity;
          break;
        }
      }
    }
    return quantity;
  }

  int getProductBasketCount(int productId){
    int quantity=0;

    for(int i=0;i<basketsResult.length;i++){
      for(int j=0;j<basketsResult.elementAt(i).items.length;j++){
        if(basketsResult.elementAt(i).items.elementAt(j).product!.id==productId){
          quantity=basketsResult.elementAt(i).items.elementAt(j).quantity;
          break;
        }
      }
    }
    return quantity;
  }


  int getItemIdByProduct(int productId){
    int itemId=-1;

    for(int i=0;i<basketsResult.length;i++){
      for(int j=0;j<basketsResult.elementAt(i).items.length;j++){
        if(basketsResult.elementAt(i).items.elementAt(j).product!.id==productId){
          itemId=basketsResult.elementAt(i).items.elementAt(j).id;
          break;
        }
      }
    }
    return itemId;
  }

  Future<bool> deleteBasketItem(int itemId) async {
    try {
      isLoading = true;
      notifyListeners();
      bool result=await _basketService.deleteBasketItem(itemId);
      // for(int i=0;i<basketsResult.length;i++){
      //   for(int j=0;j<basketsResult.elementAt(i).items.length;j++){
      //     if(basketsResult.elementAt(i).items.elementAt(j).id==itemId){
      //       basketsResult[i].items.removeAt(j);
      //
      //       basketsResult[i]=basketsResult[i].copyWith(
      //           items_count: basketsResult[i].items.length
      //       );
      //     }
      //     if(basketsResult.elementAt(i).items.isEmpty){
      //       basketsResult.removeAt(i);
      //     }
      //   }
      // }
      getTouristBasket();
      return result;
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
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getTouristBasket() async {
    try {
      isLoading = true;
      notifyListeners();
      basketsResult = await _basketService.getTouristBasket();
      if(basketModel!=null){
        basketsResult.forEach((basket){
          if(basket.id==basketModel!.id){
            basketModel=basket;
          }
        });
      }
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

  Future<BasketModel?> purchaseBasket(int basketId) async {
    try {
      isLoading = true;
      notifyListeners();
      var basket= await _basketService.purchaseBasket(basketId);
      isLoading = false;
      notifyListeners();
      getTouristBasket();
      return basket;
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
      isLoading = false;
      notifyListeners();
      return null;
    }
  }

}