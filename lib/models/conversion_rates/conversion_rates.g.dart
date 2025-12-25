// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_rates.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConversionRatesImpl _$$ConversionRatesImplFromJson(
        Map<String, dynamic> json) =>
    _$ConversionRatesImpl(
      currency: json['currency'] as String,
      rate: (json['rate'] as num).toDouble(),
    );

Map<String, dynamic> _$$ConversionRatesImplToJson(
        _$ConversionRatesImpl instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'rate': instance.rate,
    };
