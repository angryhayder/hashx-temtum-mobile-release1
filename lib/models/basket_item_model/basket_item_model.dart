


import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';

import '../product/product_model.dart';

part 'basket_item_model.freezed.dart';
part 'basket_item_model.g.dart';

@freezed
class BasketItemModel with _$BasketItemModel{
  factory BasketItemModel({
    required int id,
    ProductModel? product,
    RestaurantServiceModel? service,
    @Default(0) int quantity
})=_BasketItemModel;

  factory BasketItemModel.fromJson(Map<String,dynamic>json)=>_$BasketItemModelFromJson(json);
}