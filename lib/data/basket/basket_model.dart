


import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/data/basket_item_model/basket_item_model.dart';

import '../basket_merchant/basket_merchant_model.dart';


part 'basket_model.freezed.dart';
part 'basket_model.g.dart';

@freezed
class BasketModel with _$BasketModel{
  factory BasketModel({
    required int id,
    required int items_count,
    required BasketMerchantModel merchant,
    required List<BasketItemModel>items
})=_BasketModel;

  factory BasketModel.fromJson(Map<String,dynamic>json)=>_$BasketModelFromJson(json);
}