



import 'package:freezed_annotation/freezed_annotation.dart';

part 'merchant_count.freezed.dart';
part 'merchant_count.g.dart';

@freezed
class MerchantCount with _$MerchantCount{
  factory MerchantCount({
    required int shops,
    required int restaurants
})=_MerchantCount;

  factory MerchantCount.fromJson(Map<String,dynamic>json)=>_$MerchantCountFromJson(json);
}