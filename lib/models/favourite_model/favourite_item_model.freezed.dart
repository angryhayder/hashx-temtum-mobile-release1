// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favourite_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-providers');

FavouriteItemModel _$FavouriteItemModelFromJson(Map<String, dynamic> json) {
  return _FavouriteItemModel.fromJson(json);
}

/// @nodoc
mixin _$FavouriteItemModel {
  int? get product_id => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  int? get service_id => throw _privateConstructorUsedError;
  List<ServiceVariantModel>? get add_ons => throw _privateConstructorUsedError;
  List<ServiceVariantModel>? get beverage_pairings =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FavouriteItemModelCopyWith<FavouriteItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FavouriteItemModelCopyWith<$Res> {
  factory $FavouriteItemModelCopyWith(
          FavouriteItemModel value, $Res Function(FavouriteItemModel) then) =
      _$FavouriteItemModelCopyWithImpl<$Res, FavouriteItemModel>;
  @useResult
  $Res call(
      {int? product_id,
      int quantity,
      int? service_id,
      List<ServiceVariantModel>? add_ons,
      List<ServiceVariantModel>? beverage_pairings});
}

/// @nodoc
class _$FavouriteItemModelCopyWithImpl<$Res, $Val extends FavouriteItemModel>
    implements $FavouriteItemModelCopyWith<$Res> {
  _$FavouriteItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product_id = freezed,
    Object? quantity = null,
    Object? service_id = freezed,
    Object? add_ons = freezed,
    Object? beverage_pairings = freezed,
  }) {
    return _then(_value.copyWith(
      product_id: freezed == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as int?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      service_id: freezed == service_id
          ? _value.service_id
          : service_id // ignore: cast_nullable_to_non_nullable
              as int?,
      add_ons: freezed == add_ons
          ? _value.add_ons
          : add_ons // ignore: cast_nullable_to_non_nullable
              as List<ServiceVariantModel>?,
      beverage_pairings: freezed == beverage_pairings
          ? _value.beverage_pairings
          : beverage_pairings // ignore: cast_nullable_to_non_nullable
              as List<ServiceVariantModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FavouriteItemModelImplCopyWith<$Res>
    implements $FavouriteItemModelCopyWith<$Res> {
  factory _$$FavouriteItemModelImplCopyWith(_$FavouriteItemModelImpl value,
          $Res Function(_$FavouriteItemModelImpl) then) =
      __$$FavouriteItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? product_id,
      int quantity,
      int? service_id,
      List<ServiceVariantModel>? add_ons,
      List<ServiceVariantModel>? beverage_pairings});
}

/// @nodoc
class __$$FavouriteItemModelImplCopyWithImpl<$Res>
    extends _$FavouriteItemModelCopyWithImpl<$Res, _$FavouriteItemModelImpl>
    implements _$$FavouriteItemModelImplCopyWith<$Res> {
  __$$FavouriteItemModelImplCopyWithImpl(_$FavouriteItemModelImpl _value,
      $Res Function(_$FavouriteItemModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product_id = freezed,
    Object? quantity = null,
    Object? service_id = freezed,
    Object? add_ons = freezed,
    Object? beverage_pairings = freezed,
  }) {
    return _then(_$FavouriteItemModelImpl(
      product_id: freezed == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as int?,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      service_id: freezed == service_id
          ? _value.service_id
          : service_id // ignore: cast_nullable_to_non_nullable
              as int?,
      add_ons: freezed == add_ons
          ? _value._add_ons
          : add_ons // ignore: cast_nullable_to_non_nullable
              as List<ServiceVariantModel>?,
      beverage_pairings: freezed == beverage_pairings
          ? _value._beverage_pairings
          : beverage_pairings // ignore: cast_nullable_to_non_nullable
              as List<ServiceVariantModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FavouriteItemModelImpl implements _FavouriteItemModel {
  _$FavouriteItemModelImpl(
      {this.product_id,
      required this.quantity,
      this.service_id,
      final List<ServiceVariantModel>? add_ons,
      final List<ServiceVariantModel>? beverage_pairings})
      : _add_ons = add_ons,
        _beverage_pairings = beverage_pairings;

  factory _$FavouriteItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FavouriteItemModelImplFromJson(json);

  @override
  final int? product_id;
  @override
  final int quantity;
  @override
  final int? service_id;
  final List<ServiceVariantModel>? _add_ons;
  @override
  List<ServiceVariantModel>? get add_ons {
    final value = _add_ons;
    if (value == null) return null;
    if (_add_ons is EqualUnmodifiableListView) return _add_ons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<ServiceVariantModel>? _beverage_pairings;
  @override
  List<ServiceVariantModel>? get beverage_pairings {
    final value = _beverage_pairings;
    if (value == null) return null;
    if (_beverage_pairings is EqualUnmodifiableListView)
      return _beverage_pairings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'FavouriteItemModel(product_id: $product_id, quantity: $quantity, service_id: $service_id, add_ons: $add_ons, beverage_pairings: $beverage_pairings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FavouriteItemModelImpl &&
            (identical(other.product_id, product_id) ||
                other.product_id == product_id) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.service_id, service_id) ||
                other.service_id == service_id) &&
            const DeepCollectionEquality().equals(other._add_ons, _add_ons) &&
            const DeepCollectionEquality()
                .equals(other._beverage_pairings, _beverage_pairings));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      product_id,
      quantity,
      service_id,
      const DeepCollectionEquality().hash(_add_ons),
      const DeepCollectionEquality().hash(_beverage_pairings));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FavouriteItemModelImplCopyWith<_$FavouriteItemModelImpl> get copyWith =>
      __$$FavouriteItemModelImplCopyWithImpl<_$FavouriteItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FavouriteItemModelImplToJson(
      this,
    );
  }
}

abstract class _FavouriteItemModel implements FavouriteItemModel {
  factory _FavouriteItemModel(
          {final int? product_id,
          required final int quantity,
          final int? service_id,
          final List<ServiceVariantModel>? add_ons,
          final List<ServiceVariantModel>? beverage_pairings}) =
      _$FavouriteItemModelImpl;

  factory _FavouriteItemModel.fromJson(Map<String, dynamic> json) =
      _$FavouriteItemModelImpl.fromJson;

  @override
  int? get product_id;
  @override
  int get quantity;
  @override
  int? get service_id;
  @override
  List<ServiceVariantModel>? get add_ons;
  @override
  List<ServiceVariantModel>? get beverage_pairings;
  @override
  @JsonKey(ignore: true)
  _$$FavouriteItemModelImplCopyWith<_$FavouriteItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
