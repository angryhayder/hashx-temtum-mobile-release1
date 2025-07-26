import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:time_range/time_range.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/data/explore/restaurant/service_model.dart';
import 'package:tourist/extensions/time_extensions.dart';
import 'package:tourist/screens/explore/models/service_items_provider.dart';
import 'package:tourist/screens/explore/views/cart_screen.dart';
import 'package:tourist/screens/explore/views/checkout/checkout_screen.dart';
import 'package:tourist/widgets/bounce.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class ServiceDetailsScreen extends StatefulWidget {
  static const routeName = "/service-details";
  final ServiceModel serviceModel;

  const ServiceDetailsScreen({super.key, required this.serviceModel});

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ServiceItemsProvider>().init(widget.serviceModel);
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final serviceItemsProvider = context.watch<ServiceItemsProvider>();
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Image Section
                Stack(
                  children: [
                    Hero(
                      tag: 'service-image-${widget.serviceModel.id}',
                      child: CachedNetworkImage(
                        height: size.height * 0.3,
                        imageUrl: widget.serviceModel.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                    Positioned(
                      left: 16,
                      top: 16,
                      child: _buildCircleIcon(Icons.arrow_back, () {
                        Navigator.pop(context);
                      }),
                    ),
                    Positioned(
                      right: 16,
                      top: 16,
                      child: _buildCircleIcon(Icons.favorite_border, () {}),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 16,
                      right: 16,
                      child: _buildInfoCard(context, widget.serviceModel),
                    ),
                  ],
                ),
                // Content Section
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // if (widget.serviceModel.priceVariants.isNotEmpty) ...[
                      //   _buildVariantSection(
                      //       themeModel, widget.serviceModel.priceVariants),
                      //   Divider(
                      //     color: Colors.grey.shade300.withOpacity(.3),
                      //   ),
                      //   const SizedBox(height: 5),
                      // ],
                      if (widget.serviceModel.suggestedAddons.isNotEmpty) ...[
                        _buildAddOnsSection(
                            themeModel, widget.serviceModel.suggestedAddons),
                        Divider(
                          color: Colors.grey.shade300.withOpacity(.3),
                        ),
                        const SizedBox(height: 5),
                      ],
                      if (widget.serviceModel.beveragePairings.isNotEmpty) ...[
                        _buildBeveragesSection(
                            themeModel, widget.serviceModel.beveragePairings),
                        Divider(
                          color: Colors.grey.shade300.withOpacity(.3),
                        ),
                        const SizedBox(height: 5),
                      ],
                      TimeRange(
                        fromTitle: Text(
                          'From',
                          style: themeModel.theme.textTheme.bodySmall!.copyWith(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        toTitle: Text(
                          'To',
                          style: themeModel.theme.textTheme.bodySmall!.copyWith(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        textStyle: const TextStyle(
                            fontWeight: FontWeight.normal,
                            color: Colors.black87),
                        activeTextStyle: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white),
                        backgroundColor: Colors.transparent,
                        activeBackgroundColor: themeModel.secondaryColor,
                        firstTime: const TimeOfDay(hour: 08, minute: 00),
                        lastTime: const TimeOfDay(hour: 22, minute: 00),
                        timeStep: 60,
                        timeBlock: 60,
                        onRangeCompleted: (range) {
                          if (range != null) {
                            serviceItemsProvider.setDateTimeRange(
                                range.start, range.end);
                          } else {
                            serviceItemsProvider.fromTime = null;
                            serviceItemsProvider.toTime = null;
                          }
                        },
                      ),

                      const SizedBox(height: 25),
                      _buildBottomNotices(widget.serviceModel),
                    ],
                  ),
                ),
                Divider(
                  color: Colors.grey.shade300.withOpacity(.3),
                ),
                Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text("Quantity",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 18)),
                            const Spacer(),
                            _buildCircleIcon(Icons.remove, () {
                              serviceItemsProvider.removeQuantity();
                            }, color: Colors.grey.withOpacity(.3)),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              serviceItemsProvider.quantity.toString(),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            _buildCircleIcon(Icons.add, () {
                              serviceItemsProvider.addQuantity();
                            }, color: Colors.grey.withOpacity(.3)),
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        DefaultButton(
                          color: themeModel.secondaryColor.withOpacity(
                              serviceItemsProvider.isReserveButtonEnabled()
                                  ? 1
                                  : .5),
                          width: double.maxFinite,
                          onPressed: () {
                            if (serviceItemsProvider.isReserveButtonEnabled()) {
                              Navigator.pushNamed(
                                  context, CheckoutScreen.routeName);
                            }
                          },
                          child: Text(
                            'Reserve Now for  TSW ${serviceItemsProvider.calculatePrice()}',
                            style: themeModel.theme.textTheme.displaySmall!
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ],
                    ))
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, VoidCallback onPressed,
      {Color? color, Color? iconColor, double? iconSize}) {
    return Bounce(
      onPressed: onPressed,
      child: CircleAvatar(
          backgroundColor: color ?? Colors.white,
          child: Icon(
            icon,
            color: iconColor ?? Colors.black,
            size: iconSize,
          )),
    );
  }

  Widget _buildInfoCard(BuildContext context, ServiceModel serviceModel) {
    final themeModel = context.watch<ThemeModel>();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(serviceModel.category,
                  style: themeModel.theme.textTheme.bodySmall!
                      .copyWith(fontSize: 16)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Text(
                  '|',
                  style: themeModel.theme.textTheme.bodySmall!
                      .copyWith(fontSize: 14),
                ),
              ),
              const Icon(
                Icons.watch_later_outlined,
                size: 18,
                color: Colors.black,
              ),
              const SizedBox(
                width: 3,
              ),
              Text((serviceModel.prepTime).toTotalMinutes(),
                  style: themeModel.theme.textTheme.bodySmall!
                      .copyWith(fontSize: 16))
            ],
          ),
          const SizedBox(height: 6),
          Text(serviceModel.name,
              style: themeModel.theme.textTheme.headlineMedium!
                  .copyWith(fontSize: 20)),
          const SizedBox(height: 6),
          Text(serviceModel.shortDescription,
              style:
                  themeModel.theme.textTheme.bodySmall!.copyWith(fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildBeveragesSection(ThemeModel themeModel, List<Addon> beverages) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Suggested Beverages",
            style: themeModel.theme.textTheme.bodySmall!
                .copyWith(fontSize: 16, fontWeight: FontWeight.w500)),
        ...List.generate(
          beverages.length,
          (index) => _buildSelectableRow(beverages[index].name,
              "${beverages[index].price} TSW", themeModel,
              selected: beverages[index].isAddOn, onTap: () {
            setState(() {
              beverages[index].isAddOn = !beverages[index].isAddOn;
            });
          }),
        ),
      ],
    );
  }

  Widget _buildAddOnsSection(ThemeModel themeModel, List<Addon> addOns) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Select Add-Ons",
            style: themeModel.theme.textTheme.bodySmall!
                .copyWith(fontSize: 16, fontWeight: FontWeight.w500)),
        ...List.generate(
          addOns.length,
          (index) => _buildSelectableRow(
              addOns[index].name, "${addOns[index].price} TSW", themeModel,
              selected: addOns[index].isAddOn, onTap: () {
            setState(() {
              addOns[index].isAddOn = !addOns[index].isAddOn;
            });
          }),
        )
      ],
    );
  }

  Widget _buildSelectableRow(String title, String price, ThemeModel themeModel,
      {bool selected = false, required void Function() onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          Row(
            children: [
              Text(price, style: const TextStyle(color: Colors.grey)),
              const SizedBox(width: 10),
              _buildCircleIcon(
                  selected ? Icons.done_outlined : Icons.add,
                  color: selected
                      ? themeModel.secondaryColor
                      : Colors.grey.withOpacity(.3),
                  iconColor: selected ? Colors.white : null,
                  onTap)
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBottomNotices(ServiceModel serviceModel) {
    return IntrinsicHeight(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0XFFFAFAFA),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Special Order Rule:",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      serviceModel.specialOrderRules,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            const VerticalDivider(
              color: Colors.grey,
              thickness: 1,
              width: 20, // this controls total space taken by the divider
            ),
            const Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Cancellation Terms:",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Cancellable up to 1 hour before pickup.",
                      style: TextStyle(fontSize: 13),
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
