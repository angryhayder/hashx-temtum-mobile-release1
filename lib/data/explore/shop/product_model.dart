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
    required this.rating
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      description:  json['description']??'',
      id: json['id'],
      merchantId: json['merchant_id']??-1,
      name: json['name'],
      category: json['category']??"",
      imageUrl: json['images'][0],
      images: List<String>.from(json['images'] ?? []),
      sizes: List<String>.from(json['sizes'] ?? []),
      pricing: (json['pricing'] as num).toDouble(),
      is_favorite: json['is_favorite']??false,
      rating: double.parse((json['rating']??0.0).toString())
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
      'is_favorite':is_favorite,
      'rating':rating
    };
  }
}
