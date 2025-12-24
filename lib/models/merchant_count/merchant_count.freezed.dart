// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'merchant_count.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MerchantCount _$MerchantCountFromJson(Map<String, dynamic> json) {
  return _MerchantCount.fromJson(json);
}

/// @nodoc
mixin _$MerchantCount {
  int get shops => throw _privateConstructorUsedError;
  int get restaurants => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MerchantCountCopyWith<MerchantCount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MerchantCountCopyWith<$Res> {
  factory $MerchantCountCopyWith(
    MerchantCount value,
    $Res Function(MerchantCount) then,
  ) = _$MerchantCountCopyWithImpl<$Res, MerchantCount>;
  @useResult
  $Res call({int shops, int restaurants});
}

/// @nodoc
class _$MerchantCountCopyWithImpl<$Res, $Val extends MerchantCount>
    implements $MerchantCountCopyWith<$Res> {
  _$MerchantCountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? shops = null, Object? restaurants = null}) {
    return _then(
      _value.copyWith(
            shops: null == shops
                ? _value.shops
                : shops // ignore: cast_nullable_to_non_nullable
                      as int,
            restaurants: null == restaurants
                ? _value.restaurants
                : restaurants // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MerchantCountImplCopyWith<$Res>
    implements $MerchantCountCopyWith<$Res> {
  factory _$$MerchantCountImplCopyWith(
    _$MerchantCountImpl value,
    $Res Function(_$MerchantCountImpl) then,
  ) = __$$MerchantCountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int shops, int restaurants});
}

/// @nodoc
class __$$MerchantCountImplCopyWithImpl<$Res>
    extends _$MerchantCountCopyWithImpl<$Res, _$MerchantCountImpl>
    implements _$$MerchantCountImplCopyWith<$Res> {
  __$$MerchantCountImplCopyWithImpl(
    _$MerchantCountImpl _value,
    $Res Function(_$MerchantCountImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? shops = null, Object? restaurants = null}) {
    return _then(
      _$MerchantCountImpl(
        shops: null == shops
            ? _value.shops
            : shops // ignore: cast_nullable_to_non_nullable
                  as int,
        restaurants: null == restaurants
            ? _value.restaurants
            : restaurants // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MerchantCountImpl implements _MerchantCount {
  _$MerchantCountImpl({required this.shops, required this.restaurants});

  factory _$MerchantCountImpl.fromJson(Map<String, dynamic> json) =>
      _$$MerchantCountImplFromJson(json);

  @override
  final int shops;
  @override
  final int restaurants;

  @override
  String toString() {
    return 'MerchantCount(shops: $shops, restaurants: $restaurants)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MerchantCountImpl &&
            (identical(other.shops, shops) || other.shops == shops) &&
            (identical(other.restaurants, restaurants) ||
                other.restaurants == restaurants));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, shops, restaurants);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MerchantCountImplCopyWith<_$MerchantCountImpl> get copyWith =>
      __$$MerchantCountImplCopyWithImpl<_$MerchantCountImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MerchantCountImplToJson(this);
  }
}

abstract class _MerchantCount implements MerchantCount {
  factory _MerchantCount({
    required final int shops,
    required final int restaurants,
  }) = _$MerchantCountImpl;

  factory _MerchantCount.fromJson(Map<String, dynamic> json) =
      _$MerchantCountImpl.fromJson;

  @override
  int get shops;
  @override
  int get restaurants;
  @override
  @JsonKey(ignore: true)
  _$$MerchantCountImplCopyWith<_$MerchantCountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
