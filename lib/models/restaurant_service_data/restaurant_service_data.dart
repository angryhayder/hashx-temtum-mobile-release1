


import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurant_service_data.freezed.dart';
part 'restaurant_service_data.g.dart';

@freezed
class RestaurantServiceData with _$RestaurantServiceData{
  factory RestaurantServiceData({
    @Default("") String from,
    @Default(0) int guests_count,
    @Default("") String to
})=_RestaurantServiceData;

  factory RestaurantServiceData.fromJson(Map<String,dynamic>json)=>_$RestaurantServiceDataFromJson(json);
}