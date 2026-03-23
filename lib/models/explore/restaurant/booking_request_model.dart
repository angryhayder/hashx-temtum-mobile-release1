import 'package:tourist/models/explore/restaurant/service_model.dart';

class BookingRequest {
  final String from;
  final String to;
  final List<ServiceItem> services;
  final List<dynamic> bundles;

  BookingRequest({
    required this.from,
    required this.to,
    required this.services,
    required this.bundles,
  });

  Map<String, dynamic> toJson() {
    return {
      'from': from,
      'to': to,
      'services': services.map((e) => e.toJson()).toList(),
      'bundles': bundles,
    };
  }
}

class ServiceItem {
  final int id;
  final ServiceData data;
  final int count;

  ServiceItem({
    required this.id,
    required this.data,
    required this.count,
  });

  Map<String, dynamic> toJson() {
    return {
      'item': id,
      'models': data.toJson(),
      'count': count,
    };
  }
}

class ServiceData {
  final List<Addon> addOns;
  final List<Addon> beveragePairings;

  ServiceData({
    required this.addOns,
    required this.beveragePairings,
  });
  Map<String, dynamic> toJson() {
    return {
      'add_ons': addOns.map((e) => e.name).toList(),
      'beverage_pairings': beveragePairings.map((e) => e.name).toList(),
    };
  }
}