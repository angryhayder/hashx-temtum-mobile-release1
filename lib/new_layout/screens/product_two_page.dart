


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/new_layout/providers/product_detail_provider.dart';
import 'package:tourist/new_layout/screens/product_two_detail_page.dart';

import '../../common/theme_model.dart';
import '../../utils/assets.dart';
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
  int? merchantId;
  String? merchantName;
  final List<String> tabs = ['All', 'Starters', 'Mains', 'Desserts'];
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      merchantId = args?['merchantId'];
      merchantName = args?['merchantName'] ?? '';

      if (merchantId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.read<ProductDetailProvider>().getMerchantProducts(merchantId!);
        });
      }

      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<ProductDetailProvider>();
    final themeModel = context.watch<ThemeModel>();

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
              Center(
                child: Text(
                  "${merchantName}",
                  style: const TextStyle(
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

          productProvider.isLoading
              ? SizedBox(
              height: MediaQuery.of(context).size.height * 0.8,
              child:Center(
                child: SizedBox(
                    height: 100,
                    child: Lottie.asset("assets/images/progress.json")),
              ))
              : (productProvider.products.isNotEmpty)
              ?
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
                itemCount: productProvider.products.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  var product = productProvider.products[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoDetailPage.routeName,arguments: {'productId': product.id});
                    },
                    child: ProductCardTwo(itemImage: product.imageUrl, itemName: product.name, itemTag: product.description, itemRating: "${product.rating}", priceStartingAt: "${product.pricing} TSW", isFav: product.is_favorite!),
                  );
                },
              ),
            ),
          ):Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(width: double.maxFinite,),
                SvgPicture.asset(
                  Assets.kNoItemImage,
                  height: MediaQuery.of(context).size.height / 3,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'No products available yet !',
                  style: themeModel.theme.appBarTheme.titleTextStyle!
                      .copyWith(color: Colors.black87),
                ),
                SizedBox(height: MediaQuery.of(context).size.height/5,),
              ],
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