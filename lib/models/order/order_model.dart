class OrderModel {
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<OrderItem> items;

  OrderModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.items,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      items: List<OrderItem>.from(
        json['items'].map((x) => OrderItem.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'items': items.map((x) => x.toJson()).toList(),
  };
}

class OrderItem {
  final int id;
  final Product product;
  final int quantity;
  final String size;

  OrderItem({
    required this.id,
    required this.product,
    required this.quantity,
    required this.size,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      product: Product.fromJson(json['product']),
      quantity: json['quantity'],
      size: json['size'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'product': product.toJson(),
    'quantity': quantity,
    'size': size,
  };
}

class Product {
  final int id;
  final String name;
  final double price;
  final List<String> images;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      images: List<String>.from(json['images']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'images': images,
  };
}
