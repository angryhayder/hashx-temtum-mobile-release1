import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';

class StoreHeading extends StatelessWidget {
  String heading;
  String subHeading;
  String rating;
  String image;
  bool ratingAtLast;
  bool showArrow;

  StoreHeading({
    super.key,
    required this.heading,
    required this.subHeading,
    required this.rating,
    required this.image,
    this.ratingAtLast = false,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              ClipOval(
                child: CachedNetworkImage(
                  imageUrl: image,
                  height: 52,
                  width: 52,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      heading,
                      style: const TextStyle(
                        color: Constants.colorBlack,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      textDirection: ratingAtLast
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      children: [
                        Row(
                          children: [
                            Text(rating),
                            const SizedBox(width: 2),
                            const Icon(
                              Icons.star,
                              color: Constants.colorBlack,
                              size: 14,
                            ),
                          ],
                        ),
                        const SizedBox(width: 5),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Constants.colorBlack.withValues(alpha: 0.4),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(subHeading),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (showArrow)
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Constants.colorSecondaryBackground,
            ),
            padding: const EdgeInsets.all(6),
            child: const Icon(
              Icons.arrow_forward_rounded,
              color: Constants.colorBlack,
              size: 20,
            ),
          ),
      ],
    );
  }
}
