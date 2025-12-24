import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';

class ProductCard extends StatefulWidget {
  String itemImage;
  String itemOffer;
  String itemName;
  String itemTag;
  String itemDuration;
  String itemRating;
  String priceStartingAt;
  bool isFav;

  ProductCard({
    super.key,
    required this.itemImage,
    required this.itemOffer,
    required this.itemName,
    required this.itemTag,
    required this.itemDuration,
    required this.itemRating,
    required this.priceStartingAt,
    required this.isFav,
  });

  @override
  State<StatefulWidget> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: Constants.colorWhite,
      ),
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 140,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                    child: CachedNetworkImage(
                      imageUrl: widget.itemImage,
                      fit: BoxFit.cover,
                      height: 140,
                      width: double.infinity,
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  right: 8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Constants.colorSecondary,
                        ),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 2,
                        ),
                        child: Text(
                          widget.itemOffer,
                          style: const TextStyle(
                            color: Constants.colorWhite,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      AnimatedSwitcher(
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
                                size: 28,
                              )
                            : const Icon(
                                Icons.favorite_outline,
                                color: Constants.colorBlack,
                                key: ValueKey('icon1'),
                                size: 28,
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.itemName,
            style: const TextStyle(
              color: Constants.colorBlack,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.itemTag,
                style: const TextStyle(color: Constants.colorGray),
              ),
              const SizedBox(width: 8),
              Container(width: 1, height: 12, color: Constants.colorGray),
              const SizedBox(width: 8),
              const Icon(
                Icons.access_time_rounded,
                color: Constants.colorGray,
                size: 16,
              ),
              const SizedBox(width: 2),
              Text(
                widget.itemDuration,
                style: const TextStyle(color: Constants.colorGray),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star_border_outlined,
                    color: Constants.colorBlack,
                    size: 18,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    widget.itemRating,
                    style: const TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              RichText(
                text: TextSpan(
                  text: "From  ",
                  style: const TextStyle(color: Constants.colorGray),
                  children: [
                    TextSpan(
                      text: formatter.format(widget.priceStartingAt),
                      style: const TextStyle(
                        color: Constants.colorBlack,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
