



import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/models/experience/experience_model.dart';
import 'package:tourist/models/explore/restaurant/service_model.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/models/favourite_model/favourite_model.dart';
import 'package:tourist/models/home_data/home_data.dart';
import 'package:tourist/models/merchant/merchant_model.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/models/shop/shop_model.dart';
import 'package:tourist/services/home_service.dart';
import 'package:tourist/services/product_service.dart';

import '../models/app_exception.dart';
import '../utils/toast_utils.dart';

class HomeNotifier with ChangeNotifier{
  final _homeService = GetIt.I.get<HomeService>();
  final _productService = GetIt.I.get<ProductService>();

  bool _hasError = false;
  bool _isLoading = false;
  List<MerchantModel> _fastestRestaurantNearYou = [];
  List<MerchantModel> _todaysOffer = [];
  List<MerchantModel> _featuredRestaurants = [];
  List<MerchantModel> _nationalFavourite = [];
  List<MerchantModel> _storesNearYou = [];
  List<MerchantModel> _featuredGroceryStores = [];
  List<MerchantModel> _trySomethingNew = [];
  List<ShopModel> _allShops = [];
  List<ExperienceModel> _experiences = [];
  Position? _position=null;
  List<BasketModel> _favourites=[];

  List<MerchantModel> _restaurants = [];
  List<MerchantModel> _shops = [];


  bool get hasError => _hasError;
  bool get isLoading => _isLoading;
  List<MerchantModel> get fastestRestaurantNearYou => _fastestRestaurantNearYou;
  List<MerchantModel> get todaysOffer => _todaysOffer;
  List<MerchantModel> get featuredRestaurants => _featuredRestaurants;
  List<MerchantModel> get nationalFavourite => _nationalFavourite;
  List<MerchantModel> get storesNearYou => _storesNearYou;
  List<MerchantModel> get featuredGroceryStores => _featuredGroceryStores;
  List<MerchantModel> get trySomethingNew => _trySomethingNew;
  List<ShopModel> get allShops => _allShops;
  List<ExperienceModel> get experiences => _experiences;
  Position? get position =>_position;
  List<BasketModel> get favourites=>_favourites;

  List<MerchantModel> get restaurants => _restaurants;
  List<MerchantModel> get shops => _shops;

  void setPosition(Position? position){
    _position=position;
    notifyListeners();
  }

  Future<void> getFastestRestaurantNearYou() async {
    print("Started fastest restaurn");
    print(position);

    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      if(position!=null){
        print("Position not null");
        _fastestRestaurantNearYou = await _homeService.getFastestRestaurantsNearYou(position!.latitude,position!.longitude);
      }else{
        print("Position null");
        _fastestRestaurantNearYou = await _homeService.getFastestRestaurantsNearYou(0,0);
      }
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
  //
  //
  Future<void> getTodaysOffer() async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _todaysOffer = await _homeService.getTodaysOffer();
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

  // Future<void> getFeaturedRestaurants() async {
  //   try {
  //     _hasError = false;
  //     _isLoading = true;
  //     notifyListeners();
  //     _featuredRestaurants = await _homeService.getFeaturedRestaurants();
  //     for (int i = 0; i < _featuredRestaurants.length; i++) {
  //       List<RestaurantServiceModel>services=await _productService.getServicesByMerchant(_featuredRestaurants[i].id);
  //       _featuredRestaurants[i] = _featuredRestaurants[i].copyWith(services: services);
  //     }
  //   } catch (e) {
  //     _hasError = true;
  //     ToastUtils.show(
  //       e is SocketException
  //           ? "Unable to reach the server. Check your internet connection!"
  //           : e is AppException
  //           ? e.message
  //           : "Unknown error!",
  //     );
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }


  Future<void> getNationalFavourites() async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _nationalFavourite = await _homeService.getNationalFavourite();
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
  //
  Future<void> getStoresNearYou() async {

    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      if(position!=null){
        _storesNearYou = await _homeService.getStoresNearYou(position!.latitude,position!.longitude);
      }else{
        _storesNearYou = await _homeService.getStoresNearYou(0,0);
      }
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


  // Future<void> getFeaturedGroceryStores() async {
  //   try {
  //     _hasError = false;
  //     _isLoading = true;
  //     notifyListeners();
  //     _featuredGroceryStores = await _homeService.getFeaturedGroceryStores();
  //     // for (int i = 0; i < _featuredGroceryStores.length; i++) {
  //     //   List<ProductModel>products=await _productService.getProductsByMerchant(_featuredGroceryStores[i].id);
  //     //   _featuredGroceryStores[i] = _featuredGroceryStores[i].copyWith(products: products);
  //     // }
  //   } catch (e) {
  //     _hasError = true;
  //     ToastUtils.show(
  //       e is SocketException
  //           ? "Unable to reach the server. Check your internet connection!"
  //           : e is AppException
  //           ? e.message
  //           : "Unknown error!",
  //     );
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }


  Future<void> getTrySomethingNew() async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _trySomethingNew = await _homeService.getTrySomethingNew();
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


  Future<void> getAllShops() async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _allShops = await _homeService.getAllStores();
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


  // Future<void> getAllExperiences() async {
  //   try {
  //     _hasError = false;
  //     _isLoading = true;
  //     notifyListeners();
  //     _experiences = await _homeService.getAllExperiences();
  //   } catch (e) {
  //     _hasError = true;
  //     ToastUtils.show(
  //       e is SocketException
  //           ? "Unable to reach the server. Check your internet connection!"
  //           : e is AppException
  //           ? e.message
  //           : "Unknown error!",
  //     );
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }


  Future<void> getAllFavourites() async {
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _favourites = await _homeService.getAllFavourites();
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


  Future<void>getRestaurants(String filter) async{
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _restaurants = await _homeService.getRestaurants();
      if(filter.isNotEmpty){
        filter="?dietary_tags="+filter;
      }
      for (int i = 0; i < _restaurants.length; i++) {
        List<RestaurantServiceModel>services=await _productService.getServicesByMerchantFilter(_restaurants[i].id,filter);
        _restaurants[i] = _restaurants[i].copyWith(services: services);
      }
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


  Future<void> getShops(String filter)async{
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      if(filter.isNotEmpty){
        filter="?categories="+filter;
      }
      _shops = await _homeService.getStores(filter);
      // for (int i = 0; i < _shops.length; i++) {
      //   List<ProductModel>products=await _productService.getProductsByMerchant(_shops[i].id);
      //   _shops[i] = _shops[i].copyWith(products: products);
      // }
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


  Future<void> addToFavourite(FavouriteModel favourite)async{
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      BasketModel basket = await _homeService.addToFavourite(favourite);
      int index=-1;
      for (int i = 0; i < _favourites.length; i++) {
        if(_favourites.elementAt(i).id==basket.id){
          index=i;
          break;
        }
      }

      if(index>-1){
        _favourites[index]=basket;
      }else{
        _favourites.add(basket);
      }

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


  Future<bool> removeFavourite(int id,String kind)async{
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      bool removed = await _homeService.removeFavourite(id,kind);
      _isLoading = false;
      notifyListeners();
      return removed;
    } catch (e) {
      _hasError = true;
      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }


  Future<HomeData?> getHomeData()async{
    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      HomeData? homeData=null;
      if(position!=null){
        print("Position not null");
        homeData = await _homeService.getHomData(position!.latitude,position!.longitude);
      }else{
        print("Position null");
        homeData = await _homeService.getHomData(0,0);
      }
      _fastestRestaurantNearYou=homeData.fastestRestaurantNearYou.restaurants;
      _todaysOffer=homeData.todaysOffer;
      _featuredRestaurants=homeData.featuredRestaurants;
      _nationalFavourite=homeData.nationalFavourites;
      _storesNearYou=homeData.storesNearYou.stores;
      _featuredGroceryStores=homeData.featuredGroceryStores;
      _trySomethingNew=homeData.trySomethingNew;
      _allShops=homeData.allShops;
      _experiences=homeData.allExperiences;
      _isLoading = false;
      notifyListeners();
      return homeData;
    } catch (e) {
      _hasError = true;
      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }
}