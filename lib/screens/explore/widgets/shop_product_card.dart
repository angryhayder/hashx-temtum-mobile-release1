import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/explore/providers/explore_provider.dart';
import 'package:tourist/screens/shop/views/product_details_screen.dart';
import 'package:tourist/utils/time_extensions.dart';
import 'package:tourist/widgets/bounce.dart';

class ServiceItemCard extends StatelessWidget {
  final dynamic item;

  const ServiceItemCard({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final themeModel = context.watch<ThemeModel>();
    final configNotifier = context.read<ConfigNotifier>();
    final isShop = context.read<ExploreProvider>().selectedServiceIndex == 0;
    return Bounce(
      onPressed: () {
        Navigator.of(context, rootNavigator: true).pushNamed(
          ProductDetailsScreen.routeName,
          arguments: {'product': item},
        );
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: themeModel.backgroundColor.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Hero(
                    tag: isShop
                        ? 'product-image-${item.id}'
                        : 'service-image-${item.id}',
                    child: CachedNetworkImage(
                      imageUrl: item.imageUrl,
                      height: size.height / 5.2,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: Bounce(
                    onPressed: () {},
                    child: CircleAvatar(
                      radius: 17,
                      backgroundColor: themeModel.secondBackgroundColor
                          .withOpacity(.4),
                      child: const Icon(
                        false ? Icons.favorite : Icons.favorite_border,
                        color: false ? Colors.red : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: themeModel.theme.textTheme.displaySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Text(
                          item.category,
                          style: themeModel.theme.textTheme.bodySmall!.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        if (!isShop) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              '|',
                              style: themeModel.theme.textTheme.bodySmall!
                                  .copyWith(fontSize: 12),
                            ),
                          ),
                          const Icon(
                            Icons.watch_later_outlined,
                            size: 16,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            (item.prepTime as String).toTotalMinutes(),
                            style: themeModel.theme.textTheme.bodySmall!
                                .copyWith(fontSize: 14),
                          ),
                        ],
                      ],
                    ),
                    const Spacer(flex: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _buildRowChildren(
                        isShop,
                        themeModel,
                        configNotifier,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildRowChildren(
    bool isShop,
    ThemeModel themeModel,
    ConfigNotifier configNotifier,
  ) {
    final price = Expanded(
      child: Text.rich(
        TextSpan(
          children: [
            if (!isShop)
              TextSpan(
                text: 'From ',
                style: themeModel.theme.textTheme.displaySmall!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w400, // for example
                  color: Colors.black, // or any different color
                ),
              ),
            TextSpan(
              text:
                  '${formatter.format(item.pricing - calculateDiscount(item.has_discount, item.discount_type, item.pricing, item.discount_amount))} ${configNotifier.config!.symbol}',
              style: themeModel.theme.textTheme.displaySmall!.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700, // bolder for price
                color: Colors.black, // main text color
              ),
            ),
          ],
        ),
      ),
    );
    final row = Row(
      children: [
        const Icon(Icons.star_border_rounded, size: 20, color: Colors.black87),
        Text(
          '3.1',
          style: themeModel.theme.textTheme.displaySmall!.copyWith(
            fontSize: 14,
          ),
        ),
      ],
    );

    return isShop ? [price, row] : [row, price];
  }
}
