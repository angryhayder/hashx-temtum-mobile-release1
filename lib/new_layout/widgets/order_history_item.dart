

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/constants.dart';

class OrderHistoryItem extends StatelessWidget{
  const OrderHistoryItem({super.key});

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
                child: Image.asset("assets/images/sample_restaurant.png",width: 80,height: 80,fit: BoxFit.cover,),
              ),
              const SizedBox(width: 8,),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Chakalaka Steak House",maxLines: 2,overflow: TextOverflow.ellipsis,style: TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w600),),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        Icon(Icons.date_range_rounded,color: Constants.colorGray,size: 18,),
                        SizedBox(width: 4,),
                        Text("20 Jul 8:00 PM",style: TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w400),),
                      ],
                    ),
                    SizedBox(height: 2,),
                    Text("2 Items - 73,30 TSW",style: TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w400),),
                  ],
                ),
              ),
              const SizedBox(width: 4,),
              SvgPicture.asset("assets/icons/ic_success.svg"),
              const SizedBox(width: 4,),
            ],
          ),
          const SizedBox(height: 16,),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Constants.colorSecondaryBackground,
                  elevation: 0,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8))
                  )
                ),
                onPressed: (){

            }, child: const Text("View Order",style: TextStyle(color: Constants.colorBlack),)),
          )
        ],
      ),
    );
  }

}