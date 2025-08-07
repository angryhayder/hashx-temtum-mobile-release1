


import 'package:flutter/material.dart';
import 'package:tourist/new_layout/utils/constants.dart';

class CustomHeading extends StatelessWidget{
  String heading;

  CustomHeading(this.heading, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(heading,style: const TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w600,fontSize: 20),),
        Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Constants.colorSecondaryBackground,
          ),
          padding: const EdgeInsets.all(6),
          child: const Icon(Icons.arrow_forward_rounded,color: Constants.colorBlack,size: 20,),
        )
      ],
    );
  }

}