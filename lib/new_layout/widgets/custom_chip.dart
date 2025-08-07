

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tourist/new_layout/utils/constants.dart';

class CustomChip extends StatelessWidget{
  String label;
  Widget icon;

  CustomChip(this.label, this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Constants.colorSecondaryBackground,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            icon,
            const SizedBox(width: 6),
            Text(label,style: const TextStyle(color: Constants.colorBlack,fontSize: 12,fontWeight: FontWeight.w600),),
          ],
        ),
      ),
    );
  }

}