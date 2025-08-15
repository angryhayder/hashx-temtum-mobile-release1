


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/constants.dart';

class ShopProductDetails extends StatefulWidget{
  static const routeName="shop_product_detail";

  const ShopProductDetails();

  @override
  State<StatefulWidget> createState() =>_ShopProductDetailsState();
}

class _ShopProductDetailsState extends State<ShopProductDetails>{
  bool isFav=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(child: Column(
                  children: [
                    SizedBox(
                        height: 340,
                        child: Image.asset("assets/images/img_product.png",fit: BoxFit.cover,width: double.infinity,height: double.infinity,)),

                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Souvenirs",style: TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w500),),
                          SizedBox(height: 4,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text("Elephant Charm Keychain",style: TextStyle(
                                  color: Constants.colorBlack,fontSize: 24,fontWeight: FontWeight.w600
                                ),),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text("5.4 ",style: TextStyle(color: Constants.colorBlack,fontSize: 20,fontWeight: FontWeight.w600),),
                                  Text("TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 18,fontWeight: FontWeight.w600),)
                                ],
                              )
                            ],
                          ),
                          SizedBox(height: 12,),
                          Text("Cropped puffer jacket made of technical fabric. High neck and long sleeves. Flap pocket at the chest and in-seam side pockets at the hip. ",style: TextStyle(
                            color: Constants.colorGray,
                            fontSize: 14,
                            fontWeight: FontWeight.w500
                          ),),

                        ],
                      ),
                    )
                  ],
                )),
                Positioned(
                    left: 10,
                    right: 20,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: const Icon(Icons.arrow_back_rounded, color: Constants.colorBlack),
                        ),
                        AnimatedSwitcher(
                            duration: const Duration(milliseconds: 100),
                            transitionBuilder: (Widget child, Animation<double> animation) {
                              return ScaleTransition(scale: animation, child: child);
                            },
                            child: isFav
                                ? const Icon(Icons.favorite,
                              color: Constants.colorSecondary,
                              key: ValueKey('icon1'),
                              size: 24,
                            )
                                : const Icon(Icons.favorite_outline,
                              color: Constants.colorBlack,
                              key: ValueKey('icon1'),
                              size: 24,
                            )
                        )
                      ],
                    )),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
            child: Row(
              children: [
                Expanded(child:  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Constants.colorWhite,
                      shape: const StadiumBorder(
                        side: BorderSide(color: Constants.colorPrimary,width: 1,style: BorderStyle.solid)
                      ),
                    ),
                    onPressed: (){

                    }, child: const Text("Add To Cart",style: TextStyle(color: Constants.colorPrimary),))),
                SizedBox(width: 10,),
                Expanded(child:  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Constants.colorPrimary,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: (){

                    }, child: const Text("Buy Now",style: TextStyle(color: Constants.colorWhite),)))
              ],
            ),
          )
        ],
      )),
    );
  }
}