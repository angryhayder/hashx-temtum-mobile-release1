// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_service_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RestaurantServiceData _$RestaurantServiceDataFromJson(
  Map<String, dynamic> json,
) {
  return _RestaurantServiceData.fromJson(json);
}

/// @nodoc
mixin _$RestaurantServiceData {
  String get from => throw _privateConstructorUsedError;
  int get guests_count => throw _privateConstructorUsedError;
  String get to => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RestaurantServiceDataCopyWith<RestaurantServiceData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantServiceDataCopyWith<$Res> {
  factory $RestaurantServiceDataCopyWith(
    RestaurantServiceData value,
    $Res Function(RestaurantServiceData) then,
  ) = _$RestaurantServiceDataCopyWithImpl<$Res, RestaurantServiceData>;
  @useResult
  $Res call({String from, int guests_count, String to});
}

/// @nodoc
class _$RestaurantServiceDataCopyWithImpl<
  $Res,
  $Val extends RestaurantServiceData
>
    implements $RestaurantServiceDataCopyWith<$Res> {
  _$RestaurantServiceDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? guests_count = null,
    Object? to = null,
  }) {
    return _then(
      _value.copyWith(
            from: null == from
                ? _value.from
                : from // ignore: cast_nullable_to_non_nullable
                      as String,
            guests_count: null == guests_count
                ? _value.guests_count
                : guests_count // ignore: cast_nullable_to_non_nullable
                      as int,
            to: null == to
                ? _value.to
                : to // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RestaurantServiceDataImplCopyWith<$Res>
    implements $RestaurantServiceDataCopyWith<$Res> {
  factory _$$RestaurantServiceDataImplCopyWith(
    _$RestaurantServiceDataImpl value,
    $Res Function(_$RestaurantServiceDataImpl) then,
  ) = __$$RestaurantServiceDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String from, int guests_count, String to});
}

/// @nodoc
class __$$RestaurantServiceDataImplCopyWithImpl<$Res>
    extends
        _$RestaurantServiceDataCopyWithImpl<$Res, _$RestaurantServiceDataImpl>
    implements _$$RestaurantServiceDataImplCopyWith<$Res> {
  __$$RestaurantServiceDataImplCopyWithImpl(
    _$RestaurantServiceDataImpl _value,
    $Res Function(_$RestaurantServiceDataImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? guests_count = null,
    Object? to = null,
  }) {
    return _then(
      _$RestaurantServiceDataImpl(
        from: null == from
            ? _value.from
            : from // ignore: cast_nullable_to_non_nullable
                  as String,
        guests_count: null == guests_count
            ? _value.guests_count
            : guests_count // ignore: cast_nullable_to_non_nullable
                  as int,
        to: null == to
            ? _value.to
            : to // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RestaurantServiceDataImpl implements _RestaurantServiceData {
  _$RestaurantServiceDataImpl({
    this.from = "",
    this.guests_count = 0,
    this.to = "",
  });

  factory _$RestaurantServiceDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantServiceDataImplFromJson(json);

  @override
  @JsonKey()
  final String from;
  @override
  @JsonKey()
  final int guests_count;
  @override
  @JsonKey()
  final String to;

  @override
  String toString() {
    return 'RestaurantServiceData(from: $from, guests_count: $guests_count, to: $to)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantServiceDataImpl &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.guests_count, guests_count) ||
                other.guests_count == guests_count) &&
            (identical(other.to, to) || other.to == to));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, from, guests_count, to);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantServiceDataImplCopyWith<_$RestaurantServiceDataImpl>
  get copyWith =>
      __$$RestaurantServiceDataImplCopyWithImpl<_$RestaurantServiceDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RestaurantServiceDataImplToJson(this);
  }
}

abstract class _RestaurantServiceData implements RestaurantServiceData {
  factory _RestaurantServiceData({
    final String from,
    final int guests_count,
    final String to,
  }) = _$RestaurantServiceDataImpl;

  factory _RestaurantServiceData.fromJson(Map<String, dynamic> json) =
      _$RestaurantServiceDataImpl.fromJson;

  @override
  String get from;
  @override
  int get guests_count;
  @override
  String get to;
  @override
  @JsonKey(ignore: true)
  _$$RestaurantServiceDataImplCopyWith<_$RestaurantServiceDataImpl>
  get copyWith => throw _privateConstructorUsedError;
}
