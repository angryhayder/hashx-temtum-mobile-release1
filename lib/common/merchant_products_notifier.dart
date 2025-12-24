import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/explore/category_model.dart';
import 'package:tourist/models/explore/restaurant/service_model.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/services/product_service.dart';

class MerchantProductsNotifier extends ChangeNotifier {
  final _productService = GetIt.I.get<ProductService>();

  List<ProductModel> _items = [];
  final List<ServiceModel> _services = [];

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  List<CategoryModel> _categories = [];

  CategoryModel _selectedCategory = CategoryModel(id: 0, label: "All");

  List<CategoryModel> get categories => _categories;

  List<ProductModel> get items => _items;

  CategoryModel get selectedCategory => _selectedCategory;

  void selectCategory(int id) {
    _selectedCategory = _categories.firstWhere((element) => element.id == id);
    notifyListeners();
  }

  bool isSelected(int id) => _selectedCategory.id == id;

  Future<void> getProducts(int id) async {
    try {
      isLoading = true;
      _items = await _productService.getProductsByMerchant(id);
      _categories = await _productService.getShopCategories();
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
        .where(
          (item) =>
              item.category!.toUpperCase() ==
              _selectedCategory.label.toUpperCase(),
        )
        .toList();
  }
}