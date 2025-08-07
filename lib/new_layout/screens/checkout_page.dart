


import 'package:flutter/material.dart';
import 'package:tourist/new_layout/screens/order_status.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/heading_widget.dart';

class CheckoutPage extends StatefulWidget{
  static const routeName="checkout";

  const CheckoutPage({super.key});
  @override
  State<StatefulWidget> createState()=>_CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage>{
  bool isItemShown=true;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.clear, color: Constants.colorBlack),
                ),
              ),
              const Center(
                child: Text(
                  "Checkout",
                  style: TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          Expanded(child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Your Basket",
                            style: TextStyle(
                                color: Constants.colorBlack,
                                fontSize: 24,
                                fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          RichText(
                              text: const TextSpan(
                                  text: "Reservation at ",
                                  style: TextStyle(
                                      color: Constants.colorGray,
                                      fontWeight: FontWeight.w400),
                                  children: [
                                    TextSpan(
                                        text: "Chakalaka Steak House",
                                        style: TextStyle(
                                            color: Constants.colorBlack,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            decoration: TextDecoration.underline))
                                  ]))
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 30,),
                  HeadingWidget("Reservation Details"),
                  const SizedBox(height: 16,),
                  const Row(
                    children: [
                      Icon(Icons.date_range,color: Constants.colorBlack,size: 20,),
                      SizedBox(width: 4,),
                      Text("Sunday 20th July",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),)
                    ],
                  ),
                  const SizedBox(height: 16,),
                  const Row(
                    children: [
                      Icon(Icons.access_time_sharp,color: Constants.colorBlack,size: 20,),
                      SizedBox(width: 4,),
                      Text("8:00 PM", style: TextStyle(color: Constants.colorBlack, fontWeight: FontWeight.w400, fontSize: 14)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_outlined, color: Constants.colorGray, size: 20),
                      SizedBox(width: 4),
                      Text("10:00 PM", style: TextStyle(color: Constants.colorBlack, fontWeight: FontWeight.w400, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  const Row(
                    children: [
                      Icon(Icons.person_outline,color: Constants.colorBlack,size: 20,),
                      SizedBox(width: 4,),
                      Text("2 Guests",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),)
                    ],
                  ),
                  const SizedBox(height: 20,),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        isItemShown=!isItemShown;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("2 Items included",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w600),),
                        IconButton(onPressed: (){
                          setState(() {
                            isItemShown=!isItemShown;
                          });
                        }, icon: Icon(isItemShown?Icons.keyboard_arrow_up:Icons.keyboard_arrow_down,color: Constants.colorBlack,)),
                      ],
                    ),
                  ),

                  if(isItemShown)
                  ...[
                    const SizedBox(height: 8,),
                    ListView.builder(
                        itemCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context,index){
                          return _buildProductItem();
                        }),
                    const SizedBox(height: 20,),
                  ],
                  const Divider(color: Constants.colorGray2,),
                  const SizedBox(height: 10,),
                  HeadingWidget("Summary"),
                  const SizedBox(height: 16,),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Items",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                      Text("73,00 TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text("Platform fees",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                          SizedBox(width: 2,),
                          Icon(Icons.info_outline,color: Constants.colorBlack,size: 14,),
                        ],
                      ),
                      Text("0,30 TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total",style: TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w700),),
                      Text("73,30 TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w700),),
                    ],
                  ),
                ],
              ),
            ),
          )),
          Container(
            width: double.infinity,
            height: 80,
            padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 12),
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Constants.colorPrimaryDark,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                onPressed: (){
                  Navigator.of(context,rootNavigator: true).pushNamed(OrderStatus.routeName);
                }, child: const Text("Confirm and pay",style: TextStyle(color: Constants.colorWhite),)),
          ),
        ],
      )),
    );
  }
  
  
  Widget _buildProductItem(){
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: const Row(
        children: [
          Expanded(
              flex: 1,
              child: Text("1X",style: TextStyle(color: Constants.colorBlack,fontSize: 16),)),
          Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Classic Beef Burger",style: TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w500),),
                  SizedBox(height: 4,),
                  Text("1x Extra Cheese, 1x Diet Coke",style: TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w400),)
                ],
              )),
          Expanded(
              flex: 2,
              child: Text("41,00 TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w500),)),

        ],
      ),
    );
  }
}