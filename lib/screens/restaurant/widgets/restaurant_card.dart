import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants.dart';

class RestaurantCard extends StatefulWidget {
  String itemImage;
  String itemName;
  String itemTag;
  String itemRating;
  String priceStartingAt;
  bool isFav;

  RestaurantCard({
    super.key,
    required this.itemImage,
    required this.itemName,
    required this.itemTag,
    required this.itemRating,
    required this.priceStartingAt,
    required this.isFav,
  });

  @override
  State<StatefulWidget> createState() => _RestaurantCardState();
}

class _RestaurantCardState extends State<RestaurantCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: Constants.colorWhite,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 120,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                    child: CachedNetworkImage(
                      imageUrl: widget.itemImage,
                      fit: BoxFit.cover,
                      height: 120,
                      width: double.infinity,
                      errorWidget: (error, stack, obj) {
                        return Image.asset(
                          "assets/images/sample_restaurant.png",
                          fit: BoxFit.cover,
                          height: 120,
                          width: double.infinity,
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 100),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        },
                    child: widget.isFav
                        ? const Icon(
                            Icons.favorite,
                            color: Constants.colorSecondary,
                            key: ValueKey('icon1'),
                            size: 24,
                          )
                        : const Icon(
                            Icons.favorite_outline,
                            color: Constants.colorBlack,
                            key: ValueKey('icon1'),
                            size: 24,
                          ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    widget.itemName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Constants.colorBlack,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    widget.itemTag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Constants.colorGray,
                      fontSize: 10,
                    ),
                  ),
                  const Spacer(),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Text(formatter.format(widget.priceStartingAt),style: const TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w600),),
                        Text(
                          widget.priceStartingAt,
                          style: const TextStyle(
                            color: Constants.colorBlack,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_border_outlined,
                              color: Constants.colorBlack,
                              size: 16,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              widget.itemRating,
                              style: const TextStyle(
                                color: Constants.colorBlack,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
