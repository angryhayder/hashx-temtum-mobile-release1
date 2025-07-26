import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tourist/common/auth.dart';
import 'package:tourist/data/app_exception.dart';
import 'package:tourist/data/cart/cart_model.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/screens/explore/views/checkout/transaction_screen.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/utils/toast_utils.dart';


class CartProvider with ChangeNotifier {
  CartProvider() {
    _loadCart();
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = prefs.getString('cart');

    if (cartData != null) {
      final List<dynamic> decoded = jsonDecode(cartData);
      for (var item in decoded) {
        final cartItem = CartModel.fromJson(item);
        _items[cartItem.id] = cartItem;
      }
      notifyListeners();
    }
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartList = _items.values.map((e) => e.toJson()).toList();
    await prefs.setString('cart', jsonEncode(cartList));
  }


  final _productService = GetIt.I.get<ProductService>();
  final Map<int, CartModel> _items = {};

  bool _isLoading=false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  int? transactionId;

  Map<int, CartModel> get items => _items;

  double get subtotal => _items.values.fold(0, (sum, item) => sum + item.price * item.quantity);

  double get platformFees => 0.1;

  double get total => subtotal + platformFees;

  void addItem(ProductModel productModel) {
    if (_items.containsKey(productModel.id)) {
      _items[productModel.id]!.quantity += 1;
    } else {
      _items[productModel.id] = CartModel(id: productModel.id, title: productModel.name, imageUrl: productModel.imageUrl, price: productModel.pricing);
    }
    _saveCart();
    notifyListeners();
  }

  void removeItem(int id) {
    _items.remove(id);
    _saveCart();

    notifyListeners();
  }

  void increment(int id) {
    _items[id]!.quantity += 1;
    _saveCart();
    notifyListeners();
  }

  void decrement(int id) {
    if (_items[id]!.quantity > 1) {
      _items[id]!.quantity -= 1;
    }
    _saveCart();
    notifyListeners();
  }

  double getPriceByItem(CartModel item){
    return item.price * item.quantity;
  }
  double getBalanceAfterPurchase(int balance){
    return balance - total;
  }

  Future<void> purchaseProducts(BuildContext context) async{
    try{
      isLoading=true;
      transactionId  = await _productService.purchaseProducts(_items.values.toList());
      if(context.mounted) {
        await context.read<Auth>().refresh();
      }
      _items.clear();
      _saveCart();
      if(context.mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          TransactionScreen.routeName,
              (Route<dynamic> route) => false,
        );
      }

    }catch(e){
      ToastUtils.show(
        color: Colors.red,
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
      debugPrint(e.toString());
    }finally{
      isLoading=false;
    }
  }



}
