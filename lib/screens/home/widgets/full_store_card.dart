import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants.dart';

class FullStoreCard extends StatelessWidget {
  String storeName;
  String storeRating;
  String storeDuration;
  String storeImage;

  FullStoreCard({
    super.key,
    required this.storeName,
    required this.storeRating,
    required this.storeDuration,
    required this.storeImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            child: CachedNetworkImage(
              imageUrl: storeImage,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            storeName,
            style: const TextStyle(
              color: Constants.colorBlack,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          Row(
            children: [
              Row(
                children: [
                  Text(storeRating),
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
              Text(storeDuration),
            ],
          ),
        ],
      ),
    );
  }
}
