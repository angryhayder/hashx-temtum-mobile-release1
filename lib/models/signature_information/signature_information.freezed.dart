// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signature_information.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SignatureInformation _$SignatureInformationFromJson(Map<String, dynamic> json) {
  return _SignatureInformation.fromJson(json);
}

/// @nodoc
mixin _$SignatureInformation {
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SignatureInformationCopyWith<SignatureInformation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignatureInformationCopyWith<$Res> {
  factory $SignatureInformationCopyWith(
    SignatureInformation value,
    $Res Function(SignatureInformation) then,
  ) = _$SignatureInformationCopyWithImpl<$Res, SignatureInformation>;
  @useResult
  $Res call({String firstName, String lastName, String date});
}

/// @nodoc
class _$SignatureInformationCopyWithImpl<
  $Res,
  $Val extends SignatureInformation
>
    implements $SignatureInformationCopyWith<$Res> {
  _$SignatureInformationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? date = null,
  }) {
    return _then(
      _value.copyWith(
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SignatureInformationImplCopyWith<$Res>
    implements $SignatureInformationCopyWith<$Res> {
  factory _$$SignatureInformationImplCopyWith(
    _$SignatureInformationImpl value,
    $Res Function(_$SignatureInformationImpl) then,
  ) = __$$SignatureInformationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String firstName, String lastName, String date});
}

/// @nodoc
class __$$SignatureInformationImplCopyWithImpl<$Res>
    extends _$SignatureInformationCopyWithImpl<$Res, _$SignatureInformationImpl>
    implements _$$SignatureInformationImplCopyWith<$Res> {
  __$$SignatureInformationImplCopyWithImpl(
    _$SignatureInformationImpl _value,
    $Res Function(_$SignatureInformationImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? date = null,
  }) {
    return _then(
      _$SignatureInformationImpl(
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SignatureInformationImpl
    with DiagnosticableTreeMixin
    implements _SignatureInformation {
  const _$SignatureInformationImpl({
    required this.firstName,
    required this.lastName,
    required this.date,
  });

  factory _$SignatureInformationImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignatureInformationImplFromJson(json);

  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String date;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SignatureInformation(firstName: $firstName, lastName: $lastName, date: $date)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SignatureInformation'))
      ..add(DiagnosticsProperty('firstName', firstName))
      ..add(DiagnosticsProperty('lastName', lastName))
      ..add(DiagnosticsProperty('date', date));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignatureInformationImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, firstName, lastName, date);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SignatureInformationImplCopyWith<_$SignatureInformationImpl>
  get copyWith =>
      __$$SignatureInformationImplCopyWithImpl<_$SignatureInformationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SignatureInformationImplToJson(this);
  }
}

abstract class _SignatureInformation implements SignatureInformation {
  const factory _SignatureInformation({
    required final String firstName,
    required final String lastName,
    required final String date,
  }) = _$SignatureInformationImpl;

  factory _SignatureInformation.fromJson(Map<String, dynamic> json) =
      _$SignatureInformationImpl.fromJson;

  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String get date;
  @override
  @JsonKey(ignore: true)
  _$$SignatureInformationImplCopyWith<_$SignatureInformationImpl>
  get copyWith => throw _privateConstructorUsedError;
}
