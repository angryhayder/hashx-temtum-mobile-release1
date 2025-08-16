import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/new_layout/providers/basket_provider.dart';
import 'package:tourist/screens/explore/models/cart_provider.dart';
import 'package:tourist/screens/explore/views/cart_screen.dart';
import 'package:tourist/widgets/bounce.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/buttons/default_outlined_button.dart';

import '../../../../data/basket/basket_model.dart';
import '../../../../new_layout/screens/basket_detail_page.dart';
import '../../../../new_layout/utils/constants.dart';

class ProductDetailsScreen extends StatelessWidget {
  static const routeName = "/product-details";
  final bool fromScan;
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product,this.fromScan=false});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final size = MediaQuery.of(context).size;
    final cartProvider = context.read<CartProvider>();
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
                        child: CircularProgressIndicator(strokeWidth: 2)),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.error,
                      color: Colors.red,
                    ),
                  ),
                ),
                Positioned(
                  right: 15,
                  top: 15,
                  child: Bounce(
                    onPressed: () {},
                    child: const Icon(
                      Icons.favorite_border,
                      color: Colors.black,
                    ),
                  ),
                ),
                Positioned(
                  left: 15,
                  top: 15,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                    ),
                  ),
                )
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.category!,
                      style: themeModel.theme.textTheme.bodySmall!
                          .copyWith(fontSize: 14),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            flex: 2,
                            child: Text(
                              product.name,
                              style: themeModel.theme.textTheme.displayMedium,
                              maxLines: 2,
                            )),
                        Expanded(
                          child: Text(
                            '${product.pricing} ${configNotifier.config!.symbol}',
                            style: themeModel.theme.textTheme.displayMedium,
                            textAlign: TextAlign.right,
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Text(
                        product.description,
                        style: themeModel.theme.textTheme.bodySmall!
                            .copyWith(fontSize: 14),
                      ),
                    ),
                    // Container(
                    //   padding: const EdgeInsets.all(12),
                    //   height: 48,
                    //   decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(12),
                    //       color: themeModel.backgroundColor),
                    //   child: Row(
                    //     children: [
                    //       const Icon(
                    //         Icons.star_border_rounded,
                    //         color: Colors.black87,
                    //       ),
                    //       const SizedBox(
                    //         width: 4,
                    //       ),
                    //       Text(
                    //         '3.1',
                    //         style: themeModel.theme.textTheme.displayMedium!
                    //             .copyWith(
                    //                 fontSize: 16, fontWeight: FontWeight.bold),
                    //       ),
                    //       const Spacer(),
                    //       Text(
                    //         "21 Reviews",
                    //         style: themeModel.theme.textTheme.bodySmall!
                    //             .copyWith(fontSize: 14),
                    //       ),
                    //       const SizedBox(
                    //         width: 4,
                    //       ),
                    //       const Icon(
                    //         Icons.keyboard_arrow_down,
                    //         color: Colors.black,
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    const Spacer(),
                    Row(
                      children: [
                        if(!fromScan)...[Expanded(
                            child: DefaultOutlinedButton(
                          onPressed: ()async{
                            if(context.read<BasketProvider>().getProductBasketCount(product.id)>0){
                              await context.read<BasketProvider>().updateBasketItem(context.read<BasketProvider>().getItemIdByProduct(product.id), context.read<BasketProvider>().getProductBasketCount(product.id)+1);
                            }else{
                              await context.read<BasketProvider>().addToBasket(product.id, 1);
                            }
                            Navigator.pop(context);
                          },
                          borderRadius: 24,
                          withUnderline: false,
                          color: Constants.colorPrimaryDark,
                              child: Text('Add To Cart',
                              style: themeModel.theme.textTheme.displaySmall!
                                  .copyWith(color: Constants.colorPrimaryDark)),
                        )),
                        const SizedBox(
                          width: 12,
                        ),],
                        Expanded(
                            child: DefaultButton(
                          onPressed: () async{
                            if(context.read<BasketProvider>().getProductBasketCount(product.id)>0){
                              await context.read<BasketProvider>().updateBasketItem(context.read<BasketProvider>().getItemIdByProduct(product.id), context.read<BasketProvider>().getProductBasketCount(product.id)+1);
                            }else{
                              await context.read<BasketProvider>().addToBasket(product.id, 1);
                            }
                            BasketModel? basket=await context.read<BasketProvider>().getBasketByProductId(product.id);
                            if(basket!=null){
                              context.read<BasketProvider>().basketModel=basket;
                              Navigator.of(context,rootNavigator: true).pushNamed(BasketDetailPage.routeName);
                            }
                          },
                              color: Constants.colorPrimaryDark,
                          child: Text(
                            'Buy Now',
                            style: themeModel.theme.textTheme.displaySmall!
                                .copyWith(color: Colors.white),
                          ),
                        ))
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
