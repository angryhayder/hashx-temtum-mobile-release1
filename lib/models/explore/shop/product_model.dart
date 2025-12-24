class ProductModel {
  final int id;
  final int? merchantId;
  final String name;
  final String? category;
  final String description;
  final String imageUrl;
  final List<String> images;
  final List<String> sizes;
  final double pricing;
  final bool? is_favorite;
  final double? rating;
  final bool? has_discount;
  final String? discount_type;
  final double? discount_amount;

  ProductModel({
    required this.id,
    required this.merchantId,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.images,
    required this.sizes,
    required this.pricing,
    required this.description,
    required this.is_favorite,
    required this.rating,
    required this.has_discount,
    required this.discount_type,
    required this.discount_amount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      description: json['description'] ?? '',
      id: json['id'],
      merchantId: json['merchant_id'] ?? -1,
      name: json['name'],
      category: json['category'] ?? "",
      imageUrl: json['images'][0],
      images: List<String>.from(json['images'] ?? []),
      sizes: List<String>.from(json['sizes'] ?? []),
      pricing: (json['pricing'] as num).toDouble(),
      is_favorite: json['is_favorite'] ?? false,
      rating: double.parse((json['rating'] ?? 0.0).toString()),
      has_discount: json['has_discount'] ?? false,
      discount_type: json['discount_type'],
      discount_amount: double.parse(
        (json['discount_amount'] ?? 0.0).toString(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'merchant_id': merchantId,
      'name': name,
      'category': category,
      'imageUrl': imageUrl,
      'images': images,
      'sizes': sizes,
      'pricing': pricing,
      'description': description,
      'is_favorite': is_favorite,
      'rating': rating,
      'has_discount': has_discount,
      'discount_type': discount_type,
      'discount_amount': discount_amount,
    };
  }

  ProductModel copyWith({
    int? id,
    int? merchantId,
    String? name,
    String? category,
    String? description,
    String? imageUrl,
    List<String>? images,
    List<String>? sizes,
    double? pricing,
    bool? is_favorite,
    double? rating,
    bool? has_discount,
    String? discount_type,
    double? discount_amount,
  }) {
    return ProductModel(
      id: id ?? this.id,
      merchantId: merchantId ?? this.merchantId,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? List<String>.from(this.images),
      sizes: sizes ?? List<String>.from(this.sizes),
      pricing: pricing ?? this.pricing,
      is_favorite: is_favorite ?? this.is_favorite,
      rating: rating ?? this.rating,
      has_discount: has_discount ?? this.has_discount,
      discount_type: discount_type ?? this.discount_type,
      discount_amount: discount_amount ?? this.discount_amount,
    );
  }
}
