


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tourist/new_layout/utils/constants.dart';

import '../widgets/rounded_icon_button.dart';

class ProductTwoDetailPage extends StatefulWidget{
  static const routeName="product_two_detail";

  const ProductTwoDetailPage({super.key});

  @override
  State<StatefulWidget> createState() =>_ProductTwoDetailPageState();
}

class _ProductTwoDetailPageState extends State<ProductTwoDetailPage>{

  int quantity=1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(onPressed: (){
            Navigator.of(context).pop();
          }, icon: const Icon(Icons.clear,color: Constants.colorGray,)),
          Expanded(child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8,),
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(12)),
                        child: Image.asset("assets/images/sample_restaurant.png",height: MediaQuery.of(context).size.height*0.3,fit: BoxFit.cover,),
                      ),
                      Positioned(
                          top: 0,
                          bottom: 0,
                          left: 8,
                          child: RoundedIconButton(const Icon(Icons.arrow_back_ios_outlined,color: Constants.colorBlack,), (){})),
                      Positioned(
                          top: 0,
                          bottom: 0,
                          right: 8,
                          child: RoundedIconButton(const Icon(Icons.arrow_forward_ios_outlined,color: Constants.colorBlack,), (){})),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  const Text("Grilled Veggie Wrap",style: TextStyle(color: Constants.colorBlack,fontSize: 18,fontWeight: FontWeight.w700),),
                  const SizedBox(height: 2,),
                  const Text("A vibrant vegetarian starter that sizzles with flavor and freshness.",style: TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w400,fontSize: 14),),
                  const SizedBox(height: 16,),
                  RichText(text: const TextSpan(
                      text: "Start from ",
                      style: TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w500),
                      children: [
                        TextSpan(
                            text: "TSW 15.4",
                            style: TextStyle(color: Constants.colorPrimary,fontWeight: FontWeight.w600)
                        )
                      ]
                  )),
                ],
              ),
            ),
          )),

          Container(
            color: Constants.colorWhite,
            margin: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 8,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Quantity",style: TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w400),),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: (){
                            setState(() {
                              if(quantity>1){
                                quantity--;
                              }
                            });
                          },
                          child: SvgPicture.asset("assets/icons/ic_minus.svg"),
                        ),
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text("$quantity",style: const TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w600),)),
                        InkWell(
                          onTap: (){
                            setState(() {
                              quantity++;
                            });
                          },
                          child: SvgPicture.asset("assets/icons/ic_plus.svg"),
                        ),
                      ],
                    )
                  ],
                ),
                Container(
                  width: double.infinity,
                  height: 80,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Constants.colorPrimaryDark,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      onPressed: (){

                      }, child: const Text("Add 1 for 32.00 TSW",style: TextStyle(color: Constants.colorWhite),)),
                )
              ],
            ),
          )
        ],
      )),
    );
  }
}