


import 'package:flutter/material.dart';
import 'package:tourist/new_layout/screens/product_two_detail_page.dart';

import '../utils/constants.dart';
import '../widgets/product_card_two.dart';

class ProductTwoPage extends StatefulWidget{
  static const routeName="product_two";

  const ProductTwoPage({super.key});
  @override
  State<StatefulWidget> createState() =>_ProductTwoPageState();
}

class _ProductTwoPageState extends State<ProductTwoPage>{
  int selectedIndex = 0;

  final List<String> tabs = ['All', 'Food', 'Essentials', 'Home Products'];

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
                  "Costco Wholesale",
                  style: TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Align(
              alignment: Alignment.centerLeft,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(tabs.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: _buildTab(tabs[index], index),
                    );
                  }),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.red.withValues(alpha: 0.025),
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // number of columns
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72, // adjust height vs width
                ),
                itemCount: 10,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoDetailPage.routeName);
                    },
                    child: ProductCardTwo(itemImage: "assets/images/sample_food.png", itemName: "Classic Beef Burger", itemTag: "Starters", itemRating: "3.4", priceStartingAt: "4.5 TSW", isFav: false),
                  );
                },
              ),
            ),
          )
        ],
      )),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = selectedIndex == index;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isSelected
                ? Constants.colorBlack
                : Constants.colorSecondaryBackground,
            width: 3,
          ),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? Constants.colorBlack : Constants.colorBlack,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

}