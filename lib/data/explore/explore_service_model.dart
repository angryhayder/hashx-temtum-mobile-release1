class ExploreServiceModel {
  final int id;
  final String businessNature;
  final String shopImage;
  final String shopName;
  final double latitude;
  final double longitude;
  final String address1;
  final String mapLink;

  ExploreServiceModel({
    required this.id,
    required this.businessNature,
    required this.shopImage,
    required this.shopName,
    required this.latitude,
    required this.longitude,
    required this.address1,
    required this.mapLink,
  });

  factory ExploreServiceModel.fromJson(Map<String, dynamic> json) {
    return ExploreServiceModel(
      id: json['id'],
      businessNature: json['business_nature'],
      shopImage: json['shop_front_image'] ?? '',
      shopName: json['shop_name']?? 'Test Name',
      latitude: (json['lat'] as num).toDouble(),
      longitude: (json['lng'] as num).toDouble(),
      address1: json['address1'],
      mapLink: json['map_link'] ?? '',
    );
  }
}
