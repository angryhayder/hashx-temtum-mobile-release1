// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BasketModel _$BasketModelFromJson(Map<String, dynamic> json) {
  return _BasketModel.fromJson(json);
}

/// @nodoc
mixin _$BasketModel {
  int get id => throw _privateConstructorUsedError;
  int get items_count => throw _privateConstructorUsedError;
  BasketMerchantModel get merchant => throw _privateConstructorUsedError;
  List<BasketItemModel> get items => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BasketModelCopyWith<BasketModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketModelCopyWith<$Res> {
  factory $BasketModelCopyWith(
          BasketModel value, $Res Function(BasketModel) then) =
      _$BasketModelCopyWithImpl<$Res, BasketModel>;
  @useResult
  $Res call(
      {int id,
      int items_count,
      BasketMerchantModel merchant,
      List<BasketItemModel> items});

  $BasketMerchantModelCopyWith<$Res> get merchant;
}

/// @nodoc
class _$BasketModelCopyWithImpl<$Res, $Val extends BasketModel>
    implements $BasketModelCopyWith<$Res> {
  _$BasketModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? items_count = null,
    Object? merchant = null,
    Object? items = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      items_count: null == items_count
          ? _value.items_count
          : items_count // ignore: cast_nullable_to_non_nullable
              as int,
      merchant: null == merchant
          ? _value.merchant
          : merchant // ignore: cast_nullable_to_non_nullable
              as BasketMerchantModel,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<BasketItemModel>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $BasketMerchantModelCopyWith<$Res> get merchant {
    return $BasketMerchantModelCopyWith<$Res>(_value.merchant, (value) {
      return _then(_value.copyWith(merchant: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BasketModelImplCopyWith<$Res>
    implements $BasketModelCopyWith<$Res> {
  factory _$$BasketModelImplCopyWith(
          _$BasketModelImpl value, $Res Function(_$BasketModelImpl) then) =
      __$$BasketModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int items_count,
      BasketMerchantModel merchant,
      List<BasketItemModel> items});

  @override
  $BasketMerchantModelCopyWith<$Res> get merchant;
}

/// @nodoc
class __$$BasketModelImplCopyWithImpl<$Res>
    extends _$BasketModelCopyWithImpl<$Res, _$BasketModelImpl>
    implements _$$BasketModelImplCopyWith<$Res> {
  __$$BasketModelImplCopyWithImpl(
      _$BasketModelImpl _value, $Res Function(_$BasketModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? items_count = null,
    Object? merchant = null,
    Object? items = null,
  }) {
    return _then(_$BasketModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      items_count: null == items_count
          ? _value.items_count
          : items_count // ignore: cast_nullable_to_non_nullable
              as int,
      merchant: null == merchant
          ? _value.merchant
          : merchant // ignore: cast_nullable_to_non_nullable
              as BasketMerchantModel,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<BasketItemModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketModelImpl implements _BasketModel {
  _$BasketModelImpl(
      {required this.id,
      required this.items_count,
      required this.merchant,
      required final List<BasketItemModel> items})
      : _items = items;

  factory _$BasketModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketModelImplFromJson(json);

  @override
  final int id;
  @override
  final int items_count;
  @override
  final BasketMerchantModel merchant;
  final List<BasketItemModel> _items;
  @override
  List<BasketItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'BasketModel(id: $id, items_count: $items_count, merchant: $merchant, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.items_count, items_count) ||
                other.items_count == items_count) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, items_count, merchant,
      const DeepCollectionEquality().hash(_items));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketModelImplCopyWith<_$BasketModelImpl> get copyWith =>
      __$$BasketModelImplCopyWithImpl<_$BasketModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketModelImplToJson(
      this,
    );
  }
}

abstract class _BasketModel implements BasketModel {
  factory _BasketModel(
      {required final int id,
      required final int items_count,
      required final BasketMerchantModel merchant,
      required final List<BasketItemModel> items}) = _$BasketModelImpl;

  factory _BasketModel.fromJson(Map<String, dynamic> json) =
      _$BasketModelImpl.fromJson;

  @override
  int get id;
  @override
  int get items_count;
  @override
  BasketMerchantModel get merchant;
  @override
  List<BasketItemModel> get items;
  @override
  @JsonKey(ignore: true)
  _$$BasketModelImplCopyWith<_$BasketModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
