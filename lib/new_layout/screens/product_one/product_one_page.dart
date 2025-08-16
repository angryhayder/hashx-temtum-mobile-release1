



import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/restaurant_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/new_layout/providers/merchant_products_provider.dart';
import 'package:tourist/new_layout/screens/product_detail/product_one_detail_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/product_one_card.dart';
import 'package:tourist/utils/assets.dart';

class ProductOnePage extends StatefulWidget{
  static const routeName="product_one";

  const ProductOnePage({super.key});
  @override
  State<StatefulWidget> createState() =>_ProductOnePageState();
}

class _ProductOnePageState extends State<ProductOnePage>{
  int selectedIndex = 0;
  int? merchantId;
  String? merchantName;
  final List<String> tabs = ['All','Vegan', 'Kosher', 'Halal', 'Vegetarian','Siso','Volatille','Protein','Meat'];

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
          context.read<RestaurantNotifier>().getRestaurantServices(merchantId!,"");
        });
      }

      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final restaurantNotifier = context.watch<RestaurantNotifier>();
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
                  merchantName??'',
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

          restaurantNotifier.isLoading
              ? SizedBox(
              height: MediaQuery.of(context).size.height * 0.8,
              child:Center(
            child: SizedBox(
                height: 100,
                child: Lottie.asset("assets/images/progress.json")),
          ))
              : (restaurantNotifier.restaurantServices.isNotEmpty)
              ?
          Expanded(
            child:
            ListView.builder(
                shrinkWrap: true,
                itemCount: restaurantNotifier.restaurantServices.length,
                padding: const EdgeInsets.only(left: 10,right: 10,bottom: 10,top: 10),
                itemBuilder: (context,index){
                  var restaurant = restaurantNotifier.restaurantServices[index];
              return InkWell(
                  onTap: (){
                    Navigator.of(context,rootNavigator: true).pushNamed(ProductOneDetailPage.routeName, arguments: {'serviceId': restaurant.id}, );
                  },
                  child: ProductCardOne(itemImage: restaurant.hero_image, itemOffer: "-5% from 7PM to 9M", itemName: restaurant.public_name, itemTag: restaurant.dietary_tags.join(","), itemDuration: "${restaurant.prep_time} min", itemRating: "${restaurant.rating}", priceStartingAt: "${restaurant.base_price} TSW", isFav: false,));
            }),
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