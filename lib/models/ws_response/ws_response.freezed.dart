// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ws_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WsResponse _$WsResponseFromJson(Map<String, dynamic> json) {
  return _WsResponse.fromJson(json);
}

/// @nodoc
mixin _$WsResponse {
  @JsonKey(unknownEnumValue: EventType.unknown)
  EventType get event => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WsResponseCopyWith<WsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WsResponseCopyWith<$Res> {
  factory $WsResponseCopyWith(
    WsResponse value,
    $Res Function(WsResponse) then,
  ) = _$WsResponseCopyWithImpl<$Res, WsResponse>;
  @useResult
  $Res call({
    @JsonKey(unknownEnumValue: EventType.unknown) EventType event,
    String message,
  });
}

/// @nodoc
class _$WsResponseCopyWithImpl<$Res, $Val extends WsResponse>
    implements $WsResponseCopyWith<$Res> {
  _$WsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? event = null, Object? message = null}) {
    return _then(
      _value.copyWith(
            event: null == event
                ? _value.event
                : event // ignore: cast_nullable_to_non_nullable
                      as EventType,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WsResponseImplCopyWith<$Res>
    implements $WsResponseCopyWith<$Res> {
  factory _$$WsResponseImplCopyWith(
    _$WsResponseImpl value,
    $Res Function(_$WsResponseImpl) then,
  ) = __$$WsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(unknownEnumValue: EventType.unknown) EventType event,
    String message,
  });
}

/// @nodoc
class __$$WsResponseImplCopyWithImpl<$Res>
    extends _$WsResponseCopyWithImpl<$Res, _$WsResponseImpl>
    implements _$$WsResponseImplCopyWith<$Res> {
  __$$WsResponseImplCopyWithImpl(
    _$WsResponseImpl _value,
    $Res Function(_$WsResponseImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? event = null, Object? message = null}) {
    return _then(
      _$WsResponseImpl(
        event: null == event
            ? _value.event
            : event // ignore: cast_nullable_to_non_nullable
                  as EventType,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WsResponseImpl implements _WsResponse {
  const _$WsResponseImpl({
    @JsonKey(unknownEnumValue: EventType.unknown) required this.event,
    required this.message,
  });

  factory _$WsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WsResponseImplFromJson(json);

  @override
  @JsonKey(unknownEnumValue: EventType.unknown)
  final EventType event;
  @override
  final String message;

  @override
  String toString() {
    return 'WsResponse(event: $event, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsResponseImpl &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, event, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WsResponseImplCopyWith<_$WsResponseImpl> get copyWith =>
      __$$WsResponseImplCopyWithImpl<_$WsResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WsResponseImplToJson(this);
  }
}

abstract class _WsResponse implements WsResponse {
  const factory _WsResponse({
    @JsonKey(unknownEnumValue: EventType.unknown)
    required final EventType event,
    required final String message,
  }) = _$WsResponseImpl;

  factory _WsResponse.fromJson(Map<String, dynamic> json) =
      _$WsResponseImpl.fromJson;

  @override
  @JsonKey(unknownEnumValue: EventType.unknown)
  EventType get event;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$WsResponseImplCopyWith<_$WsResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
