// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_information.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddressInformationImpl _$$AddressInformationImplFromJson(
        Map<String, dynamic> json) =>
    _$AddressInformationImpl(
      streetName: json['streetName'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      postalCode: json['postalCode'] as String,
      country: json['country'] as String,
    );

Map<String, dynamic> _$$AddressInformationImplToJson(
        _$AddressInformationImpl instance) =>
    <String, dynamic>{
      'streetName': instance.streetName,
      'city': instance.city,
      'state': instance.state,
      'postalCode': instance.postalCode,
      'country': instance.country,
    };
