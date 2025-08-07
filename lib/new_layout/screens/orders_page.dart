


import 'package:flutter/material.dart';
import 'package:tourist/new_layout/screens/order_detail_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/order_history_item.dart';

class OrdersPage extends StatefulWidget{
  static const routeName="orders";

  const OrdersPage({super.key});
  @override
  State<StatefulWidget> createState() =>_OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>{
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
                  icon: const Icon(Icons.arrow_back_rounded, color: Constants.colorBlack),
                ),
              ),
              const Center(
                child: Text(
                  "Orders",
                  style: TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: ListView.builder(
                itemCount: 2,
                shrinkWrap: true,
                padding: const EdgeInsets.only(top: 20),
                itemBuilder: (context,index){
              return InkWell(
                  onTap: (){
                    Navigator.of(context,rootNavigator: true).pushNamed(OrderDetailPage.routeName);
                  },
                  child: const OrderHistoryItem());
            }),
          )
        ],
      )),
    );
  }
}