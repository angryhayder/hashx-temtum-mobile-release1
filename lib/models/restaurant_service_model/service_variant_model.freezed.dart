// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_variant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ServiceVariantModel _$ServiceVariantModelFromJson(Map<String, dynamic> json) {
  return _ServiceVariantModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceVariantModel {
  String get name => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ServiceVariantModelCopyWith<ServiceVariantModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceVariantModelCopyWith<$Res> {
  factory $ServiceVariantModelCopyWith(
    ServiceVariantModel value,
    $Res Function(ServiceVariantModel) then,
  ) = _$ServiceVariantModelCopyWithImpl<$Res, ServiceVariantModel>;
  @useResult
  $Res call({String name, double price});
}

/// @nodoc
class _$ServiceVariantModelCopyWithImpl<$Res, $Val extends ServiceVariantModel>
    implements $ServiceVariantModelCopyWith<$Res> {
  _$ServiceVariantModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? price = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ServiceVariantModelImplCopyWith<$Res>
    implements $ServiceVariantModelCopyWith<$Res> {
  factory _$$ServiceVariantModelImplCopyWith(
    _$ServiceVariantModelImpl value,
    $Res Function(_$ServiceVariantModelImpl) then,
  ) = __$$ServiceVariantModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, double price});
}

/// @nodoc
class __$$ServiceVariantModelImplCopyWithImpl<$Res>
    extends _$ServiceVariantModelCopyWithImpl<$Res, _$ServiceVariantModelImpl>
    implements _$$ServiceVariantModelImplCopyWith<$Res> {
  __$$ServiceVariantModelImplCopyWithImpl(
    _$ServiceVariantModelImpl _value,
    $Res Function(_$ServiceVariantModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? price = null}) {
    return _then(
      _$ServiceVariantModelImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceVariantModelImpl implements _ServiceVariantModel {
  _$ServiceVariantModelImpl({required this.name, required this.price});

  factory _$ServiceVariantModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceVariantModelImplFromJson(json);

  @override
  final String name;
  @override
  final double price;

  @override
  String toString() {
    return 'ServiceVariantModel(name: $name, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceVariantModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, price);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceVariantModelImplCopyWith<_$ServiceVariantModelImpl> get copyWith =>
      __$$ServiceVariantModelImplCopyWithImpl<_$ServiceVariantModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceVariantModelImplToJson(this);
  }
}

abstract class _ServiceVariantModel implements ServiceVariantModel {
  factory _ServiceVariantModel({
    required final String name,
    required final double price,
  }) = _$ServiceVariantModelImpl;

  factory _ServiceVariantModel.fromJson(Map<String, dynamic> json) =
      _$ServiceVariantModelImpl.fromJson;

  @override
  String get name;
  @override
  double get price;
  @override
  @JsonKey(ignore: true)
  _$$ServiceVariantModelImplCopyWith<_$ServiceVariantModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
