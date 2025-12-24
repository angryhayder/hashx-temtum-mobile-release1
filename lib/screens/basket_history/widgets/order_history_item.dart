import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tourist/models/basket/basket_model.dart';

import '../views/order_detail_screen.dart';
import '../../../utils/constants.dart';

class OrderHistoryItem extends StatelessWidget {
  int id;
  String image;
  String name;
  String? datetime;
  int totalItem;
  String totalPrice;
  BasketModel basketModel;

  OrderHistoryItem({
    super.key,
    required this.id,
    required this.image,
    required this.name,
    this.datetime,
    required this.totalItem,
    required this.totalPrice,
    required this.basketModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                child: CachedNetworkImage(
                  imageUrl: image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Constants.colorBlack,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    if (datetime != null)
                      Row(
                        children: [
                          const Icon(
                            Icons.date_range_rounded,
                            color: Constants.colorGray,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            datetime ?? "",
                            style: const TextStyle(
                              color: Constants.colorGray,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 2),
                    Text(
                      "${totalItem} Items - ${totalPrice} TSW",
                      style: const TextStyle(
                        color: Constants.colorGray,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              SvgPicture.asset("assets/icons/ic_success.svg"),
              const SizedBox(width: 4),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Constants.colorSecondaryBackground,
                elevation: 0,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pushNamed(
                  OrderDetailScreen.routeName,
                  arguments: basketModel,
                );
              },
              child: const Text(
                "View Order",
                style: TextStyle(color: Constants.colorBlack),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
