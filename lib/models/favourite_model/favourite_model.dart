



import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/models/favourite_model/favourite_item_model.dart';
import 'package:tourist/models/restaurant_service_data/restaurant_service_data.dart';

part 'favourite_model.freezed.dart';
part 'favourite_model.g.dart';

@freezed
class FavouriteModel with _$FavouriteModel{
  factory FavouriteModel({
    RestaurantServiceData? data,
    @Default([]) List<FavouriteItemModel> items
})=_FavouriteModel;

  factory FavouriteModel.fromJson(Map<String,dynamic>json)=>_$FavouriteModelFromJson(json);
}