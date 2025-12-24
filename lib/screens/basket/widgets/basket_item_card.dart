import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/utils/constants.dart';

class BasketItemCard extends StatelessWidget {
  BasketModel basket;

  BasketItemCard(this.basket);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            child: CachedNetworkImage(
              imageUrl: basket.merchant.front_image,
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
                  basket.merchant.shopname,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2),

                if (basket.merchant.business_nature == "restaurant")
                  const Row(
                    children: [
                      Icon(
                        Icons.date_range_rounded,
                        color: Constants.colorGray,
                        size: 18,
                      ),
                      SizedBox(width: 4),
                      Text(
                        "20 Jul 8:00 PM",
                        style: TextStyle(
                          color: Constants.colorGray,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 2),
                Text(
                  "${basket.items_count} Items",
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
          Text(
            "${formatter.format(basket.service_fees + basket.items.map((item) => item.product != null ? ((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity) : (item.service!.base_price * item.quantity)) // get price for each
                .fold<double>(0, (sum, price) => sum + price))} TSW",
            style: const TextStyle(
              color: Constants.colorBlack,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
