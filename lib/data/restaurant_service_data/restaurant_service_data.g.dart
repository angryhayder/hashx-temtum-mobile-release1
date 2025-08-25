// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_service_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RestaurantServiceDataImpl _$$RestaurantServiceDataImplFromJson(
        Map<String, dynamic> json) =>
    _$RestaurantServiceDataImpl(
      from: json['from'] as String? ?? "",
      guests_count: (json['guests_count'] as num?)?.toInt() ?? 0,
      to: json['to'] as String? ?? "",
    );

Map<String, dynamic> _$$RestaurantServiceDataImplToJson(
        _$RestaurantServiceDataImpl instance) =>
    <String, dynamic>{
      'from': instance.from,
      'guests_count': instance.guests_count,
      'to': instance.to,
    };
