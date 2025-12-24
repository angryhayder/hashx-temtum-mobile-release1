import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required int id,
    int? merchant_id,
    @Default("") String name,
    @Default("") String description,
    @Default("") String category,
    @Default(0.0) double pricing,
    @Default([]) List<String> images,
    @Default(false) bool is_favorite,
    @Default(0.0) double rating,
    @Default(false) bool has_discount,
    @Default("") String discount_type,
    @Default(0.0) double discount_amount,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, Object?> json) =>
      _$ProductModelFromJson(json);
}
