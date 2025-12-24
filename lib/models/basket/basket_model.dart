import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/models/basket_item_model/basket_item_model.dart';
import 'package:tourist/models/restaurant_service_data/restaurant_service_data.dart';

import '../basket_merchant/basket_merchant_model.dart';

part 'basket_model.freezed.dart';
part 'basket_model.g.dart';

@freezed
class BasketModel with _$BasketModel {
  factory BasketModel({
    required int id,
    @Default(0) int items_count,
    @Default(0.0) double total,
    @Default(0.0) double service_fees,
    required BasketMerchantModel merchant,
    RestaurantServiceData? data,
    required List<BasketItemModel> items,
    @Default("") String tx_hash,
    @Default(0.0) double previous_balance,
    @Default(0.0) double new_balance,
  }) = _BasketModel;

  factory BasketModel.fromJson(Map<String, dynamic> json) =>
      _$BasketModelFromJson(json);
}