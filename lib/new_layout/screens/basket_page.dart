


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/data/basket/basket_model.dart';
import 'package:tourist/new_layout/providers/basket_provider.dart';
import 'package:tourist/new_layout/screens/basket_detail_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/basket_item_card.dart';

class BasketPage extends StatefulWidget{
  static const routeName="basket";

  const BasketPage({super.key});
  @override
  State<StatefulWidget> createState()=>_BasketPageState();
}

class _BasketPageState extends State<BasketPage>{

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<BasketProvider>().getTouristBasket();
    });
  }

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
                  "Baskets",
                  style: TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          Expanded(child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: context.watch<BasketProvider>().isLoading?Center(child: CircularProgressIndicator(color: Constants.colorPrimary,),):ListView.builder(
                shrinkWrap: true,
                itemCount: context.watch<BasketProvider>().basketsResult.length,
                itemBuilder: (context,index){
                  BasketModel basket=context.watch<BasketProvider>().basketsResult.elementAt(index);

              return InkWell(
                  onTap: (){
                    context.read<BasketProvider>().basketModel=basket;
                    Navigator.of(context,rootNavigator: true).pushNamed(BasketDetailPage.routeName);
                  },
                  child: BasketItemCard(basket));
            }),
          ))
        ],
      )),
    );
  }
}