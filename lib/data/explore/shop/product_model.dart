class ProductModel {
  final int id;
  final int merchantId;
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final double pricing;

  ProductModel({
    required this.id,
    required this.merchantId,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.pricing,
    required this.description
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      description:  json['description']??'',
      id: json['id'],
      merchantId: json['merchant_id'],
      name: json['name'],
      category: json['category'],
      imageUrl: json['images'][0],
      pricing: (json['pricing'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'merchant_id': merchantId,
      'name': name,
      'category': category,
      'imageUrl': imageUrl,
      'pricing': pricing,
      'description': description
    };
  }
}
