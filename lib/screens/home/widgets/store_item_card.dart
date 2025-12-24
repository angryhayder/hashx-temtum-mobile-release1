import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../utils/constants.dart';

class StoreItemCard extends StatefulWidget {
  String itemName;
  String itemPrice;
  String itemRating;
  String itemDuration;
  String itemImage;
  int cartCount;
  Future<void> Function() onCartClicked;
  bool showPlus;

  StoreItemCard({
    super.key,
    required this.itemName,
    required this.itemPrice,
    required this.itemRating,
    required this.itemDuration,
    required this.itemImage,
    this.cartCount = 0,
    required this.onCartClicked,
    this.showPlus = true,
  });

  @override
  State<StatefulWidget> createState() => _StoreItemCardState();
}

class _StoreItemCardState extends State<StoreItemCard> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.35,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: widget.itemImage,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorWidget: (error, stack, obj) {
                    return Image.asset(
                      "assets/images/sample_restaurant.png",
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    );
                  },
                ),

                if (widget.showPlus)
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () async {
                        if (_isLoading) return;
                        setState(() => _isLoading = true);

                        setState(() {
                          if (widget.cartCount == 0) {
                            widget.cartCount = 1;
                          } else {
                            widget.cartCount = 0;
                          }
                        });
                        try {
                          await widget.onCartClicked();
                        } finally {
                          if (mounted) setState(() => _isLoading = false);
                        }
                      },
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 100),
                          transitionBuilder:
                              (Widget child, Animation<double> animation) {
                                return ScaleTransition(
                                  scale: animation,
                                  child: child,
                                );
                              },
                          child: _isLoading
                              ? Container(
                                  key: const ValueKey('loader'),
                                  height: 36,
                                  width: 36,
                                  decoration: const BoxDecoration(
                                    color: Constants.colorWhite,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Center(
                                    child: SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              Constants.colorPrimary,
                                            ),
                                      ),
                                    ),
                                  ),
                                )
                              : widget.cartCount == 0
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
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.itemName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Constants.colorBlack,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          Text(formatter.format(widget.itemPrice)),
          Row(
            children: [
              Row(
                children: [
                  Text(widget.itemRating),
                  const SizedBox(width: 2),
                  const Icon(Icons.star, color: Constants.colorBlack, size: 14),
                ],
              ),
              const SizedBox(width: 4),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Constants.colorBlack.withValues(alpha: 0.4),
                ),
              ),
              const SizedBox(width: 4),
              Text(widget.itemDuration),
            ],
          ),
        ],
      ),
    );
  }
}
