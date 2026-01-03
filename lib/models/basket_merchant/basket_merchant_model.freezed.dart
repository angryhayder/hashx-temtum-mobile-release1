// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_merchant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BasketMerchantModel _$BasketMerchantModelFromJson(Map<String, dynamic> json) {
  return _BasketMerchantModel.fromJson(json);
}

/// @nodoc
mixin _$BasketMerchantModel {
  int get id => throw _privateConstructorUsedError;
  String get first_name => throw _privateConstructorUsedError;
  String get last_name => throw _privateConstructorUsedError;
  String get shopname => throw _privateConstructorUsedError;
  String get business_nature => throw _privateConstructorUsedError;
  String get front_image => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BasketMerchantModelCopyWith<BasketMerchantModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketMerchantModelCopyWith<$Res> {
  factory $BasketMerchantModelCopyWith(
    BasketMerchantModel value,
    $Res Function(BasketMerchantModel) then,
  ) = _$BasketMerchantModelCopyWithImpl<$Res, BasketMerchantModel>;
  @useResult
  $Res call({
    int id,
    String first_name,
    String last_name,
    String shopname,
    String business_nature,
    String front_image,
  });
}

/// @nodoc
class _$BasketMerchantModelCopyWithImpl<$Res, $Val extends BasketMerchantModel>
    implements $BasketMerchantModelCopyWith<$Res> {
  _$BasketMerchantModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? first_name = null,
    Object? last_name = null,
    Object? shopname = null,
    Object? business_nature = null,
    Object? front_image = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            first_name: null == first_name
                ? _value.first_name
                : first_name // ignore: cast_nullable_to_non_nullable
                      as String,
            last_name: null == last_name
                ? _value.last_name
                : last_name // ignore: cast_nullable_to_non_nullable
                      as String,
            shopname: null == shopname
                ? _value.shopname
                : shopname // ignore: cast_nullable_to_non_nullable
                      as String,
            business_nature: null == business_nature
                ? _value.business_nature
                : business_nature // ignore: cast_nullable_to_non_nullable
                      as String,
            front_image: null == front_image
                ? _value.front_image
                : front_image // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BasketMerchantModelImplCopyWith<$Res>
    implements $BasketMerchantModelCopyWith<$Res> {
  factory _$$BasketMerchantModelImplCopyWith(
    _$BasketMerchantModelImpl value,
    $Res Function(_$BasketMerchantModelImpl) then,
  ) = __$$BasketMerchantModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String first_name,
    String last_name,
    String shopname,
    String business_nature,
    String front_image,
  });
}

/// @nodoc
class __$$BasketMerchantModelImplCopyWithImpl<$Res>
    extends _$BasketMerchantModelCopyWithImpl<$Res, _$BasketMerchantModelImpl>
    implements _$$BasketMerchantModelImplCopyWith<$Res> {
  __$$BasketMerchantModelImplCopyWithImpl(
    _$BasketMerchantModelImpl _value,
    $Res Function(_$BasketMerchantModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? first_name = null,
    Object? last_name = null,
    Object? shopname = null,
    Object? business_nature = null,
    Object? front_image = null,
  }) {
    return _then(
      _$BasketMerchantModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        first_name: null == first_name
            ? _value.first_name
            : first_name // ignore: cast_nullable_to_non_nullable
                  as String,
        last_name: null == last_name
            ? _value.last_name
            : last_name // ignore: cast_nullable_to_non_nullable
                  as String,
        shopname: null == shopname
            ? _value.shopname
            : shopname // ignore: cast_nullable_to_non_nullable
                  as String,
        business_nature: null == business_nature
            ? _value.business_nature
            : business_nature // ignore: cast_nullable_to_non_nullable
                  as String,
        front_image: null == front_image
            ? _value.front_image
            : front_image // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketMerchantModelImpl implements _BasketMerchantModel {
  _$BasketMerchantModelImpl({
    required this.id,
    this.first_name = "",
    this.last_name = "",
    this.shopname = "",
    this.business_nature = "",
    this.front_image = "",
  });

  factory _$BasketMerchantModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketMerchantModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey()
  final String first_name;
  @override
  @JsonKey()
  final String last_name;
  @override
  @JsonKey()
  final String shopname;
  @override
  @JsonKey()
  final String business_nature;
  @override
  @JsonKey()
  final String front_image;

  @override
  String toString() {
    return 'BasketMerchantModel(id: $id, first_name: $first_name, last_name: $last_name, shopname: $shopname, business_nature: $business_nature, front_image: $front_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketMerchantModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.first_name, first_name) ||
                other.first_name == first_name) &&
            (identical(other.last_name, last_name) ||
                other.last_name == last_name) &&
            (identical(other.shopname, shopname) ||
                other.shopname == shopname) &&
            (identical(other.business_nature, business_nature) ||
                other.business_nature == business_nature) &&
            (identical(other.front_image, front_image) ||
                other.front_image == front_image));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    first_name,
    last_name,
    shopname,
    business_nature,
    front_image,
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketMerchantModelImplCopyWith<_$BasketMerchantModelImpl> get copyWith =>
      __$$BasketMerchantModelImplCopyWithImpl<_$BasketMerchantModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketMerchantModelImplToJson(this);
  }
}

abstract class _BasketMerchantModel implements BasketMerchantModel {
  factory _BasketMerchantModel({
    required final int id,
    final String first_name,
    final String last_name,
    final String shopname,
    final String business_nature,
    final String front_image,
  }) = _$BasketMerchantModelImpl;

  factory _BasketMerchantModel.fromJson(Map<String, dynamic> json) =
      _$BasketMerchantModelImpl.fromJson;

  @override
  int get id;
  @override
  String get first_name;
  @override
  String get last_name;
  @override
  String get shopname;
  @override
  String get business_nature;
  @override
  String get front_image;
  @override
  @JsonKey(ignore: true)
  _$$BasketMerchantModelImplCopyWith<_$BasketMerchantModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
