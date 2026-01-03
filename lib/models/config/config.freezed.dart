// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Config _$ConfigFromJson(Map<String, dynamic> json) {
  return _Config.fromJson(json);
}

/// @nodoc
mixin _$Config {
  @JsonKey(name: "total_supply")
  int get totalSupply => throw _privateConstructorUsedError;
  String get symbol => throw _privateConstructorUsedError;
  @JsonKey(name: "token_name")
  String get tokenName => throw _privateConstructorUsedError;
  int get decimals => throw _privateConstructorUsedError;
  @JsonKey(name: "is_paused")
  bool get isPaused => throw _privateConstructorUsedError;
  @JsonKey(name: "conversion_rate")
  num get conversionRate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConfigCopyWith<Config> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConfigCopyWith<$Res> {
  factory $ConfigCopyWith(Config value, $Res Function(Config) then) =
      _$ConfigCopyWithImpl<$Res, Config>;
  @useResult
  $Res call({
    @JsonKey(name: "total_supply") int totalSupply,
    String symbol,
    @JsonKey(name: "token_name") String tokenName,
    int decimals,
    @JsonKey(name: "is_paused") bool isPaused,
    @JsonKey(name: "conversion_rate") num conversionRate,
  });
}

/// @nodoc
class _$ConfigCopyWithImpl<$Res, $Val extends Config>
    implements $ConfigCopyWith<$Res> {
  _$ConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSupply = null,
    Object? symbol = null,
    Object? tokenName = null,
    Object? decimals = null,
    Object? isPaused = null,
    Object? conversionRate = null,
  }) {
    return _then(
      _value.copyWith(
            totalSupply: null == totalSupply
                ? _value.totalSupply
                : totalSupply // ignore: cast_nullable_to_non_nullable
                      as int,
            symbol: null == symbol
                ? _value.symbol
                : symbol // ignore: cast_nullable_to_non_nullable
                      as String,
            tokenName: null == tokenName
                ? _value.tokenName
                : tokenName // ignore: cast_nullable_to_non_nullable
                      as String,
            decimals: null == decimals
                ? _value.decimals
                : decimals // ignore: cast_nullable_to_non_nullable
                      as int,
            isPaused: null == isPaused
                ? _value.isPaused
                : isPaused // ignore: cast_nullable_to_non_nullable
                      as bool,
            conversionRate: null == conversionRate
                ? _value.conversionRate
                : conversionRate // ignore: cast_nullable_to_non_nullable
                      as num,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConfigImplCopyWith<$Res> implements $ConfigCopyWith<$Res> {
  factory _$$ConfigImplCopyWith(
    _$ConfigImpl value,
    $Res Function(_$ConfigImpl) then,
  ) = __$$ConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "total_supply") int totalSupply,
    String symbol,
    @JsonKey(name: "token_name") String tokenName,
    int decimals,
    @JsonKey(name: "is_paused") bool isPaused,
    @JsonKey(name: "conversion_rate") num conversionRate,
  });
}

/// @nodoc
class __$$ConfigImplCopyWithImpl<$Res>
    extends _$ConfigCopyWithImpl<$Res, _$ConfigImpl>
    implements _$$ConfigImplCopyWith<$Res> {
  __$$ConfigImplCopyWithImpl(
    _$ConfigImpl _value,
    $Res Function(_$ConfigImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSupply = null,
    Object? symbol = null,
    Object? tokenName = null,
    Object? decimals = null,
    Object? isPaused = null,
    Object? conversionRate = null,
  }) {
    return _then(
      _$ConfigImpl(
        totalSupply: null == totalSupply
            ? _value.totalSupply
            : totalSupply // ignore: cast_nullable_to_non_nullable
                  as int,
        symbol: null == symbol
            ? _value.symbol
            : symbol // ignore: cast_nullable_to_non_nullable
                  as String,
        tokenName: null == tokenName
            ? _value.tokenName
            : tokenName // ignore: cast_nullable_to_non_nullable
                  as String,
        decimals: null == decimals
            ? _value.decimals
            : decimals // ignore: cast_nullable_to_non_nullable
                  as int,
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
        conversionRate: null == conversionRate
            ? _value.conversionRate
            : conversionRate // ignore: cast_nullable_to_non_nullable
                  as num,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConfigImpl implements _Config {
  const _$ConfigImpl({
    @JsonKey(name: "total_supply") required this.totalSupply,
    required this.symbol,
    @JsonKey(name: "token_name") required this.tokenName,
    required this.decimals,
    @JsonKey(name: "is_paused") this.isPaused = false,
    @JsonKey(name: "conversion_rate") required this.conversionRate,
  });

  factory _$ConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConfigImplFromJson(json);

  @override
  @JsonKey(name: "total_supply")
  final int totalSupply;
  @override
  final String symbol;
  @override
  @JsonKey(name: "token_name")
  final String tokenName;
  @override
  final int decimals;
  @override
  @JsonKey(name: "is_paused")
  final bool isPaused;
  @override
  @JsonKey(name: "conversion_rate")
  final num conversionRate;

  @override
  String toString() {
    return 'Config(totalSupply: $totalSupply, symbol: $symbol, tokenName: $tokenName, decimals: $decimals, isPaused: $isPaused, conversionRate: $conversionRate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConfigImpl &&
            (identical(other.totalSupply, totalSupply) ||
                other.totalSupply == totalSupply) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.tokenName, tokenName) ||
                other.tokenName == tokenName) &&
            (identical(other.decimals, decimals) ||
                other.decimals == decimals) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused) &&
            (identical(other.conversionRate, conversionRate) ||
                other.conversionRate == conversionRate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalSupply,
    symbol,
    tokenName,
    decimals,
    isPaused,
    conversionRate,
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConfigImplCopyWith<_$ConfigImpl> get copyWith =>
      __$$ConfigImplCopyWithImpl<_$ConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConfigImplToJson(this);
  }
}

abstract class _Config implements Config {
  const factory _Config({
    @JsonKey(name: "total_supply") required final int totalSupply,
    required final String symbol,
    @JsonKey(name: "token_name") required final String tokenName,
    required final int decimals,
    @JsonKey(name: "is_paused") final bool isPaused,
    @JsonKey(name: "conversion_rate") required final num conversionRate,
  }) = _$ConfigImpl;

  factory _Config.fromJson(Map<String, dynamic> json) = _$ConfigImpl.fromJson;

  @override
  @JsonKey(name: "total_supply")
  int get totalSupply;
  @override
  String get symbol;
  @override
  @JsonKey(name: "token_name")
  String get tokenName;
  @override
  int get decimals;
  @override
  @JsonKey(name: "is_paused")
  bool get isPaused;
  @override
  @JsonKey(name: "conversion_rate")
  num get conversionRate;
  @override
  @JsonKey(ignore: true)
  _$$ConfigImplCopyWith<_$ConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}