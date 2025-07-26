class CartModel {
  final int id;
  final String title;
  final String imageUrl;
  final double price;
  int quantity;

  CartModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
    id: json['product_id'],
    title: json['title'],
    imageUrl: json['imageUrl'],
    price: json['price'].toDouble(),
    quantity: json['quantity'],
  );


  Map<String, dynamic> toJson() => {
    'product_id': id,
    'title': title,
    'imageUrl': imageUrl,
    'price': price,
    'quantity': quantity,
  };

}