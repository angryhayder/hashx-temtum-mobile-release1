import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/auth.dart';
import 'package:tourist/common/transactions_notifier.dart';
import 'package:tourist/data/explore/category_model.dart';
import 'package:tourist/data/explore/restaurant/booking_request_model.dart';
import 'package:tourist/data/explore/restaurant/service_model.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/data/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/screens/home/views/home_screen.dart';
import 'package:tourist/services/product_service.dart';

class ServiceItemsProvider extends ChangeNotifier {
  final _productService = GetIt.I.get<ProductService>();
  String? fromTime;
  String? toTime;
  int quantity = 1;
  ServiceModel? selectedService;

  String calculatePrice() {
    double addOnsPrice = 0;
    for (var element in selectedService!.suggestedAddons) {
      if (element.isAddOn) {
        addOnsPrice += element.price;
      }
    }
    for (var element in selectedService!.beveragePairings) {
      if (element.isAddOn) {
        addOnsPrice += element.price;
      }
    }
    return ((selectedService!.pricing + addOnsPrice) * quantity).toString();
  }

  double getBalanceAfterPurchase(int balance) {
    return balance - double.parse(calculatePrice());
  }

  void addQuantity() {
    quantity++;
    notifyListeners();
  }

  void removeQuantity() {
    if (quantity != 1) {
      quantity--;
      notifyListeners();
    }
  }

  void setDateTimeRange(TimeOfDay from, TimeOfDay to) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final fromDateTime = DateTime(
      today.year,
      today.month,
      today.day,
      from.hour,
      from.minute,
    );

    final toDateTime = DateTime(
      today.year,
      today.month,
      today.day,
      to.hour,
      to.minute,
    );

    fromTime =
    "${fromDateTime.year.toString().padLeft(4, '0')}-${fromDateTime.month
        .toString().padLeft(2, '0')}-${fromDateTime.day.toString().padLeft(
        2, '0')} ${fromDateTime.hour.toString().padLeft(2, '0')}:${fromDateTime
        .minute.toString().padLeft(2, '0')}";

    toTime =
    "${toDateTime.year.toString().padLeft(4, '0')}-${toDateTime.month.toString()
        .padLeft(2, '0')}-${toDateTime.day.toString().padLeft(
        2, '0')} ${toDateTime.hour.toString().padLeft(2, '0')}:${toDateTime
        .minute.toString().padLeft(2, '0')}";

    notifyListeners();
  }

  List<ProductModel> _items = [];
  List<RestaurantServiceModel> _services = [];

  List<RestaurantServiceModel> get services => _services;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  List<CategoryModel> _categories=[];




  CategoryModel _selectedCategory = CategoryModel(id: 0, label: "All");

  List<CategoryModel> get categories => _categories;

  List<ProductModel> get items => _items;


  CategoryModel get selectedCategory => _selectedCategory;

  void selectCategory(int id) {
    _selectedCategory = _categories.firstWhere((element) => element.id==id);
    notifyListeners();
  }

  bool isSelected(int id) => _selectedCategory.id == id;

  Future<void> getProducts(int id) async {
    try {
      isLoading = true;
      _items = await _productService.getProductsByMerchant(id);
      _categories= await _productService.getShopCategories();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
    }
  }

  Future<void> getRestaurantServices(int id) async {
    try {
      isLoading = true;
      _services = await _productService.getServicesByMerchant(id);
      _categories= await _productService.getRestaurantCategories();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
    }
  }

  List<ProductModel> get filteredItems {
    if (_selectedCategory.id == 0) {
      return _items;
    }
    return _items
        .where((item) => item.category!.toUpperCase() == _selectedCategory.label.toUpperCase())
        .toList();
  }

  List<RestaurantServiceModel> get filteredServices {
    if (_selectedCategory.id == 0) {
      return _services;
    }
    return _services
        .where((item) => item.category!.toUpperCase() == _selectedCategory.label.toUpperCase())
        .toList();
  }

  init(ServiceModel serviceModel) {
    selectedService = serviceModel;
    fromTime = null;
    toTime = null;
    quantity = 1;
  }

  bool isReserveButtonEnabled() {
    return fromTime != null && toTime != null;
  }

  List<Addon> getSelectedAddons({bool withoutBeverages = false}) {
    final addons = selectedService!.suggestedAddons
        .where((e) => e.isAddOn == true)
        .toList();
    if (!withoutBeverages) {
      addons.addAll(getSelectedBeverages());
    }
    return addons;
  }

  List<Addon> getSelectedBeverages() {
    return selectedService!.beveragePairings
        .where((e) => e.isAddOn == true)
        .toList();
  }

  Future<void> bookService(BuildContext context) async {
    try {
      isLoading = true;
      BookingRequest bookingRequest = BookingRequest(from: fromTime!,
          to: toTime!,
          services: [ServiceItem(
            id: selectedService!.id,
            count: quantity,
            data: ServiceData(addOns: getSelectedAddons(withoutBeverages: true),beveragePairings: getSelectedBeverages()),
          )],
          bundles: []);
      await _productService.bookService(bookingRequest);
      if(context.mounted) {
        await context.read<Auth>().refresh();
        await context.read<TransactionsNotifier>().load();
        Navigator.of(context).pushNamedAndRemoveUntil(
          HomeScreen.routeName, // replace with your actual route name
              (Route<dynamic> route) => false,
        );
      }

    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
    }
  }

}