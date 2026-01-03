// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'financial_information.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FinancialInformation _$FinancialInformationFromJson(Map<String, dynamic> json) {
  return _FinancialInformation.fromJson(json);
}

/// @nodoc
mixin _$FinancialInformation {
  SourceOfFunds get sourceOfFunds => throw _privateConstructorUsedError;
  String get estimatedAnnualIncome => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FinancialInformationCopyWith<FinancialInformation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialInformationCopyWith<$Res> {
  factory $FinancialInformationCopyWith(
    FinancialInformation value,
    $Res Function(FinancialInformation) then,
  ) = _$FinancialInformationCopyWithImpl<$Res, FinancialInformation>;
  @useResult
  $Res call({SourceOfFunds sourceOfFunds, String estimatedAnnualIncome});
}

/// @nodoc
class _$FinancialInformationCopyWithImpl<
  $Res,
  $Val extends FinancialInformation
>
    implements $FinancialInformationCopyWith<$Res> {
  _$FinancialInformationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceOfFunds = null,
    Object? estimatedAnnualIncome = null,
  }) {
    return _then(
      _value.copyWith(
            sourceOfFunds: null == sourceOfFunds
                ? _value.sourceOfFunds
                : sourceOfFunds // ignore: cast_nullable_to_non_nullable
                      as SourceOfFunds,
            estimatedAnnualIncome: null == estimatedAnnualIncome
                ? _value.estimatedAnnualIncome
                : estimatedAnnualIncome // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinancialInformationImplCopyWith<$Res>
    implements $FinancialInformationCopyWith<$Res> {
  factory _$$FinancialInformationImplCopyWith(
    _$FinancialInformationImpl value,
    $Res Function(_$FinancialInformationImpl) then,
  ) = __$$FinancialInformationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SourceOfFunds sourceOfFunds, String estimatedAnnualIncome});
}

/// @nodoc
class __$$FinancialInformationImplCopyWithImpl<$Res>
    extends _$FinancialInformationCopyWithImpl<$Res, _$FinancialInformationImpl>
    implements _$$FinancialInformationImplCopyWith<$Res> {
  __$$FinancialInformationImplCopyWithImpl(
    _$FinancialInformationImpl _value,
    $Res Function(_$FinancialInformationImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceOfFunds = null,
    Object? estimatedAnnualIncome = null,
  }) {
    return _then(
      _$FinancialInformationImpl(
        sourceOfFunds: null == sourceOfFunds
            ? _value.sourceOfFunds
            : sourceOfFunds // ignore: cast_nullable_to_non_nullable
                  as SourceOfFunds,
        estimatedAnnualIncome: null == estimatedAnnualIncome
            ? _value.estimatedAnnualIncome
            : estimatedAnnualIncome // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinancialInformationImpl implements _FinancialInformation {
  const _$FinancialInformationImpl({
    required this.sourceOfFunds,
    required this.estimatedAnnualIncome,
  });

  factory _$FinancialInformationImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialInformationImplFromJson(json);

  @override
  final SourceOfFunds sourceOfFunds;
  @override
  final String estimatedAnnualIncome;

  @override
  String toString() {
    return 'FinancialInformation(sourceOfFunds: $sourceOfFunds, estimatedAnnualIncome: $estimatedAnnualIncome)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialInformationImpl &&
            (identical(other.sourceOfFunds, sourceOfFunds) ||
                other.sourceOfFunds == sourceOfFunds) &&
            (identical(other.estimatedAnnualIncome, estimatedAnnualIncome) ||
                other.estimatedAnnualIncome == estimatedAnnualIncome));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sourceOfFunds, estimatedAnnualIncome);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialInformationImplCopyWith<_$FinancialInformationImpl>
  get copyWith =>
      __$$FinancialInformationImplCopyWithImpl<_$FinancialInformationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialInformationImplToJson(this);
  }
}

abstract class _FinancialInformation implements FinancialInformation {
  const factory _FinancialInformation({
    required final SourceOfFunds sourceOfFunds,
    required final String estimatedAnnualIncome,
  }) = _$FinancialInformationImpl;

  factory _FinancialInformation.fromJson(Map<String, dynamic> json) =
      _$FinancialInformationImpl.fromJson;

  @override
  SourceOfFunds get sourceOfFunds;
  @override
  String get estimatedAnnualIncome;
  @override
  @JsonKey(ignore: true)
  _$$FinancialInformationImplCopyWith<_$FinancialInformationImpl>
  get copyWith => throw _privateConstructorUsedError;
}
