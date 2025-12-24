// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_information.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AddressInformation _$AddressInformationFromJson(Map<String, dynamic> json) {
  return _AddressInformation.fromJson(json);
}

/// @nodoc
mixin _$AddressInformation {
  String get streetName => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get postalCode => throw _privateConstructorUsedError;
  String get country => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddressInformationCopyWith<AddressInformation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddressInformationCopyWith<$Res> {
  factory $AddressInformationCopyWith(
    AddressInformation value,
    $Res Function(AddressInformation) then,
  ) = _$AddressInformationCopyWithImpl<$Res, AddressInformation>;
  @useResult
  $Res call({
    String streetName,
    String city,
    String state,
    String postalCode,
    String country,
  });
}

/// @nodoc
class _$AddressInformationCopyWithImpl<$Res, $Val extends AddressInformation>
    implements $AddressInformationCopyWith<$Res> {
  _$AddressInformationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? streetName = null,
    Object? city = null,
    Object? state = null,
    Object? postalCode = null,
    Object? country = null,
  }) {
    return _then(
      _value.copyWith(
            streetName: null == streetName
                ? _value.streetName
                : streetName // ignore: cast_nullable_to_non_nullable
                      as String,
            city: null == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
            postalCode: null == postalCode
                ? _value.postalCode
                : postalCode // ignore: cast_nullable_to_non_nullable
                      as String,
            country: null == country
                ? _value.country
                : country // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AddressInformationImplCopyWith<$Res>
    implements $AddressInformationCopyWith<$Res> {
  factory _$$AddressInformationImplCopyWith(
    _$AddressInformationImpl value,
    $Res Function(_$AddressInformationImpl) then,
  ) = __$$AddressInformationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String streetName,
    String city,
    String state,
    String postalCode,
    String country,
  });
}

/// @nodoc
class __$$AddressInformationImplCopyWithImpl<$Res>
    extends _$AddressInformationCopyWithImpl<$Res, _$AddressInformationImpl>
    implements _$$AddressInformationImplCopyWith<$Res> {
  __$$AddressInformationImplCopyWithImpl(
    _$AddressInformationImpl _value,
    $Res Function(_$AddressInformationImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? streetName = null,
    Object? city = null,
    Object? state = null,
    Object? postalCode = null,
    Object? country = null,
  }) {
    return _then(
      _$AddressInformationImpl(
        streetName: null == streetName
            ? _value.streetName
            : streetName // ignore: cast_nullable_to_non_nullable
                  as String,
        city: null == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
        postalCode: null == postalCode
            ? _value.postalCode
            : postalCode // ignore: cast_nullable_to_non_nullable
                  as String,
        country: null == country
            ? _value.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AddressInformationImpl implements _AddressInformation {
  const _$AddressInformationImpl({
    required this.streetName,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
  });

  factory _$AddressInformationImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddressInformationImplFromJson(json);

  @override
  final String streetName;
  @override
  final String city;
  @override
  final String state;
  @override
  final String postalCode;
  @override
  final String country;

  @override
  String toString() {
    return 'AddressInformation(streetName: $streetName, city: $city, state: $state, postalCode: $postalCode, country: $country)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddressInformationImpl &&
            (identical(other.streetName, streetName) ||
                other.streetName == streetName) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode) &&
            (identical(other.country, country) || other.country == country));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, streetName, city, state, postalCode, country);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddressInformationImplCopyWith<_$AddressInformationImpl> get copyWith =>
      __$$AddressInformationImplCopyWithImpl<_$AddressInformationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AddressInformationImplToJson(this);
  }
}

abstract class _AddressInformation implements AddressInformation {
  const factory _AddressInformation({
    required final String streetName,
    required final String city,
    required final String state,
    required final String postalCode,
    required final String country,
  }) = _$AddressInformationImpl;

  factory _AddressInformation.fromJson(Map<String, dynamic> json) =
      _$AddressInformationImpl.fromJson;

  @override
  String get streetName;
  @override
  String get city;
  @override
  String get state;
  @override
  String get postalCode;
  @override
  String get country;
  @override
  @JsonKey(ignore: true)
  _$$AddressInformationImplCopyWith<_$AddressInformationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
