import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tourist/models/basket_item_model/basket_item_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/basket/widgets/basket_product_item_card.dart';

import '../../../../screens/explore/providers/explore_provider.dart';
import '../../restaurant/views/restaurant_service_screen.dart';
import '../../shop/views/products_screen.dart';
import '../../restaurant/views/make_reservation_screen.dart' hide formatTime;
import '../../checkout/views/checkout_screen.dart';

class BasketDetailScreen extends StatefulWidget {
  static const routeName = "basket-detail";

  const BasketDetailScreen({super.key});
  @override
  State<StatefulWidget> createState() => _BasketDetailScreenState();
}

class _BasketDetailScreenState extends State<BasketDetailScreen> {
  @override
  Widget build(BuildContext context) {
    if (context.watch<BasketNotifier>().basketModel == null) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        Navigator.of(context).pop();
      });
    }
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(
        child: context.watch<BasketNotifier>().basketModel != null
            ? Column(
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
                          icon: const Icon(
                            Icons.clear,
                            color: Constants.colorBlack,
                          ),
                        ),
                      ),
                      const Center(
                        child: Text(
                          "Basket",
                          style: TextStyle(
                            color: Constants.colorBlack,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Your Basket",
                                      style: TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    InkWell(
                                      onTap: () {
                                        if (context
                                                .watch<BasketNotifier>()
                                                .basketModel!
                                                .merchant
                                                .business_nature ==
                                            "restaurant") {
                                          Navigator.of(
                                            context,
                                            rootNavigator: true,
                                          ).pushNamed(
                                            RestaurantServiceScreen.routeName,
                                            arguments: {
                                              'merchantId': context
                                                  .watch<BasketNotifier>()
                                                  .basketModel!
                                                  .merchant
                                                  .id,
                                              'merchantName':
                                                  context
                                                      .watch<BasketNotifier>()
                                                      .basketModel!
                                                      .merchant
                                                      .first_name +
                                                  " " +
                                                  context
                                                      .watch<BasketNotifier>()
                                                      .basketModel!
                                                      .merchant
                                                      .last_name,
                                            },
                                          );
                                        } else {
                                          Navigator.of(
                                            context,
                                            rootNavigator: true,
                                          ).pushNamed(
                                            ProductsScreen.routeName,
                                            arguments: {
                                              'serviceId': context
                                                  .watch<BasketNotifier>()
                                                  .basketModel!
                                                  .merchant
                                                  .id,
                                              'shopName':
                                                  context
                                                      .watch<BasketNotifier>()
                                                      .basketModel!
                                                      .merchant
                                                      .first_name +
                                                  " " +
                                                  context
                                                      .watch<BasketNotifier>()
                                                      .basketModel!
                                                      .merchant
                                                      .last_name,
                                            },
                                          );
                                        }
                                      },
                                      child: RichText(
                                        text: TextSpan(
                                          text:
                                              context
                                                      .watch<BasketNotifier>()
                                                      .basketModel!
                                                      .merchant
                                                      .business_nature ==
                                                  "restaurant"
                                              ? "Reservation at "
                                              : "Purchase from ",
                                          style: const TextStyle(
                                            color: Constants.colorGray,
                                            fontWeight: FontWeight.w400,
                                          ),
                                          children: [
                                            TextSpan(
                                              text:
                                                  "${context.watch<BasketNotifier>().basketModel!.merchant.shopname}",
                                              style: const TextStyle(
                                                color: Constants.colorBlack,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                IconButton(
                                  onPressed: () async {
                                    final shouldDelete =
                                        await showDeleteConfirmDialog(context);
                                    if (!shouldDelete) return;

                                    context
                                        .read<BasketNotifier>()
                                        .deleteBasket(
                                          context
                                              .read<BasketNotifier>()
                                              .basketModel!
                                              .id,
                                        )
                                        .then((value) {
                                          Navigator.of(context).pop();
                                        })
                                        .onError((error, stack) {});
                                  },
                                  icon: SvgPicture.asset(
                                    "assets/icons/ic_delete.svg",
                                    width: 36,
                                    height: 36,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          if (context
                                      .watch<BasketNotifier>()
                                      .basketModel!
                                      .merchant
                                      .business_nature ==
                                  "restaurant" &&
                              context
                                      .watch<BasketNotifier>()
                                      .basketModel!
                                      .data !=
                                  null)
                            Container(
                              color: Constants.colorGray2,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              "${formatDate(context.watch<BasketNotifier>().basketModel!.data!.from)}",
                                              style: const TextStyle(
                                                color: Constants.colorBlack,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              "${formatTime(context.watch<BasketNotifier>().basketModel!.data!.from)}",
                                              style: const TextStyle(
                                                color: Constants.colorGray,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Icon(
                                              Icons.arrow_forward_outlined,
                                              color: Constants.colorGray,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              "${formatTime(context.watch<BasketNotifier>().basketModel!.data!.to)}",
                                              style: const TextStyle(
                                                color: Constants.colorGray,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          "${context.watch<BasketNotifier>().basketModel!.data!.guests_count} Guests",
                                          style: const TextStyle(
                                            color: Constants.colorGray,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      showReservationBottomSheet(
                                        context,
                                        context
                                            .read<BasketNotifier>()
                                            .basketModel!
                                            .data!
                                            .from,
                                        context
                                            .read<BasketNotifier>()
                                            .basketModel!
                                            .data!
                                            .to,
                                        context
                                            .read<BasketNotifier>()
                                            .basketModel!
                                            .data!
                                            .guests_count,
                                      );
                                    },
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      child: Text(
                                        "Edit",
                                        style: TextStyle(
                                          color: Constants.colorBlack,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 10),
                                Text(
                                  "${context.watch<BasketNotifier>().basketModel!.items_count} Items Included",
                                  style: TextStyle(
                                    color: Constants.colorGray,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(height: 10),

                                if (context
                                    .watch<BasketNotifier>()
                                    .basketModel!
                                    .items
                                    .isNotEmpty)
                                  ListView.builder(
                                    itemCount: context
                                        .watch<BasketNotifier>()
                                        .basketModel!
                                        .items
                                        .length,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      BasketItemModel basketItem = context
                                          .watch<BasketNotifier>()
                                          .basketModel!
                                          .items
                                          .elementAt(index);

                                      return BasketProductItemCard(
                                        basketItem,
                                        context
                                            .read<BasketNotifier>()
                                            .basketModel!
                                            .merchant
                                            .business_nature,
                                      );
                                    },
                                  ),
                                const SizedBox(height: 10),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: InkWell(
                                    onTap: () {
                                      if (context
                                              .read<BasketNotifier>()
                                              .basketModel!
                                              .merchant
                                              .business_nature ==
                                          "shop") {
                                        context
                                            .read<ExploreProvider>()
                                            .showServiceDetails(0);
                                        Navigator.of(
                                          context,
                                          rootNavigator: true,
                                        ).pushNamedAndRemoveUntil(
                                          ProductsScreen.routeName,
                                          arguments: {
                                            'serviceId': context
                                                .read<BasketNotifier>()
                                                .basketModel!
                                                .merchant
                                                .id,
                                            'shopName': context
                                                .read<BasketNotifier>()
                                                .basketModel!
                                                .merchant
                                                .shopname,
                                          },
                                          (Route<dynamic> route) =>
                                              route.isFirst,
                                        );
                                      } else if (context
                                              .read<BasketNotifier>()
                                              .basketModel!
                                              .merchant
                                              .business_nature ==
                                          "restaurant") {
                                        context
                                            .read<ExploreProvider>()
                                            .showServiceDetails(1);
                                        Navigator.of(
                                          context,
                                          rootNavigator: true,
                                        ).pushNamedAndRemoveUntil(
                                          RestaurantServiceScreen
                                              .routeName,
                                          arguments: {
                                            'merchantId': context
                                                .read<BasketNotifier>()
                                                .basketModel!
                                                .merchant
                                                .id,
                                            'merchantName': context
                                                .read<BasketNotifier>()
                                                .basketModel!
                                                .merchant
                                                .shopname,
                                          },
                                          (Route<dynamic> route) =>
                                              route.isFirst,
                                        );
                                      }
                                    },
                                    child: Container(
                                      decoration: const BoxDecoration(
                                        color: Constants.colorGray2,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(40),
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 10,
                                      ),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.add,
                                            color: Constants.colorBlack,
                                            size: 20,
                                          ),
                                          SizedBox(width: 2),
                                          Text(
                                            "Add more items",
                                            style: TextStyle(
                                              color: Constants.colorBlack,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Divider(color: Constants.colorGray2),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  "Total",
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                GestureDetector(
                                  onTap: () {
                                    showFeeBottomSheet(context);
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 8,
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          "+ fee",
                                          style: TextStyle(
                                            color: Constants.colorGray,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        Icon(
                                          Icons.info_outline,
                                          color: Constants.colorGray,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "${formatter.format(context.watch<BasketNotifier>().basketModel!.service_fees + context.watch<BasketNotifier>().basketModel!.items.map((item) => item.product != null ? ((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity) : (item.service!.base_price * item.quantity)) // get price for each
                                  .fold<double>(0, (sum, price) => sum + price))} TSW",
                              style: TextStyle(
                                color: Constants.colorBlack,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: double.infinity,
                          height: 80,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Constants.colorPrimaryDark,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                            ),
                            onPressed: () {
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(CheckoutScreen.routeName);
                            },
                            child: const Text(
                              "Checkout",
                              style: TextStyle(color: Constants.colorWhite),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : SizedBox(),
      ),
    );
  }

  void showFeeBottomSheet(BuildContext rootContext) {
    showModalBottomSheet(
      context: rootContext,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                color: Constants.colorWhite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Title
                    const Text(
                      "How our fee work",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Constants.colorBlack,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/ic_fee.svg",
                          height: 16,
                          width: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Platform fess",
                                style: TextStyle(
                                  color: Constants.colorBlack,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "This helps us run our app, operations, and support teams. It’s a flat fee of ${formatter.format(rootContext.read<BasketNotifier>().basketModel!.service_fees)} TSW",
                                style: const TextStyle(
                                  color: Constants.colorGray,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Continue Button
                    Container(
                      width: double.infinity,
                      height: 80,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Constants.colorPrimaryDark,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Got it",
                          style: TextStyle(color: Constants.colorWhite),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void showReservationBottomSheet(
    BuildContext context,
    String from,
    String to,
    int guestCount,
  ) {
    String date = DateFormat("yyyy-MM-dd").format(DateTime.parse(from));
    String fromTime = DateFormat("hh:mm a").format(DateTime.parse(from));
    String toTime = DateFormat("hh:mm a").format(DateTime.parse(to));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                color: Constants.colorWhite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Title
                    const Text(
                      "Edit Reservation",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Constants.colorBlack,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Date Picker
                    const Text(
                      "Date",
                      style: TextStyle(
                        color: Constants.colorGray,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        DateTime? picked = await showIOSDatePickerBottomSheet(
                          context,
                          initialDate: DateTime.parse(from),
                        );
                        if (picked != null) {
                          setState(() {
                            date = DateFormat("yyyy-MM-dd").format(picked);
                          });
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: Constants.colorSecondaryBackground,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              formatDate(date),
                              style: const TextStyle(
                                color: Constants.colorBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const Icon(
                              Icons.date_range,
                              color: Constants.colorBlack,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Time Picker
                    const Text(
                      "Time",
                      style: TextStyle(
                        color: Constants.colorGray,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        final result = await showTimeRangePicker(context);
                        if (result != null) {
                          setState(() {
                            fromTime = result['start'].toString();
                            toTime = result['end'].toString();
                          });
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: Constants.colorSecondaryBackground,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  fromTime,
                                  style: const TextStyle(
                                    color: Constants.colorBlack,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.arrow_forward_outlined,
                                  color: Constants.colorBlack,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  toTime,
                                  style: const TextStyle(
                                    color: Constants.colorBlack,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.access_time,
                              color: Constants.colorBlack,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Guest Picker
                    const Text(
                      "Guests",
                      style: TextStyle(
                        color: Constants.colorGray,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: Constants.colorSecondaryBackground,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (guestCount > 1) guestCount--;
                              });
                            },
                            child: const Icon(
                              Icons.remove,
                              color: Constants.colorBlack,
                            ),
                          ),
                          Text(
                            "$guestCount Guests",
                            style: const TextStyle(
                              color: Constants.colorBlack,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                guestCount++;
                              });
                            },
                            child: const Icon(
                              Icons.add,
                              color: Constants.colorBlack,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Continue Button
                    Container(
                      width: double.infinity,
                      height: 80,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Constants.colorPrimaryDark,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                        onPressed: () {
                          context
                              .read<BasketNotifier>()
                              .updateBasket(
                                context.read<BasketNotifier>().basketModel!.id,
                                buildIsoDateTime(date, fromTime),
                                buildIsoDateTime(date, toTime),
                                guestCount,
                              )
                              .then((value) {
                                Navigator.of(context).pop();
                              })
                              .onError((error, stack) {});
                        },
                        child: const Text(
                          "Save",
                          style: TextStyle(color: Constants.colorWhite),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      setState(() {});
    });
  }

  Future<DateTime?> showIOSDatePickerBottomSheet(
    BuildContext context, {
    DateTime? initialDate,
  }) async {
    DateTime tempPickedDate = initialDate ?? DateTime.now();

    return await showModalBottomSheet<DateTime>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SizedBox(
          height: 300,
          child: Column(
            children: [
              // Header with Cancel and Done buttons
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text("Cancel"),
                      onPressed: () {
                        Navigator.pop(context); // dismiss without result
                      },
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text(
                        "Done",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Navigator.pop(
                          context,
                          tempPickedDate,
                        ); // return selected date
                      },
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: initialDate ?? DateTime.now(),
                  mode: CupertinoDatePickerMode.date,
                  onDateTimeChanged: (DateTime newDate) {
                    tempPickedDate = newDate;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<Map<String, String>?> showTimeRangePicker(
    BuildContext rootContext,
  ) async {
    final timeSlots = generateTimeSlots();
    int startIndex = 16; // 8:00 AM
    int endIndex = 20; // 10:00 AM

    FixedExtentScrollController startController = FixedExtentScrollController(
      initialItem: startIndex,
    );
    FixedExtentScrollController endController = FixedExtentScrollController(
      initialItem: endIndex,
    );

    return await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SizedBox(
          height: 360,
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text("Cancel"),
                      onPressed: () => Navigator.pop(context),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text(
                        "Done",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        if (endIndex <= startIndex) {
                          Navigator.of(
                            context,
                          ).pop(); // First close the bottom sheet
                          Future.delayed(const Duration(milliseconds: 100), () {
                            ScaffoldMessenger.of(rootContext).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "End time must be after start time",
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          });
                          return;
                        }
                        Navigator.pop(context, {
                          "start": timeSlots[startIndex],
                          "end": timeSlots[endIndex],
                        });
                      },
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Labels
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "From",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "To",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Pickers
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: startController,
                        itemExtent: 32.0,
                        onSelectedItemChanged: (int index) {
                          startIndex = index;
                        },
                        children: List.generate(
                          timeSlots.length,
                          (index) => Center(child: Text(timeSlots[index])),
                        ),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: endController,
                        itemExtent: 32.0,
                        onSelectedItemChanged: (int index) {
                          endIndex = index;
                        },
                        children: List.generate(
                          timeSlots.length,
                          (index) => Center(child: Text(timeSlots[index])),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<bool> showDeleteConfirmDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true, // user must tap a button
      builder: (context) => AlertDialog(
        title: const Text('Confirm delete'),
        content: const Text('Are you sure you want to delete this basket?'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red, // destructive color
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              'Delete',
              style: TextStyle(color: Constants.colorWhite),
            ),
          ),
        ],
      ),
    ).then((value) => value ?? false);
  }
}
