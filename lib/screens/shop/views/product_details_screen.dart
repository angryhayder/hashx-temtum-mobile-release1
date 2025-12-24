import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/common/home_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/models/favourite_model/favourite_item_model.dart';
import 'package:tourist/models/favourite_model/favourite_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/widgets/bounce.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/buttons/default_outlined_button.dart';

import '../../../models/basket/basket_model.dart';
import '../../../utils/constants.dart';
import '../../basket/views/basket_detail_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  static const routeName = "/product-details";
  final bool fromScan;
  final ProductModel product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
    this.fromScan = false,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _adding = false;
  bool _buying = false;
  late ProductModel product;

  @override
  void initState() {
    super.initState();
    product = widget.product;
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final size = MediaQuery.of(context).size;
    final configNotifier = context.read<ConfigNotifier>();

    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: 'product-image-${product.id}',
                  child: CachedNetworkImage(
                    height: size.height / 2,
                    imageUrl: product.imageUrl,
                    fit: BoxFit.cover,
                    width: double.maxFinite,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error, color: Colors.red),
                  ),
                ),
                Positioned(
                  right: 15,
                  top: 15,
                  child: Bounce(
                    onPressed: () {
                      if (product.is_favorite!) {
                        setState(() {
                          product = product.copyWith(is_favorite: false);
                        });
                        context.read<HomeNotifier>().removeFavourite(
                          product.id,
                          "product",
                        );
                      } else {
                        setState(() {
                          product = product.copyWith(is_favorite: true);
                        });
                        FavouriteModel favourite = FavouriteModel(
                          items: [
                            FavouriteItemModel(
                              quantity: 1,
                              product_id: widget.product.id,
                            ),
                          ],
                        );
                        context.read<HomeNotifier>().addToFavourite(favourite);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white, // white circular background
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        product.is_favorite!
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: product.is_favorite! ? Colors.red : Colors.black,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 15,
                  top: 15,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white, // white background
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.black, // icon color
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.category ?? "",
                      style: themeModel.theme.textTheme.bodySmall!.copyWith(
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            product.name,
                            style: themeModel.theme.textTheme.displayMedium,
                            maxLines: 2,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '${formatter.format(product.pricing - calculateDiscount(product.has_discount!, product.discount_type!, product.pricing, product.discount_amount!))} ${configNotifier.config!.symbol}',
                            style: themeModel.theme.textTheme.displayMedium,
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Text(
                        product.description,
                        style: themeModel.theme.textTheme.bodySmall!.copyWith(
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        if (!widget.fromScan) ...[
                          Expanded(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: DefaultOutlinedButton(
                                    onPressed: _adding
                                        ? null
                                        : () async {
                                            if (_adding) return;
                                            if (_buying) return;
                                            setState(() => _adding = true);
                                            try {
                                              if (context
                                                      .read<BasketNotifier>()
                                                      .getProductBasketCount(
                                                        product.id,
                                                      ) >
                                                  0) {
                                                await context
                                                    .read<BasketNotifier>()
                                                    .updateBasketItem(
                                                      context
                                                          .read<
                                                            BasketNotifier
                                                          >()
                                                          .getItemIdByProduct(
                                                            product.id,
                                                          ),
                                                      context
                                                              .read<
                                                                BasketNotifier
                                                              >()
                                                              .getProductBasketCount(
                                                                product.id,
                                                              ) +
                                                          1,
                                                    );
                                              } else {
                                                await context
                                                    .read<BasketNotifier>()
                                                    .addToBasket(product.id, 1);
                                              }
                                              if (mounted) {
                                                Navigator.pop(context);
                                              }
                                            } finally {
                                              if (mounted) {
                                                setState(() => _adding = false);
                                              }
                                            }
                                          },
                                    borderRadius: 24,
                                    withUnderline: false,
                                    color: Constants.colorPrimaryDark,
                                    child: Text(
                                      'Add To Cart',
                                      style: themeModel
                                          .theme
                                          .textTheme
                                          .displaySmall!
                                          .copyWith(
                                            color: Constants.colorPrimaryDark,
                                          ),
                                    ),
                                  ),
                                ),
                                if (_adding)
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: Center(
                                        child: Lottie.asset(
                                          "assets/images/progress.json",
                                          height: 36,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: DefaultButton(
                                  onPressed: _buying
                                      ? null
                                      : () async {
                                          if (_adding) return;
                                          if (_buying) return;
                                          setState(() => _buying = true);
                                          try {
                                            if (context
                                                    .read<BasketNotifier>()
                                                    .getProductBasketCount(
                                                      product.id,
                                                    ) >
                                                0) {
                                              await context
                                                  .read<BasketNotifier>()
                                                  .updateBasketItem(
                                                    context
                                                        .read<BasketNotifier>()
                                                        .getItemIdByProduct(
                                                          product.id,
                                                        ),
                                                    context
                                                            .read<
                                                              BasketNotifier
                                                            >()
                                                            .getProductBasketCount(
                                                              product.id,
                                                            ) +
                                                        1,
                                                  );
                                            } else {
                                              await context
                                                  .read<BasketNotifier>()
                                                  .addToBasket(product.id, 1);
                                            }
                                            BasketModel? basket = await context
                                                .read<BasketNotifier>()
                                                .getBasketByProductId(
                                                  product.id,
                                                );
                                            if (basket != null) {
                                              context
                                                      .read<BasketNotifier>()
                                                      .basketModel =
                                                  basket;
                                              if (mounted) {
                                                Navigator.of(
                                                  context,
                                                  rootNavigator: true,
                                                ).pushNamed(
                                                  BasketDetailScreen.routeName,
                                                );
                                              }
                                            }
                                          } finally {
                                            if (mounted)
                                              setState(() => _buying = false);
                                          }
                                        },
                                  color: Constants.colorPrimaryDark,
                                  child: Text(
                                    'Buy Now',
                                    style: themeModel
                                        .theme
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(color: Colors.white),
                                  ),
                                ),
                              ),
                              if (_buying)
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Center(
                                      child: Lottie.asset(
                                        "assets/images/progress.json",
                                        height: 36,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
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
}
