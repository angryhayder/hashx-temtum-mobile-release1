
import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_variant_model.freezed.dart';
part 'service_variant_model.g.dart';

@freezed
class ServiceVariantModel with _$ServiceVariantModel{
  factory ServiceVariantModel({
    required String name,
    required double price
})=_ServiceVariantModel;

  factory ServiceVariantModel.fromJson(Map<String,dynamic>json)=>_$ServiceVariantModelFromJson(json);
}