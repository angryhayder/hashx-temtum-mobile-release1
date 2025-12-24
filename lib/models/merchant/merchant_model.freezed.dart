// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'merchant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MerchantModel _$MerchantModelFromJson(Map<String, dynamic> json) {
  return _MerchantModel.fromJson(json);
}

/// @nodoc
mixin _$MerchantModel {
  int get id => throw _privateConstructorUsedError;
  String get shop_front_image => throw _privateConstructorUsedError;
  String get shop_name => throw _privateConstructorUsedError;
  List<ProductModel> get products => throw _privateConstructorUsedError;
  List<RestaurantServiceModel> get services =>
      throw _privateConstructorUsedError;
  String get business_nature => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MerchantModelCopyWith<MerchantModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MerchantModelCopyWith<$Res> {
  factory $MerchantModelCopyWith(
    MerchantModel value,
    $Res Function(MerchantModel) then,
  ) = _$MerchantModelCopyWithImpl<$Res, MerchantModel>;
  @useResult
  $Res call({
    int id,
    String shop_front_image,
    String shop_name,
    List<ProductModel> products,
    List<RestaurantServiceModel> services,
    String business_nature,
  });
}

/// @nodoc
class _$MerchantModelCopyWithImpl<$Res, $Val extends MerchantModel>
    implements $MerchantModelCopyWith<$Res> {
  _$MerchantModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? shop_front_image = null,
    Object? shop_name = null,
    Object? products = null,
    Object? services = null,
    Object? business_nature = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            shop_front_image: null == shop_front_image
                ? _value.shop_front_image
                : shop_front_image // ignore: cast_nullable_to_non_nullable
                      as String,
            shop_name: null == shop_name
                ? _value.shop_name
                : shop_name // ignore: cast_nullable_to_non_nullable
                      as String,
            products: null == products
                ? _value.products
                : products // ignore: cast_nullable_to_non_nullable
                      as List<ProductModel>,
            services: null == services
                ? _value.services
                : services // ignore: cast_nullable_to_non_nullable
                      as List<RestaurantServiceModel>,
            business_nature: null == business_nature
                ? _value.business_nature
                : business_nature // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MerchantModelImplCopyWith<$Res>
    implements $MerchantModelCopyWith<$Res> {
  factory _$$MerchantModelImplCopyWith(
    _$MerchantModelImpl value,
    $Res Function(_$MerchantModelImpl) then,
  ) = __$$MerchantModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String shop_front_image,
    String shop_name,
    List<ProductModel> products,
    List<RestaurantServiceModel> services,
    String business_nature,
  });
}

/// @nodoc
class __$$MerchantModelImplCopyWithImpl<$Res>
    extends _$MerchantModelCopyWithImpl<$Res, _$MerchantModelImpl>
    implements _$$MerchantModelImplCopyWith<$Res> {
  __$$MerchantModelImplCopyWithImpl(
    _$MerchantModelImpl _value,
    $Res Function(_$MerchantModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? shop_front_image = null,
    Object? shop_name = null,
    Object? products = null,
    Object? services = null,
    Object? business_nature = null,
  }) {
    return _then(
      _$MerchantModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        shop_front_image: null == shop_front_image
            ? _value.shop_front_image
            : shop_front_image // ignore: cast_nullable_to_non_nullable
                  as String,
        shop_name: null == shop_name
            ? _value.shop_name
            : shop_name // ignore: cast_nullable_to_non_nullable
                  as String,
        products: null == products
            ? _value._products
            : products // ignore: cast_nullable_to_non_nullable
                  as List<ProductModel>,
        services: null == services
            ? _value._services
            : services // ignore: cast_nullable_to_non_nullable
                  as List<RestaurantServiceModel>,
        business_nature: null == business_nature
            ? _value.business_nature
            : business_nature // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MerchantModelImpl implements _MerchantModel {
  const _$MerchantModelImpl({
    required this.id,
    required this.shop_front_image,
    required this.shop_name,
    final List<ProductModel> products = const [],
    final List<RestaurantServiceModel> services = const [],
    required this.business_nature,
  }) : _products = products,
       _services = services;

  factory _$MerchantModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MerchantModelImplFromJson(json);

  @override
  final int id;
  @override
  final String shop_front_image;
  @override
  final String shop_name;
  final List<ProductModel> _products;
  @override
  @JsonKey()
  List<ProductModel> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  final List<RestaurantServiceModel> _services;
  @override
  @JsonKey()
  List<RestaurantServiceModel> get services {
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_services);
  }

  @override
  final String business_nature;

  @override
  String toString() {
    return 'MerchantModel(id: $id, shop_front_image: $shop_front_image, shop_name: $shop_name, products: $products, services: $services, business_nature: $business_nature)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MerchantModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.shop_front_image, shop_front_image) ||
                other.shop_front_image == shop_front_image) &&
            (identical(other.shop_name, shop_name) ||
                other.shop_name == shop_name) &&
            const DeepCollectionEquality().equals(other._products, _products) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            (identical(other.business_nature, business_nature) ||
                other.business_nature == business_nature));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    shop_front_image,
    shop_name,
    const DeepCollectionEquality().hash(_products),
    const DeepCollectionEquality().hash(_services),
    business_nature,
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MerchantModelImplCopyWith<_$MerchantModelImpl> get copyWith =>
      __$$MerchantModelImplCopyWithImpl<_$MerchantModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MerchantModelImplToJson(this);
  }
}

abstract class _MerchantModel implements MerchantModel {
  const factory _MerchantModel({
    required final int id,
    required final String shop_front_image,
    required final String shop_name,
    final List<ProductModel> products,
    final List<RestaurantServiceModel> services,
    required final String business_nature,
  }) = _$MerchantModelImpl;

  factory _MerchantModel.fromJson(Map<String, dynamic> json) =
      _$MerchantModelImpl.fromJson;

  @override
  int get id;
  @override
  String get shop_front_image;
  @override
  String get shop_name;
  @override
  List<ProductModel> get products;
  @override
  List<RestaurantServiceModel> get services;
  @override
  String get business_nature;
  @override
  @JsonKey(ignore: true)
  _$$MerchantModelImplCopyWith<_$MerchantModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
