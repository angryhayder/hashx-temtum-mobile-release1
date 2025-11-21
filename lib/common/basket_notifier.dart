import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/models/restaurant_service_data/restaurant_service_data.dart';
import 'package:tourist/models/restaurant_service_model/service_variant_model.dart';
import 'package:tourist/services/basket_service.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/utils/toast_utils.dart';

import '../models/app_exception.dart';

class BasketNotifier extends ChangeNotifier {
  final _basketService = GetIt.I.get<BasketService>();
  List<BasketModel> basketsResult = [];
  List<BasketModel> basketHistory = [];
  bool _isLoading = false;

  BasketModel? _basketModel = null;
  BasketModel? get basketModel => _basketModel;

  set basketModel(BasketModel? value) {
    _basketModel = value;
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
      BasketModel basketModel =
          await _basketService.addToBasket(productId, quantity);
      bool foundBasket = false;
      for (int i = 0; i < basketsResult.length; i++) {
        if (basketModel.id == basketsResult.elementAt(i).id) {
          foundBasket = true;
          basketsResult[i] = basketModel;
          break;
        }
      }
      if (!foundBasket) {
        basketsResult.add(basketModel);
      }
      // await getTouristBasket();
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

  Future<void> addServiceToBasket(int serviceId, int quantity,
      List<String> addOns, List<String> beverages) async {
    try {
      isLoading = true;
      notifyListeners();
      BasketModel basketModel = await _basketService.addServiceToBasket(
          serviceId, quantity, addOns, beverages);
      bool foundBasket = false;
      for (int i = 0; i < basketsResult.length; i++) {
        if (basketModel.id == basketsResult.elementAt(i).id) {
          foundBasket = true;
          basketsResult[i] = basketModel;
          break;
        }
      }
      if (!foundBasket) {
        basketsResult.add(basketModel);
      }
      // await getTouristBasket();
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
      bool result =
          await _basketService.updateBasketItemQuantity(itemId, quantity);
      for (int i = basketsResult.length - 1; i >= 0; i--) {
        final mutableItems = List.of(basketsResult[i].items);

        for (int j = mutableItems.length - 1; j >= 0; j--) {
          if (mutableItems[j].id == itemId) {
            print("Matched item id " + itemId.toString());
            if (quantity == 0) {
              mutableItems.removeAt(j);
            } else {
              mutableItems[j] = mutableItems[j].copyWith(
                quantity: quantity,
              );
            }

            print("Quantity set " + quantity.toString());

            basketsResult[i] = basketsResult[i].copyWith(
              items: mutableItems,
              items_count: mutableItems.length,
            );
          }
        }

        if (mutableItems.isEmpty) {
          basketsResult.removeAt(i);
        }

        if (basketModel != null &&
            basketModel!.id == basketsResult.elementAt(i).id) {
          basketModel = basketsResult.elementAt(i);
        }
      }
      notifyListeners();
      // await getTouristBasket();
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

  Future<bool> updateBasket(
      int basketId, String from, String to, int guestsCount) async {
    try {
      isLoading = true;
      notifyListeners();
      bool result =
          await _basketService.updateBasket(basketId, from, to, guestsCount);
      for (int i = basketsResult.length - 1; i >= 0; i--) {
        if (basketsResult.elementAt(i).id == basketId) {
          basketsResult[i] = basketsResult[i].copyWith(
            data: RestaurantServiceData(
                from: from, guests_count: guestsCount, to: to),
          );
        }

        if (basketModel != null &&
            basketModel!.id == basketsResult.elementAt(i).id) {
          basketModel = basketsResult.elementAt(i);
        }
      }
      notifyListeners();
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

  int getServiceBasketCount(int serviceId) {
    int quantity = 0;

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).id == serviceId) {
          quantity = basketsResult.elementAt(i).items.elementAt(j).quantity;
          break;
        }
      }
    }
    return quantity;
  }

  RestaurantServiceData? getDataByBasketId(int basketId) {
    RestaurantServiceData? data = null;
    for (int i = 0; i < basketsResult.length; i++) {
      if (basketsResult.elementAt(i).id == basketId) {
        data = basketsResult.elementAt(i).data;
      }
    }
    return data;
  }

  BasketModel? getBasketById(int id) {
    BasketModel? basket = null;

    for (int i = 0; i < basketsResult.length; i++) {
      if (basketsResult.elementAt(i).id == id) {
        basket = basketsResult.elementAt(i);
        break;
      }
    }
    return basket;
  }

  BasketModel? getBasketByProductId(int id) {
    BasketModel? basket = null;

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).product != null &&
            basketsResult.elementAt(i).items.elementAt(j).product!.id == id) {
          basket = basketsResult.elementAt(i);
          break;
        }
      }
    }
    return basket;
  }

  int getProductBasketCount(int productId) {
    int quantity = 0;

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).product != null &&
            basketsResult.elementAt(i).items.elementAt(j).product!.id ==
                productId) {
          quantity = basketsResult.elementAt(i).items.elementAt(j).quantity;
          break;
        }
      }
    }
    return quantity;
  }

  int getItemIdByProduct(int productId) {
    int itemId = -1;

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).product != null &&
            basketsResult.elementAt(i).items.elementAt(j).product!.id ==
                productId) {
          itemId = basketsResult.elementAt(i).items.elementAt(j).id;
          break;
        }
      }
    }
    return itemId;
  }

  int getItemIdByService(int serviceId) {
    int itemId = -1;

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).service != null &&
            basketsResult.elementAt(i).items.elementAt(j).service!.id ==
                serviceId) {
          itemId = basketsResult.elementAt(i).items.elementAt(j).id;
          break;
        }
      }
    }
    return itemId;
  }

  int getBasketIdByService(int serviceId) {
    int basketId = -1;

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).service != null &&
            basketsResult.elementAt(i).items.elementAt(j).service!.id ==
                serviceId) {
          basketId = basketsResult.elementAt(i).id;
          break;
        }
      }
    }
    return basketId;
  }

  List<ServiceVariantModel> getServiceAddOns(int serviceId) {
    List<ServiceVariantModel> variant = [];

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).service != null &&
            basketsResult.elementAt(i).items.elementAt(j).service!.id ==
                serviceId) {
          variant = basketsResult
              .elementAt(i)
              .items
              .elementAt(j)
              .service!
              .suggested_addons;
          break;
        }
      }
    }
    return variant;
  }

  List<ServiceVariantModel> getServiceBeverages(int serviceId) {
    List<ServiceVariantModel> variant = [];

    for (int i = 0; i < basketsResult.length; i++) {
      for (int j = 0; j < basketsResult.elementAt(i).items.length; j++) {
        if (basketsResult.elementAt(i).items.elementAt(j).service != null &&
            basketsResult.elementAt(i).items.elementAt(j).service!.id ==
                serviceId) {
          variant = basketsResult
              .elementAt(i)
              .items
              .elementAt(j)
              .service!
              .beverage_pairings;
          break;
        }
      }
    }
    return variant;
  }

  Future<bool> deleteBasketItem(int itemId) async {
    try {
      isLoading = true;
      notifyListeners();
      bool result = await _basketService.deleteBasketItem(itemId);
      for (int i = 0; i < basketsResult.length; i++) {
        final mutableItems = List.of(basketsResult[i].items);

        for (int j = 0; j < mutableItems.length; j++) {
          if (mutableItems[j].id == itemId) {
            mutableItems.removeAt(j);

            basketsResult[i] = basketsResult[i].copyWith(
              items: mutableItems,
              items_count: mutableItems.length,
            );

            break;
          }
        }

        if (mutableItems.isEmpty) {
          print("Basket removed");
          if (basketModel != null &&
              basketModel!.id == basketsResult.elementAt(i).id) {
            basketModel = null;
          }
          basketsResult.removeAt(i);
          i--;
        } else {
          if (basketModel != null &&
              basketModel!.id == basketsResult.elementAt(i).id) {
            basketModel = basketsResult.elementAt(i);
          }
        }
      }
      notifyListeners();
      // await getTouristBasket();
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
      if (basketModel != null) {
        for (var basket in basketsResult) {
          if (basket.id == basketModel!.id) {
            basketModel = basket;
          }
        }
      }
      notifyListeners();
    } catch (e) {
      ToastUtils.show(
        color: Colors.red,
        e is SocketException
            ? "Unable to reach the server. Check your internet connection - getTouristBasket!"
            : e is AppException
                ? e.message
                : "Unknown error - getTouristBasket notifier!",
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
      var basket = await _basketService.purchaseBasket(basketId);
      isLoading = false;
      notifyListeners();
      await getTouristBasket();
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

  Future<bool> deleteBasket(int basketId) async {
    try {
      isLoading = true;
      notifyListeners();
      var basket = await _basketService.deleteBasket(basketId);
      int foundIndex = -1;
      for (int i = 0; i < basketsResult.length; i++) {
        if (basketsResult.elementAt(i).id == basketId) {
          foundIndex = i;
          break;
        }
      }

      if (foundIndex > -1) {
        basketsResult.remove(foundIndex);
      }

      isLoading = false;
      notifyListeners();
      // await getTouristBasket();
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
      return false;
    }
  }

  Future<void> getBasketHistory() async {
    try {
      isLoading = true;
      notifyListeners();
      basketHistory = await _basketService.getBasketHistory();
      isLoading = false;
      notifyListeners();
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
    }
  }
}
