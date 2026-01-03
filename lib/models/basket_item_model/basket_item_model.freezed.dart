// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BasketItemModel _$BasketItemModelFromJson(Map<String, dynamic> json) {
  return _BasketItemModel.fromJson(json);
}

/// @nodoc
mixin _$BasketItemModel {
  int get id => throw _privateConstructorUsedError;
  ProductModel? get product => throw _privateConstructorUsedError;
  RestaurantServiceModel? get service => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BasketItemModelCopyWith<BasketItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketItemModelCopyWith<$Res> {
  factory $BasketItemModelCopyWith(
    BasketItemModel value,
    $Res Function(BasketItemModel) then,
  ) = _$BasketItemModelCopyWithImpl<$Res, BasketItemModel>;
  @useResult
  $Res call({
    int id,
    ProductModel? product,
    RestaurantServiceModel? service,
    int quantity,
  });

  $ProductModelCopyWith<$Res>? get product;
  $RestaurantServiceModelCopyWith<$Res>? get service;
}

/// @nodoc
class _$BasketItemModelCopyWithImpl<$Res, $Val extends BasketItemModel>
    implements $BasketItemModelCopyWith<$Res> {
  _$BasketItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product = freezed,
    Object? service = freezed,
    Object? quantity = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            product: freezed == product
                ? _value.product
                : product // ignore: cast_nullable_to_non_nullable
                      as ProductModel?,
            service: freezed == service
                ? _value.service
                : service // ignore: cast_nullable_to_non_nullable
                      as RestaurantServiceModel?,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductModelCopyWith<$Res>? get product {
    if (_value.product == null) {
      return null;
    }

    return $ProductModelCopyWith<$Res>(_value.product!, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $RestaurantServiceModelCopyWith<$Res>? get service {
    if (_value.service == null) {
      return null;
    }

    return $RestaurantServiceModelCopyWith<$Res>(_value.service!, (value) {
      return _then(_value.copyWith(service: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BasketItemModelImplCopyWith<$Res>
    implements $BasketItemModelCopyWith<$Res> {
  factory _$$BasketItemModelImplCopyWith(
    _$BasketItemModelImpl value,
    $Res Function(_$BasketItemModelImpl) then,
  ) = __$$BasketItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    ProductModel? product,
    RestaurantServiceModel? service,
    int quantity,
  });

  @override
  $ProductModelCopyWith<$Res>? get product;
  @override
  $RestaurantServiceModelCopyWith<$Res>? get service;
}

/// @nodoc
class __$$BasketItemModelImplCopyWithImpl<$Res>
    extends _$BasketItemModelCopyWithImpl<$Res, _$BasketItemModelImpl>
    implements _$$BasketItemModelImplCopyWith<$Res> {
  __$$BasketItemModelImplCopyWithImpl(
    _$BasketItemModelImpl _value,
    $Res Function(_$BasketItemModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product = freezed,
    Object? service = freezed,
    Object? quantity = null,
  }) {
    return _then(
      _$BasketItemModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        product: freezed == product
            ? _value.product
            : product // ignore: cast_nullable_to_non_nullable
                  as ProductModel?,
        service: freezed == service
            ? _value.service
            : service // ignore: cast_nullable_to_non_nullable
                  as RestaurantServiceModel?,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketItemModelImpl implements _BasketItemModel {
  _$BasketItemModelImpl({
    required this.id,
    this.product,
    this.service,
    this.quantity = 0,
  });

  factory _$BasketItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketItemModelImplFromJson(json);

  @override
  final int id;
  @override
  final ProductModel? product;
  @override
  final RestaurantServiceModel? service;
  @override
  @JsonKey()
  final int quantity;

  @override
  String toString() {
    return 'BasketItemModel(id: $id, product: $product, service: $service, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, product, service, quantity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketItemModelImplCopyWith<_$BasketItemModelImpl> get copyWith =>
      __$$BasketItemModelImplCopyWithImpl<_$BasketItemModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketItemModelImplToJson(this);
  }
}

abstract class _BasketItemModel implements BasketItemModel {
  factory _BasketItemModel({
    required final int id,
    final ProductModel? product,
    final RestaurantServiceModel? service,
    final int quantity,
  }) = _$BasketItemModelImpl;

  factory _BasketItemModel.fromJson(Map<String, dynamic> json) =
      _$BasketItemModelImpl.fromJson;

  @override
  int get id;
  @override
  ProductModel? get product;
  @override
  RestaurantServiceModel? get service;
  @override
  int get quantity;
  @override
  @JsonKey(ignore: true)
  _$$BasketItemModelImplCopyWith<_$BasketItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
