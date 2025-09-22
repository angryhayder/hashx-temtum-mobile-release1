// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favourite_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FavouriteModelImpl _$$FavouriteModelImplFromJson(Map<String, dynamic> json) =>
    _$FavouriteModelImpl(
      data: json['models'] == null
          ? null
          : RestaurantServiceData.fromJson(
              json['models'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>?)
              ?.map(
                  (e) => FavouriteItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$FavouriteModelImplToJson(
        _$FavouriteModelImpl instance) =>
    <String, dynamic>{
      'models': instance.data,
      'items': instance.items,
    };
