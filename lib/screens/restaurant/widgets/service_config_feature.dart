import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/restaurant_notifier.dart';
import 'package:tourist/models/restaurant_service_model/service_variant_model.dart';
import 'package:tourist/utils/constants.dart';

class ServiceConfigFeature extends StatefulWidget {
  String title;
  String subTitle;
  bool isRequired;
  List<ServiceVariantModel> variants;
  String type;

  ServiceConfigFeature({
    super.key,
    required this.title,
    required this.subTitle,
    required this.isRequired,
    required this.variants,
    required this.type,
  });

  @override
  State<StatefulWidget> createState() => _ServiceConfigFeatureState();
}

class _ServiceConfigFeatureState extends State<ServiceConfigFeature> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Constants.colorBlack,
            ),
          ),
          if (widget.subTitle.isNotEmpty || widget.isRequired)
            Row(
              children: [
                Text(
                  widget.subTitle,
                  style: const TextStyle(color: Constants.colorGray),
                ),
                const SizedBox(width: 12),
                if (widget.isRequired)
                  Container(
                    decoration: const BoxDecoration(
                      color: Constants.colorSecondaryBackground,
                      borderRadius: BorderRadius.all(Radius.circular(2)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 2,
                    ),
                    child: const Text(
                      "Required",
                      style: TextStyle(color: Constants.colorBlack),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 10),

          widget.variants.isNotEmpty
              ? ListView.builder(
                  itemCount: widget.variants.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return _buildVariant(
                      context,
                      widget.variants.elementAt(index),
                    );
                  },
                )
              : SizedBox(
                  height: 80,
                  child: Center(
                    child: Text(
                      "No variants found",
                      style: TextStyle(
                        color: Constants.colorGray.withValues(alpha: 0.3),
                      ),
                    ),
                  ),
                ),
          const SizedBox(height: 10),
          Divider(color: Constants.colorGray.withValues(alpha: 0.3)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildVariant(BuildContext context, ServiceVariantModel variant) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  variant.name,
                  style: const TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  formatter.format(variant.price),
                  style: const TextStyle(
                    color: Constants.colorBlack,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                if (widget.type == "addon") {
                  List<ServiceVariantModel> ss = context
                      .read<RestaurantNotifier>()
                      .addOns;
                  if (context.read<RestaurantNotifier>().addOns.contains(
                    variant,
                  )) {
                    ss.remove(variant);
                    context.read<RestaurantNotifier>().addOns = ss;
                  } else {
                    ss.add(variant);
                    context.read<RestaurantNotifier>().addOns = ss;
                  }
                } else {
                  List<ServiceVariantModel> ss = context
                      .read<RestaurantNotifier>()
                      .beverages;
                  if (context.read<RestaurantNotifier>().beverages.contains(
                    variant,
                  )) {
                    ss.remove(variant);
                    context.read<RestaurantNotifier>().beverages = ss;
                  } else {
                    ss.add(variant);
                    context.read<RestaurantNotifier>().beverages = ss;
                  }
                }
                setState(() {});
              },
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 100),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return ScaleTransition(scale: animation, child: child);
                      },
                  child:
                      ((widget.type == "addon" &&
                              !context
                                  .watch<RestaurantNotifier>()
                                  .addOns
                                  .contains(variant)) ||
                          (widget.type == "beverage" &&
                              !context
                                  .watch<RestaurantNotifier>()
                                  .beverages
                                  .contains(variant)))
                      ? SvgPicture.asset(
                          'assets/icons/ic_add_white.svg',
                          key: const ValueKey('icon1'),
                          height: 36,
                          width: 36,
                        )
                      : SvgPicture.asset(
                          'assets/icons/ic_check.svg',
                          key: const ValueKey('icon2'),
                          height: 36,
                          width: 36,
                        ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
