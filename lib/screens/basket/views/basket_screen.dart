import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/basket/widgets/basket_item_card.dart';

import '../../../../common/theme_model.dart';
import '../../../../utils/assets.dart';
import 'basket_detail_screen.dart';

class BasketScreen extends StatefulWidget {
  static const routeName = "basket";

  const BasketScreen({super.key});
  @override
  State<StatefulWidget> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<BasketNotifier>().getTouristBasket();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.clear, color: Constants.colorBlack),
                  ),
                ),
                const Center(
                  child: Text(
                    "Baskets",
                    style: TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            context.watch<BasketNotifier>().isLoading
                ? Expanded(
                    child: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: ListView.builder(
                        itemCount: 4, // Number of shimmer items to display
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 12.0,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Placeholder for the logo/image
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Placeholder for the title and subtitle text
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 8),
                                      Container(
                                        width:
                                            180, // Placeholder for the main title
                                        height: 18,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(height: 8),
                                      Container(
                                        width:
                                            100, // Placeholder for the subtitle/item count
                                        height: 14,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Placeholder for the price
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Container(
                                    width: 70,
                                    height: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  )
                : (context.watch<BasketNotifier>().basketsResult.isNotEmpty)
                ? Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      child: context.watch<BasketNotifier>().isLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                color: Constants.colorPrimary,
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: context
                                  .watch<BasketNotifier>()
                                  .basketsResult
                                  .length,
                              itemBuilder: (context, index) {
                                BasketModel basket = context
                                    .watch<BasketNotifier>()
                                    .basketsResult
                                    .elementAt(index);

                                return InkWell(
                                  onTap: () {
                                    context.read<BasketNotifier>().basketModel =
                                        basket;
                                    Navigator.of(
                                      context,
                                      rootNavigator: true,
                                    ).pushNamed(BasketDetailScreen.routeName);
                                  },
                                  child: BasketItemCard(basket),
                                );
                              },
                            ),
                    ),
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
                              'No items available yet !',
                              style: themeModel
                                  .theme
                                  .appBarTheme
                                  .titleTextStyle!
                                  .copyWith(color: Colors.black87),
                            ),
                            // SizedBox(height: MediaQuery.of(context).size.height/5,),
                          ],
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
