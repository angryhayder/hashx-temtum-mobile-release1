class HomeScreenConfig {
  static const List<String> tabs = [
    'All',
    'Restaurants',
    'Shops',
    'Hotels',
    'Safari & Guides',
    'Travels & Transportation',
  ];

  static const List<String> restaurantFilters = [
    'Vegan',
    'Kosher',
    'Halal',
    'Vegetarian',
    'Siso',
    'Volatille',
    'Protein',
    'Meat',
  ];

  static const List<String> productFilters = [
    'Accessories',
    'Beauty',
    'Food',
    'Electronics',
    'Clothing',
    'Local Product',
  ];

  // Animation Constants
  static const Duration basketShakeAnimationDuration = Duration(
    milliseconds: 600,
  );
  static const Duration vibrationDuration = Duration(milliseconds: 100);

  // UI Constants
  static const double cartIconSize = 20.0;
  static const double storeCardHeight = 200.0;
  static const double storeItemCardHeight = 220.0;
  static const double basketShakeMaxWidth = 0.6; // 60% of screen width
  static const double basketShakeButtonHeight = 32.0;

  // Layout Constants
  static const double horizontalPadding = 20.0;
  static const double verticalSpacing = 20.0;
  static const double smallSpacing = 10.0;
  static const double headerIconSize = 40.0;

  // Text Constants
  static const String comingSoonText = "Coming Soon";
  static const String noItemsText = "No models available yet !";
  static const String openBasketsText = "Open Baskets";
}
