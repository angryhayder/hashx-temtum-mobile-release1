// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_receipt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TransactionReceipt _$TransactionReceiptFromJson(Map<String, dynamic> json) {
  return _TransactionReceipt.fromJson(json);
}

/// @nodoc
mixin _$TransactionReceipt {
  int get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get hash => throw _privateConstructorUsedError;
  double get rate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransactionReceiptCopyWith<TransactionReceipt> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionReceiptCopyWith<$Res> {
  factory $TransactionReceiptCopyWith(
    TransactionReceipt value,
    $Res Function(TransactionReceipt) then,
  ) = _$TransactionReceiptCopyWithImpl<$Res, TransactionReceipt>;
  @useResult
  $Res call({
    int amount,
    String currency,
    String hash,
    double rate,
    String status,
    String created_at,
  });
}

/// @nodoc
class _$TransactionReceiptCopyWithImpl<$Res, $Val extends TransactionReceipt>
    implements $TransactionReceiptCopyWith<$Res> {
  _$TransactionReceiptCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? currency = null,
    Object? hash = null,
    Object? rate = null,
    Object? status = null,
    Object? created_at = null,
  }) {
    return _then(
      _value.copyWith(
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            hash: null == hash
                ? _value.hash
                : hash // ignore: cast_nullable_to_non_nullable
                      as String,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as double,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            created_at: null == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionReceiptImplCopyWith<$Res>
    implements $TransactionReceiptCopyWith<$Res> {
  factory _$$TransactionReceiptImplCopyWith(
    _$TransactionReceiptImpl value,
    $Res Function(_$TransactionReceiptImpl) then,
  ) = __$$TransactionReceiptImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int amount,
    String currency,
    String hash,
    double rate,
    String status,
    String created_at,
  });
}

/// @nodoc
class __$$TransactionReceiptImplCopyWithImpl<$Res>
    extends _$TransactionReceiptCopyWithImpl<$Res, _$TransactionReceiptImpl>
    implements _$$TransactionReceiptImplCopyWith<$Res> {
  __$$TransactionReceiptImplCopyWithImpl(
    _$TransactionReceiptImpl _value,
    $Res Function(_$TransactionReceiptImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? currency = null,
    Object? hash = null,
    Object? rate = null,
    Object? status = null,
    Object? created_at = null,
  }) {
    return _then(
      _$TransactionReceiptImpl(
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        hash: null == hash
            ? _value.hash
            : hash // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as double,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        created_at: null == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionReceiptImpl implements _TransactionReceipt {
  _$TransactionReceiptImpl({
    required this.amount,
    this.currency = "",
    this.hash = "",
    this.rate = 0.0,
    this.status = "",
    this.created_at = "",
  });

  factory _$TransactionReceiptImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionReceiptImplFromJson(json);

  @override
  final int amount;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final String hash;
  @override
  @JsonKey()
  final double rate;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String created_at;

  @override
  String toString() {
    return 'TransactionReceipt(amount: $amount, currency: $currency, hash: $hash, rate: $rate, status: $status, created_at: $created_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionReceiptImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.hash, hash) || other.hash == hash) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    amount,
    currency,
    hash,
    rate,
    status,
    created_at,
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionReceiptImplCopyWith<_$TransactionReceiptImpl> get copyWith =>
      __$$TransactionReceiptImplCopyWithImpl<_$TransactionReceiptImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionReceiptImplToJson(this);
  }
}

abstract class _TransactionReceipt implements TransactionReceipt {
  factory _TransactionReceipt({
    required final int amount,
    final String currency,
    final String hash,
    final double rate,
    final String status,
    final String created_at,
  }) = _$TransactionReceiptImpl;

  factory _TransactionReceipt.fromJson(Map<String, dynamic> json) =
      _$TransactionReceiptImpl.fromJson;

  @override
  int get amount;
  @override
  String get currency;
  @override
  String get hash;
  @override
  double get rate;
  @override
  String get status;
  @override
  String get created_at;
  @override
  @JsonKey(ignore: true)
  _$$TransactionReceiptImplCopyWith<_$TransactionReceiptImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
