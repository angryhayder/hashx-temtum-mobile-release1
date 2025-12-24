import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/explore/explore_service_model.dart';
import 'package:tourist/screens/explore/providers/explore_provider.dart';
import 'package:tourist/screens/shop/views/products_screen.dart';
import 'package:tourist/widgets/bounce.dart';

import '../../../utils/constants.dart';
import '../../restaurant/views/restaurant_service_screen.dart';

class ServiceCard extends StatelessWidget {
  final ExploreServiceModel exploreServiceModel;
  const ServiceCard({super.key, required this.exploreServiceModel});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final exploreProvider = context.watch<ExploreProvider>();
    return Bounce(
      onPressed: () {
        if (exploreServiceModel.businessNature == "shop") {
          Navigator.of(context, rootNavigator: true).pushNamed(
            ProductsScreen.routeName,
            arguments: {
              'serviceId': exploreServiceModel.id,
              'shopName': exploreProvider.selectedServiceIndex == 0
                  ? exploreServiceModel.shopName
                  : exploreServiceModel.shopName,
            },
          );
        } else {
          Navigator.of(context, rootNavigator: true).pushNamed(
            RestaurantServiceScreen.routeName,
            arguments: {
              'merchantId': exploreServiceModel.id,
              'merchantName': exploreServiceModel.shopName,
            },
          );
        }
      },
      child: Container(
        height: MediaQuery.of(context).size.height / 3,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0XFFFAFAF9),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: exploreServiceModel.shopImage,
                  fit: BoxFit.cover,
                  width: double.maxFinite,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exploreServiceModel.shopName,
                        style: themeModel.theme.textTheme.displaySmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        exploreServiceModel.businessNature,
                        style: themeModel.theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("2Km", style: themeModel.theme.textTheme.bodyMedium),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.directions,
                        color: Constants.colorPrimaryDark,
                        size: 32,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
