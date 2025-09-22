class ReservationModel {
  final int id;
  final String status;
  final DateTime from;
  final DateTime to;
  final double price;
  final DateTime createdAt;
  final List<ServiceItem> serviceItems;

  ReservationModel({
    required this.id,
    required this.status,
    required this.from,
    required this.to,
    required this.price,
    required this.createdAt,
    required this.serviceItems,
  });

  factory ReservationModel.fromJson(Map<String, dynamic> json) {
    return ReservationModel(
      id: json['id'],
      status: json['status'],
      from: DateTime.parse(json['from']),
      to: DateTime.parse(json['to']),
      price: (json['price'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at']),
      serviceItems: List<ServiceItem>.from(
        json['service_items'].map((e) => ServiceItem.fromJson(e)),
      ),
    );
  }
}

class ServiceItem {
  final Product item;
  final int count;

  ServiceItem({
    required this.item,
    required this.count,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) {
    return ServiceItem(
      item: Product.fromJson(json['item']),
      count: json['count'],
    );
  }
}

class Product {
  final int id;
  final String publicName;
  final String heroImage;
  final double basePrice;

  Product({
    required this.id,
    required this.publicName,
    required this.heroImage,
    required this.basePrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      publicName: json['public_name'],
      heroImage: json['hero_image'],
      basePrice: (json['base_price'] as num).toDouble(),
    );
  }
}
