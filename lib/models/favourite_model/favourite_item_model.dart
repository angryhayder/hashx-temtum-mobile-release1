

import 'package:freezed_annotation/freezed_annotation.dart';

import '../restaurant_service_model/service_variant_model.dart';

part 'favourite_item_model.freezed.dart';
part 'favourite_item_model.g.dart';

@freezed
class FavouriteItemModel with _$FavouriteItemModel{
  factory FavouriteItemModel({
    int? product_id,
    required int quantity,
    int? service_id,
    List<ServiceVariantModel>? add_ons,
    List<ServiceVariantModel>? beverage_pairings
})=_FavouriteItemModel;

  factory FavouriteItemModel.fromJson(Map<String,dynamic>json)=>_$FavouriteItemModelFromJson(json);
}