import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';

class CustomChip extends StatelessWidget {
  String label;
  Widget? icon;
  bool isSelected;

  CustomChip({required this.label, this.icon, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Constants.colorPrimary
              : Constants.colorSecondaryBackground,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            if (icon != null) ...[icon!, const SizedBox(width: 6)],
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Constants.colorWhite : Constants.colorBlack,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
