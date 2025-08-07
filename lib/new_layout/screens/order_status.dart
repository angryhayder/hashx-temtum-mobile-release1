



import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tourist/new_layout/screens/orders_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/heading_widget.dart';

class OrderStatus extends StatefulWidget{
  static const routeName="order_status";

  const OrderStatus({super.key});
  @override
  State<StatefulWidget> createState() =>_OrderStatusState();
}

class _OrderStatusState extends State<OrderStatus>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(child: Column(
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
                  "Transaction Completed",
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
                  Center(child: Image.asset("assets/images/img_txn_success.png")),
                  const SizedBox(height: 20,),
                  HeadingWidget("Transaction Details"),
                  const SizedBox(height: 20,),
                  const Text("Transaction ID",style: TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w400),),
                  const SizedBox(height: 8,),
                  Row(
                    children: [
                      const Expanded(child: Text("0x5e2d22f2d08c5e30b8a6e54d84db3f6c3c9b084a229fbd066b8f709e6f58e3d4",style: TextStyle(
                        color: Constants.colorGray,
                        fontWeight: FontWeight.w400,
                        fontSize: 14
                      ),)),
                      const SizedBox(width: 8,),
                      IconButton(onPressed: (){

                      }, icon: SvgPicture.asset("assets/icons/ic_open.svg"))
                    ],
                  ),
                  const SizedBox(height: 20,),
                  const Divider(color: Constants.colorGray2,),
                  const SizedBox(height: 20,),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Amount",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                      Text("81,80 TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Previous Balance",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                      Text("2471,260 TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Current Balance",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                      Text("2389,460 TSW",style: TextStyle(color: Constants.colorBlack,fontSize: 14,fontWeight: FontWeight.w400),),
                    ],
                  ),
                  const SizedBox(height: 16,),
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
                  Navigator.of(context,rootNavigator: true).pushNamed(OrdersPage.routeName);
                }, child: const Text("Continue",style: TextStyle(color: Constants.colorWhite),)),
          ),
        ],
      )),
    );
  }
}