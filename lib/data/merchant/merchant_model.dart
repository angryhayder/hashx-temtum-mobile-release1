

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/data/explore/shop/product_model.dart';

part 'merchant_model.freezed.dart';
part 'merchant_model.g.dart';

@freezed
class MerchantModel with _$MerchantModel{
  const factory MerchantModel({
    required int id,

    required String shop_front_image,
    required String shop_name,
    @Default([])List<ProductModel> products,
    required String business_nature
})= _MerchantModel;

  factory MerchantModel.fromJson(Map<String,Object?>json)=>_$MerchantModelFromJson(json);
}