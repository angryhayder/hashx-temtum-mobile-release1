import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/models/basket_item_model/basket_item_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';

class BasketProductItemCard extends StatefulWidget {
  BasketItemModel basketItem;
  String type;

  BasketProductItemCard(this.basketItem, this.type, {super.key});

  @override
  State<StatefulWidget> createState() => _BasketProductItemCardState();
}

class _BasketProductItemCardState extends State<BasketProductItemCard> {
  int count = 1;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    count = widget.basketItem.quantity;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            child: CachedNetworkImage(
              imageUrl: widget.type == "shop"
                  ? widget.basketItem.product!.images.first
                  : widget.basketItem.service!.hero_image,
              height: 72,
              width: 72,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.type == "shop"
                      ? widget.basketItem.product!.name
                      : widget.basketItem.service!.public_name,
                  style: const TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.type == "shop"
                      ? widget.basketItem.product!.description
                      : widget.basketItem.service!.short_description,
                  style: const TextStyle(
                    color: Constants.colorGray,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "${widget.type == "shop" ? formatter.format((widget.basketItem.product!.pricing - calculateDiscount(widget.basketItem.product!.has_discount, widget.basketItem.product!.discount_type, widget.basketItem.product!.pricing, widget.basketItem.product!.discount_amount))) : formatter.format(widget.basketItem.service!.base_price + widget.basketItem.service!.suggested_addons.fold(0, (sum, item) => sum + item.price) + widget.basketItem.service!.beverage_pairings.fold(0, (sum, item) => sum + item.price))} TSW",
                  style: const TextStyle(
                    color: Constants.colorBlack,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(40)),
                  color: Constants.colorGray2,
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (count == 1)
                      InkWell(
                        onTap: () async {
                          if (isLoading) return;
                          final shouldDelete = await showDeleteConfirmDialog(
                            context,
                            itemName: widget.type == "shop"
                                ? widget.basketItem.product!.name
                                : widget.basketItem.service!.public_name,
                          );
                          if (!shouldDelete) return;
                          setState(() => isLoading = true);

                          context
                              .read<BasketNotifier>()
                              .deleteBasketItem(widget.basketItem.id)
                              .then((value) {
                                setState(() => isLoading = false);
                              })
                              .onError((error, stack) {
                                setState(() => isLoading = false);
                              });
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(2),
                          child: Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    if (count > 1)
                      InkWell(
                        onTap: () {
                          if (isLoading) return;
                          setState(() {
                            isLoading = true;
                            if (count > 1) {
                              count--;
                            }
                          });
                          context
                              .read<BasketNotifier>()
                              .updateBasketItem(widget.basketItem.id, count)
                              .then((value) {
                                setState(() {
                                  isLoading = false;
                                });
                              })
                              .onError((error, stack) {
                                setState(() {
                                  isLoading = false;
                                });
                              });
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(2),
                          child: Icon(
                            Icons.remove,
                            color: Constants.colorBlack,
                          ),
                        ),
                      ),
                    SizedBox(
                      width: 20,
                      child: Text(
                        "$count",
                        style: const TextStyle(
                          color: Constants.colorBlack,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        if (isLoading) return;
                        setState(() {
                          isLoading = true;
                          count++;
                        });
                        context
                            .read<BasketNotifier>()
                            .updateBasketItem(widget.basketItem.id, count)
                            .then((value) {
                              setState(() {
                                isLoading = false;
                              });
                            })
                            .onError((error, stack) {
                              setState(() {
                                isLoading = false;
                              });
                            });
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(2),
                        child: Icon(Icons.add, color: Constants.colorBlack),
                      ),
                    ),
                  ],
                ),
              ),

              if (isLoading)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Lottie.asset(
                        "assets/images/progress.json",
                        width: 40,
                        height: 40,
                        repeat: true,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<bool> showDeleteConfirmDialog(
    BuildContext context, {
    String? itemName,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true, // user must tap a button
      builder: (context) => AlertDialog(
        title: const Text('Confirm delete'),
        content: Text(
          itemName == null
              ? 'Are you sure you want to delete this item?'
              : 'Are you sure you want to delete "$itemName"?',
        ),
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
            child: Text(
              'Delete',
              style: TextStyle(color: Constants.colorWhite),
            ),
          ),
        ],
      ),
    ).then((value) => value ?? false);
  }
}
