import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';

class CustomHeading extends StatelessWidget {
  String heading;
  Function() onViewAllClicked;

  CustomHeading(this.heading, this.onViewAllClicked, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          heading,
          style: const TextStyle(
            color: Constants.colorBlack,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        InkWell(
          onTap: () {
            onViewAllClicked();
          },
          child: Container(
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
        ),
      ],
    );
  }
}
