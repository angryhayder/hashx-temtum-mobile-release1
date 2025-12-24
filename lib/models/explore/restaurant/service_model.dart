class ServiceModel {
  final int id;
  final int merchantId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String category;
  final String productCode;
  final String name;
  final String shortDescription;
  final String fullDescription;
  final String status;
  final String imageUrl;
  final String altText;
  final List<String> gallery;
  final List<String> ingredientList;
  final List<String> dietaryTags;
  final String sideOrigin;
  final String servingSize;
  final String garnish;
  final double pricing;
  final List<PriceVariant> priceVariants;
  final List<HappyHourOffer> happyHourOffers;
  final String prepTime;
  final List<String> inventoryLink;
  final String menuSection;
  final String priorityRank;
  final List<LanguageVersion> languageVersion;
  final List<Addon> suggestedAddons;
  final List<Addon> beveragePairings;
  final String allergyDisclaimer;
  final String specialOrderRules;
  final String cancellationWindow;

  ServiceModel({
    required this.id,
    required this.merchantId,
    required this.createdAt,
    required this.updatedAt,
    required this.category,
    required this.productCode,
    required this.name,
    required this.shortDescription,
    required this.fullDescription,
    required this.status,
    required this.imageUrl,
    required this.altText,
    required this.gallery,
    required this.ingredientList,
    required this.dietaryTags,
    required this.sideOrigin,
    required this.servingSize,
    required this.garnish,
    required this.pricing,
    required this.priceVariants,
    required this.happyHourOffers,
    required this.prepTime,
    required this.inventoryLink,
    required this.menuSection,
    required this.priorityRank,
    required this.languageVersion,
    required this.suggestedAddons,
    required this.beveragePairings,
    required this.allergyDisclaimer,
    required this.specialOrderRules,
    required this.cancellationWindow,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'],
      merchantId: json['merchant_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      category: json['product_type'],
      productCode: json['product_code'],
      name: json['public_name'],
      shortDescription: json['short_description'],
      fullDescription: json['full_description'],
      status: json['status'],
      imageUrl: json['hero_image'],
      altText: json['alt_text'],
      gallery: List<String>.from(json['gallery'] ?? []),
      ingredientList: List<String>.from(json['ingredient_list'] ?? []),
      dietaryTags: List<String>.from(json['dietary_tags'] ?? []),
      sideOrigin: json['side_origin'],
      servingSize: json['serving_size'],
      garnish: json['garnish'],
      pricing: (json['base_price'] as num).toDouble(),
      priceVariants: (json['price_variants'] as List? ?? [])
          .map((e) => PriceVariant.fromJson(e))
          .toList(),
      happyHourOffers: (json['happy_hour_offers'] as List? ?? [])
          .map((e) => HappyHourOffer.fromJson(e))
          .toList(),
      prepTime: json['prep_time'],
      inventoryLink: List<String>.from(json['inventory_link'] ?? []),
      menuSection: json['menu_section'],
      priorityRank: json['priority_rank'],
      languageVersion: (json['language_version'] as List? ?? [])
          .map((e) => LanguageVersion.fromJson(e))
          .toList(),
      suggestedAddons: (json['suggested_addons'] as List? ?? [])
          .map((e) => Addon.fromJson(e))
          .toList(),
      beveragePairings: (json['beverage_pairings'] as List? ?? [])
          .map((e) => Addon.fromJson(e))
          .toList(),
      allergyDisclaimer: json['allergy_disclaimer'],
      specialOrderRules: json['special_order_rules'],
      cancellationWindow: json['cancellation_window'],
    );
  }
}

class PriceVariant {
  final String name;
  final double price;
  bool isSelected;

  PriceVariant({
    required this.name,
    required this.price,
    this.isSelected = false,
  });

  factory PriceVariant.fromJson(Map<String, dynamic> json) {
    return PriceVariant(
      name: json['name'],
      price: (json['price'] as num).toDouble(),
    );
  }
}

class HappyHourOffer {
  final String from;
  final String to;
  final double price;

  HappyHourOffer({required this.from, required this.to, required this.price});

  factory HappyHourOffer.fromJson(Map<String, dynamic> json) {
    return HappyHourOffer(
      from: json['from'],
      to: json['to'],
      price: (json['price'] as num).toDouble(),
    );
  }
}

class LanguageVersion {
  final String language;
  final String translatedName;

  LanguageVersion({required this.language, required this.translatedName});

  factory LanguageVersion.fromJson(Map<String, dynamic> json) {
    return LanguageVersion(
      language: json['language'],
      translatedName: json['translated_name'],
    );
  }
}

class Addon {
  final String name;
  final double price;
  bool isAddOn;

  Addon({required this.name, required this.price, this.isAddOn = false});

  factory Addon.fromJson(Map<String, dynamic> json) {
    return Addon(name: json['name'], price: (json['price'] as num).toDouble());
  }
}