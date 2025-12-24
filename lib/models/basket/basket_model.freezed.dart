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
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BasketModel _$BasketModelFromJson(Map<String, dynamic> json) {
  return _BasketModel.fromJson(json);
}

/// @nodoc
mixin _$BasketModel {
  int get id => throw _privateConstructorUsedError;
  int get items_count => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;
  double get service_fees => throw _privateConstructorUsedError;
  BasketMerchantModel get merchant => throw _privateConstructorUsedError;
  RestaurantServiceData? get data => throw _privateConstructorUsedError;
  List<BasketItemModel> get items => throw _privateConstructorUsedError;
  String get tx_hash => throw _privateConstructorUsedError;
  double get previous_balance => throw _privateConstructorUsedError;
  double get new_balance => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BasketModelCopyWith<BasketModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketModelCopyWith<$Res> {
  factory $BasketModelCopyWith(
    BasketModel value,
    $Res Function(BasketModel) then,
  ) = _$BasketModelCopyWithImpl<$Res, BasketModel>;
  @useResult
  $Res call({
    int id,
    int items_count,
    double total,
    double service_fees,
    BasketMerchantModel merchant,
    RestaurantServiceData? data,
    List<BasketItemModel> items,
    String tx_hash,
    double previous_balance,
    double new_balance,
  });

  $BasketMerchantModelCopyWith<$Res> get merchant;
  $RestaurantServiceDataCopyWith<$Res>? get data;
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
    Object? total = null,
    Object? service_fees = null,
    Object? merchant = null,
    Object? data = freezed,
    Object? items = null,
    Object? tx_hash = null,
    Object? previous_balance = null,
    Object? new_balance = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            items_count: null == items_count
                ? _value.items_count
                : items_count // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
            service_fees: null == service_fees
                ? _value.service_fees
                : service_fees // ignore: cast_nullable_to_non_nullable
                      as double,
            merchant: null == merchant
                ? _value.merchant
                : merchant // ignore: cast_nullable_to_non_nullable
                      as BasketMerchantModel,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as RestaurantServiceData?,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<BasketItemModel>,
            tx_hash: null == tx_hash
                ? _value.tx_hash
                : tx_hash // ignore: cast_nullable_to_non_nullable
                      as String,
            previous_balance: null == previous_balance
                ? _value.previous_balance
                : previous_balance // ignore: cast_nullable_to_non_nullable
                      as double,
            new_balance: null == new_balance
                ? _value.new_balance
                : new_balance // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }

  @override
  @pragma('vm:prefer-inline')
  $BasketMerchantModelCopyWith<$Res> get merchant {
    return $BasketMerchantModelCopyWith<$Res>(_value.merchant, (value) {
      return _then(_value.copyWith(merchant: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $RestaurantServiceDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $RestaurantServiceDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BasketModelImplCopyWith<$Res>
    implements $BasketModelCopyWith<$Res> {
  factory _$$BasketModelImplCopyWith(
    _$BasketModelImpl value,
    $Res Function(_$BasketModelImpl) then,
  ) = __$$BasketModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int items_count,
    double total,
    double service_fees,
    BasketMerchantModel merchant,
    RestaurantServiceData? data,
    List<BasketItemModel> items,
    String tx_hash,
    double previous_balance,
    double new_balance,
  });

  @override
  $BasketMerchantModelCopyWith<$Res> get merchant;
  @override
  $RestaurantServiceDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$BasketModelImplCopyWithImpl<$Res>
    extends _$BasketModelCopyWithImpl<$Res, _$BasketModelImpl>
    implements _$$BasketModelImplCopyWith<$Res> {
  __$$BasketModelImplCopyWithImpl(
    _$BasketModelImpl _value,
    $Res Function(_$BasketModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? items_count = null,
    Object? total = null,
    Object? service_fees = null,
    Object? merchant = null,
    Object? data = freezed,
    Object? items = null,
    Object? tx_hash = null,
    Object? previous_balance = null,
    Object? new_balance = null,
  }) {
    return _then(
      _$BasketModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        items_count: null == items_count
            ? _value.items_count
            : items_count // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
        service_fees: null == service_fees
            ? _value.service_fees
            : service_fees // ignore: cast_nullable_to_non_nullable
                  as double,
        merchant: null == merchant
            ? _value.merchant
            : merchant // ignore: cast_nullable_to_non_nullable
                  as BasketMerchantModel,
        data: freezed == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as RestaurantServiceData?,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<BasketItemModel>,
        tx_hash: null == tx_hash
            ? _value.tx_hash
            : tx_hash // ignore: cast_nullable_to_non_nullable
                  as String,
        previous_balance: null == previous_balance
            ? _value.previous_balance
            : previous_balance // ignore: cast_nullable_to_non_nullable
                  as double,
        new_balance: null == new_balance
            ? _value.new_balance
            : new_balance // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketModelImpl implements _BasketModel {
  _$BasketModelImpl({
    required this.id,
    this.items_count = 0,
    this.total = 0.0,
    this.service_fees = 0.0,
    required this.merchant,
    this.data,
    required final List<BasketItemModel> items,
    this.tx_hash = "",
    this.previous_balance = 0.0,
    this.new_balance = 0.0,
  }) : _items = items;

  factory _$BasketModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey()
  final int items_count;
  @override
  @JsonKey()
  final double total;
  @override
  @JsonKey()
  final double service_fees;
  @override
  final BasketMerchantModel merchant;
  @override
  final RestaurantServiceData? data;
  final List<BasketItemModel> _items;
  @override
  List<BasketItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final String tx_hash;
  @override
  @JsonKey()
  final double previous_balance;
  @override
  @JsonKey()
  final double new_balance;

  @override
  String toString() {
    return 'BasketModel(id: $id, items_count: $items_count, total: $total, service_fees: $service_fees, merchant: $merchant, data: $data, items: $items, tx_hash: $tx_hash, previous_balance: $previous_balance, new_balance: $new_balance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.items_count, items_count) ||
                other.items_count == items_count) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.service_fees, service_fees) ||
                other.service_fees == service_fees) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.tx_hash, tx_hash) || other.tx_hash == tx_hash) &&
            (identical(other.previous_balance, previous_balance) ||
                other.previous_balance == previous_balance) &&
            (identical(other.new_balance, new_balance) ||
                other.new_balance == new_balance));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    items_count,
    total,
    service_fees,
    merchant,
    data,
    const DeepCollectionEquality().hash(_items),
    tx_hash,
    previous_balance,
    new_balance,
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketModelImplCopyWith<_$BasketModelImpl> get copyWith =>
      __$$BasketModelImplCopyWithImpl<_$BasketModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketModelImplToJson(this);
  }
}

abstract class _BasketModel implements BasketModel {
  factory _BasketModel({
    required final int id,
    final int items_count,
    final double total,
    final double service_fees,
    required final BasketMerchantModel merchant,
    final RestaurantServiceData? data,
    required final List<BasketItemModel> items,
    final String tx_hash,
    final double previous_balance,
    final double new_balance,
  }) = _$BasketModelImpl;

  factory _BasketModel.fromJson(Map<String, dynamic> json) =
      _$BasketModelImpl.fromJson;

  @override
  int get id;
  @override
  int get items_count;
  @override
  double get total;
  @override
  double get service_fees;
  @override
  BasketMerchantModel get merchant;
  @override
  RestaurantServiceData? get data;
  @override
  List<BasketItemModel> get items;
  @override
  String get tx_hash;
  @override
  double get previous_balance;
  @override
  double get new_balance;
  @override
  @JsonKey(ignore: true)
  _$$BasketModelImplCopyWith<_$BasketModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
