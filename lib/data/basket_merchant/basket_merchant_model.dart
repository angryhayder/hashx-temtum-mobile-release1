



import 'package:freezed_annotation/freezed_annotation.dart';

part 'basket_merchant_model.freezed.dart';
part 'basket_merchant_model.g.dart';

@freezed
class BasketMerchantModel with _$BasketMerchantModel{
  factory BasketMerchantModel({
    required int id,
    @Default("") String first_name,
    @Default("") String last_name,
    @Default("") String shopname,
    @Default("") String business_nature,
    @Default("") String front_image
})=_BasketMerchantModel;

  factory BasketMerchantModel.fromJson(Map<String,dynamic>json)=>_$BasketMerchantModelFromJson(json);
}