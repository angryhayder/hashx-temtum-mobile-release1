import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';

class StoreCard extends StatelessWidget {
  String storeName;
  double priceStartingAt;
  String storeTag;
  String storeRating;
  String storeDuration;
  String storeImage;
  bool showSubheading;

  StoreCard(
      {super.key,
      required this.storeName,
      required this.priceStartingAt,
      required this.storeTag,
      required this.storeRating,
      required this.storeDuration,
      required this.storeImage,
      this.showSubheading = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.6,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: storeImage,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: Constants.colorPrimary),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: const Text(
                    "Buy 1, Get 1 free",
                    style: TextStyle(
                        color: Constants.colorWhite,
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            storeName,
            style: const TextStyle(
                color: Constants.colorBlack,
                fontWeight: FontWeight.w700,
                fontSize: 16),
          ),
          if (showSubheading)
            Row(
              children: [
                // Text(formatter.format(double.parse(priceStartingAt))),
                // Text('${priceStartingAt.toString()} TSW'),
                Text("2.3 TSW"),
                const SizedBox(
                  width: 4,
                ),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Constants.colorBlack.withValues(alpha: 0.4),
                  ),
                ),
                const SizedBox(
                  width: 4,
                ),
                Text(storeTag),
              ],
            ),
          Row(
            children: [
              Row(
                children: [
                  Text(
                    storeRating,
                  ),
                  const SizedBox(
                    width: 2,
                  ),
                  const Icon(
                    Icons.star,
                    color: Constants.colorBlack,
                    size: 14,
                  )
                ],
              ),
              const SizedBox(
                width: 4,
              ),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Constants.colorBlack.withValues(alpha: 0.4),
                ),
              ),
              const SizedBox(
                width: 4,
              ),
              Text(storeDuration)
            ],
          )
        ],
      ),
    );
  }
}
