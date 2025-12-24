import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/models/explore/category_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/explore/providers/explore_provider.dart';
import 'package:tourist/screens/shop/providers/products_provider.dart';
import 'package:tourist/screens/explore/widgets/shop_product_card.dart';
import 'package:tourist/utils/assets.dart';

import '../../basket/views/basket_detail_screen.dart';
import '../../basket/views/basket_screen.dart';

class ProductsScreen extends StatefulWidget {
  static const routeName = "/service-items";
  final String serviceName;
  final int serviceId;

  const ProductsScreen({
    required this.serviceName,
    required this.serviceId,
    super.key,
  });

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (context.read<ExploreProvider>().selectedServiceIndex == 0) {
        context.read<ProductsProvider>().getProducts(widget.serviceId);
      } else {
        context.read<ProductsProvider>().getRestaurantServices(
          widget.serviceId,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final serviceProvider = context.watch<ProductsProvider>();
    final exploreProvider = context.watch<ExploreProvider>();
    final bool isShop = exploreProvider.selectedServiceIndex == 0;
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Constants.colorWhite,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          isShop ? "${widget.serviceName}'s Shop" : widget.serviceName,
          style: themeModel.theme.appBarTheme.titleTextStyle!.copyWith(
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        actions: [
          if (isShop)
            Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: () {
                    BasketModel? basket = context
                        .read<BasketNotifier>()
                        .getBasketById(widget.serviceId);
                    if (basket != null) {
                      context.read<BasketNotifier>().basketModel = basket;
                      Navigator.of(
                        context,
                        rootNavigator: true,
                      ).pushNamed(BasketDetailScreen.routeName);
                    } else {
                      Navigator.of(
                        context,
                        rootNavigator: true,
                      ).pushNamed(BasketScreen.routeName);
                    }
                  },
                ),
                if (context.read<BasketNotifier>().basketsResult.isNotEmpty)
                  Positioned(
                    right: 5,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: themeModel.secondaryColor.withOpacity(
                        .8,
                      ),
                      child: Transform.translate(
                        offset: const Offset(0, -1.5),
                        child: Text(
                          context
                              .read<BasketNotifier>()
                              .basketsResult
                              .length
                              .toString(),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
      body: serviceProvider.isLoading
          ? Expanded(
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Horizontal category tabs placeholder
                        SizedBox(
                          height: 40,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Container(
                                  width: 80,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Main content grid view placeholder
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 6, // Number of items in the grid
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16.0,
                                mainAxisSpacing: 16.0,
                                childAspectRatio: 0.6,
                              ),
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Image placeholder
                                Stack(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      height: 150,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    // Heart icon placeholder
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Title placeholder
                                Container(
                                  width: 120,
                                  height: 16,
                                  color: Colors.white,
                                ),
                                const SizedBox(height: 4),

                                // Subtitle placeholder
                                Container(
                                  width: 80,
                                  height: 12,
                                  color: Colors.white,
                                ),
                                const SizedBox(height: 8),

                                // Price and rating placeholder
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Price placeholder
                                    Container(
                                      width: 60,
                                      height: 16,
                                      color: Colors.white,
                                    ),
                                    // Rating placeholder
                                    Container(
                                      width: 40,
                                      height: 12,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : (serviceProvider.items.isNotEmpty && isShop) ||
                serviceProvider.services.isNotEmpty
          ? Column(
              children: [
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: serviceProvider.categories.map((category) {
                      return _buildFilterChip(category, context);
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: GridView.builder(
                      itemCount: isShop
                          ? serviceProvider.filteredItems.length
                          : serviceProvider.filteredServices.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: !isShop ? 1 : 2,
                        crossAxisSpacing: 12,
                        childAspectRatio: !isShop ? 1.26 : 0.56,
                      ),
                      itemBuilder: (context, index) {
                        return ServiceItemCard(
                          item: isShop
                              ? serviceProvider.filteredItems[index]
                              : serviceProvider.filteredServices[index],
                        );
                      },
                    ),
                  ),
                ),
              ],
            )
          : Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(width: double.maxFinite),
                      SvgPicture.asset(
                        Assets.kNoItemImage,
                        height: MediaQuery.of(context).size.height / 3,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        !isShop
                            ? 'No services available yet !'
                            : 'No products available yet !',
                        style: themeModel.theme.appBarTheme.titleTextStyle!
                            .copyWith(color: Colors.black87),
                      ),
                      // SizedBox(height: MediaQuery.of(context).size.height/5,),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildFilterChip(CategoryModel categoryModel, BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final selected = provider.isSelected(categoryModel.id);
    final themeModel = context.watch<ThemeModel>();
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: selected
                ? Constants.colorPrimaryDark
                : const Color(0xFFE6E6E6),
          ),
        ),
        selected: selected,
        onSelected: (_) => provider.selectCategory(categoryModel.id),
        label: Text(categoryModel.label),
        labelStyle: themeModel.theme.textTheme.bodySmall!.copyWith(
          color: selected ? Colors.white : const Color(0xFF7E7B89),
        ),
        backgroundColor: Colors.white,
        selectedColor: Constants.colorPrimaryDark,
      ),
    );
  }
}
