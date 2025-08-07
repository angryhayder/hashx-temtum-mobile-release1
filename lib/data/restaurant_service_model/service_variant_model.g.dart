// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_variant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceVariantModelImpl _$$ServiceVariantModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ServiceVariantModelImpl(
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$$ServiceVariantModelImplToJson(
        _$ServiceVariantModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
    };
