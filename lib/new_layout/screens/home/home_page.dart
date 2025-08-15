
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/home_notifier.dart';
import 'package:tourist/data/experience/experience_model.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/data/merchant/merchant_model.dart';
import 'package:tourist/data/shop/shop_model.dart';
import 'package:tourist/new_layout/screens/basket_page.dart';
import 'package:tourist/new_layout/screens/category_product_page.dart';
import 'package:tourist/new_layout/screens/favourites.dart';
import 'package:tourist/new_layout/screens/orders_page.dart';
import 'package:tourist/new_layout/screens/product_two_detail_page.dart';
import 'package:tourist/new_layout/screens/product_two_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/custom_chip.dart';
import 'package:tourist/new_layout/widgets/custom_heading.dart';
import 'package:tourist/new_layout/widgets/custom_search.dart';
import 'package:tourist/new_layout/widgets/store_card.dart';
import 'package:tourist/new_layout/widgets/store_heading.dart';
import 'package:tourist/screens/explore/models/explore_provider.dart';
import 'package:tourist/screens/explore/views/service_items_screen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../common/theme_model.dart';
import '../../../screens/explore/views/shops/product_details_screen.dart';
import '../../../utils/toast_utils.dart';
import '../../providers/basket_provider.dart';
import '../../widgets/experience_card.dart';
import '../../widgets/full_store_card.dart';
import '../../widgets/store_item_card.dart';
import '../product_detail/product_one_detail_page.dart';
import '../product_one/product_one_page.dart';

class HomePage extends StatefulWidget {
  static const routeName = "/home_page";

  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;

  final List<String> tabs = ['All', 'Restaurants', 'Grocery', 'Convenience'];


  Future<void> callData()async{
    final position = await Utils.getUserCoordinates();
    context.read<HomeNotifier>().setPosition(position);
    context.read<HomeNotifier>().getFastestRestaurantNearYou();
    context.read<HomeNotifier>().getTodaysOffer();
    context.read<HomeNotifier>().getFeaturedRestaurants();
    context.read<HomeNotifier>().getNationalFavourites();
    context.read<HomeNotifier>().getStoresNearYou();
    context.read<HomeNotifier>().getFeaturedGroceryStores();
    context.read<HomeNotifier>().getTrySomethingNew();
    context.read<HomeNotifier>().getAllShops();
    await context.read<HomeNotifier>().getAllExperiences();
    context.read<BasketProvider>().getTouristBasket();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      callData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      body: SafeArea(
          child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Stack(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.of(context,rootNavigator: true).pushNamed(OrdersPage.routeName);
                      },
                      child: const Text(
                        "Welcome Back",
                        style: TextStyle(
                            color: Constants.colorBlack,
                            fontSize: 20,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                        onPressed: () {},
                        icon: SvgPicture.asset("assets/icons/ic_notification.svg")),
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        IconButton(
                            icon: SvgPicture.asset("assets/icons/ic_cart.svg"),
                            onPressed: () {
                              Navigator.of(context,rootNavigator: true).pushNamed(BasketPage.routeName);
                            }),
                        if (context.read<BasketProvider>().basketsResult.isNotEmpty)
                          Positioned(
                            right: 5,
                            child: CircleAvatar(
                              radius: 10,
                              backgroundColor: themeModel.secondaryColor.withOpacity(.8),
                              child: Transform.translate(
                                offset: const Offset(0, -1.0),
                                child: Text(context.read<BasketProvider>().basketsResult.length.toString()),
                              ),
                            ),
                          )
                      ],
                    ),
                    IconButton(onPressed: (){
                      Navigator.of(context,rootNavigator: true).pushNamed(Favourites.routeName);
                    }, icon: Icon(Icons.favorite_outlined,color: Colors.red,))
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                const CustomSearchBar(
                  hintText: "Search Item or Business",
                ),
                const SizedBox(
                  height: 10,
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
                const SizedBox(
                  height: 12,
                ),
                Expanded(
                    child: RefreshIndicator(
                      onRefresh: ()async{
                        await callData();
                      },
                      child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                        physics: const AlwaysScrollableScrollPhysics(),
                                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              CustomChip("Offers",
                                  SvgPicture.asset("assets/icons/ic_offers.svg")),
                              CustomChip(
                                  "Make Reservation",
                                  SvgPicture.asset(
                                      "assets/icons/ic_reservation.svg")),
                              CustomChip("Deliver",
                                  SvgPicture.asset("assets/icons/ic_deliver.svg")),
                              CustomChip("Experience",
                                  SvgPicture.asset("assets/icons/ic_experience.svg")),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        CustomHeading("Fastest near you",(){
                          Navigator.of(context,rootNavigator: true).pushNamed(CategoryProductPage.routeName, arguments: {'categoryType': "fastest_near_you",'categoryName': "Fastest near you"},);
                        }),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: context.watch<HomeNotifier>().fastestRestaurantNearYou.length,
                              itemBuilder: (context, index) {
                                MerchantModel merchant=context.watch<HomeNotifier>().fastestRestaurantNearYou.elementAt(index);

                                return  InkWell(
                                    onTap: (){
                                      if(merchant.business_nature=="shop"){
                                        context.read<ExploreProvider>().showServiceDetails(0);
                                        Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
                                          'serviceId': merchant.id,
                                          'shopName': merchant.shop_name,
                                        });
                                      }else{
                                        Navigator.of(context,rootNavigator: true).pushNamed(ProductOnePage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }
                                },
                                child:StoreCard(
                                  storeName: merchant.shop_name,
                                  priceStartingAt: "2.30 TSW",
                                  storeTag: "Delivery Fee",
                                  storeRating: "4.5",
                                  storeDuration: "20 - 30 min",
                                  storeImage: merchant.shop_front_image,
                                  showSubheading: true,
                                ));
                              }),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Divider(
                          color: Constants.colorGray.withValues(alpha: 0.3),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        CustomHeading("Today's offers",(){
                          Navigator.of(context,rootNavigator: true).pushNamed(CategoryProductPage.routeName, arguments: {'categoryType': "todays_offer",'categoryName': "Today's offers"},);
                        }),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: context.watch<HomeNotifier>().todaysOffer.length,
                              itemBuilder: (context, index) {
                                MerchantModel merchant=context.watch<HomeNotifier>().todaysOffer.elementAt(index);

                                return  InkWell(
                                    onTap: (){
                                      if(merchant.business_nature=="shop"){
                                        context.read<ExploreProvider>().showServiceDetails(0);
                                        Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
                                          'serviceId': merchant.id,
                                          'shopName': merchant.shop_name,
                                        });
                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }else{
                                        Navigator.of(context,rootNavigator: true).pushNamed(ProductOnePage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }
                                },
                                child:StoreCard(
                                  storeName: merchant.shop_name,
                                  priceStartingAt: "2.30 TSW",
                                  storeTag: "Delivery Fee",
                                  storeRating: "4.5",
                                  storeDuration: "20 - 30 min",
                                  storeImage: merchant.shop_front_image,
                                  showSubheading: true,
                                ));
                              }),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Divider(
                          color: Constants.colorGray.withValues(alpha: 0.3),
                        ),

                        ListView.builder(
                            itemCount: context.watch<HomeNotifier>().featuredRestaurants.length,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context,index){
                              MerchantModel merchant=context.watch<HomeNotifier>().featuredRestaurants.elementAt(index);

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  InkWell(
                                    onTap:(){
                                      if(merchant.business_nature=="shop"){
                                        context.read<ExploreProvider>().showServiceDetails(0);
                                        Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
                                          'serviceId': merchant.id,
                                          'shopName': merchant.shop_name,
                                        });
                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }else{
                                        Navigator.of(context,rootNavigator: true).pushNamed(ProductOnePage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }
                                    },
                                    child: StoreHeading(
                                        heading: merchant.shop_name,
                                        subHeading: "Free Delivery",
                                        rating: "4.5",
                                        image: merchant.shop_front_image),
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),

                                  if(merchant.products.isNotEmpty)
                                  SizedBox(
                                    height: 220,
                                    child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        itemCount: merchant.products.length,
                                        itemBuilder: (context, index) {
                                          ProductModel product=merchant.products.elementAt(index);

                                          return InkWell(
                                            onTap: (){
                                              if(merchant.business_nature=="shop"){
                                                Navigator.of(context,rootNavigator: true).pushNamed(ProductDetailsScreen.routeName,
                                                    arguments: {
                                                      'product': product,
                                                    });
                                              }else{
                                                Navigator.of(context,rootNavigator: true).pushNamed(ProductOneDetailPage.routeName, arguments: {'serviceId': product.id,}, );
                                              }
                                            },
                                            child: StoreItemCard(
                                                itemName: product.name,
                                                itemPrice: "${product.pricing} TSW",
                                                itemRating: "4.5",
                                                itemDuration: "20 - 30 min",
                                                itemImage: product.imageUrl,
                                            cartCount: context.watch<BasketProvider>().getProductBasketCount(product.id),
                                            onCartClicked: ()async{
                                              if(context.read<BasketProvider>().getProductBasketCount(product.id)>0){
                                                int itemId=context.read<BasketProvider>().getItemIdByProduct(product.id);
                                                await context.read<BasketProvider>().deleteBasketItem(itemId);
                                              }else{
                                                await context.read<BasketProvider>().addToBasket(product.id, 1);
                                                print("Cart count");
                                                print(context.read<BasketProvider>().getProductBasketCount(product.id));
                                              }
                                              setState(() {

                                              });
                                            },),
                                          );
                                        }),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              );
                        }),
                        Divider(
                          color: Constants.colorGray.withValues(alpha: 0.3),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        CustomHeading("National favourite",(){
                          Navigator.of(context,rootNavigator: true).pushNamed(CategoryProductPage.routeName, arguments: {'categoryType': "national_favourite",'categoryName': "National favourite"},);
                        }),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: context.watch<HomeNotifier>().nationalFavourite.length,
                              itemBuilder: (context, index) {
                                MerchantModel merchant = context.watch<HomeNotifier>().nationalFavourite.elementAt(index);

                                return  InkWell(
                                    onTap: (){
                                      if(merchant.business_nature=="shop"){
                                        context.read<ExploreProvider>().showServiceDetails(0);
                                        Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
                                          'serviceId': merchant.id,
                                          'shopName': merchant.shop_name,
                                        });
                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }else{
                                        Navigator.of(context,rootNavigator: true).pushNamed(ProductOnePage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }
                                },
                                child:StoreCard(
                                  storeName: merchant.shop_name,
                                  priceStartingAt: "2.30 TSW",
                                  storeTag: "Delivery Fee",
                                  storeRating: "4.5",
                                  storeDuration: "20 - 30 min",
                                  storeImage: merchant.shop_front_image,
                                  showSubheading: true,
                                ));
                              }),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          height: 148,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: context.watch<HomeNotifier>().experiences.length,
                              itemBuilder: (context, index) {
                                ExperienceModel experience=context.watch<HomeNotifier>().experiences.elementAt(index);

                                return InkWell(
                                  onTap: (){
                                    launchInBrowser(experience.link);
                                  },
                                  child: ExperienceCard(
                                    background: Colors.green.withValues(alpha: 0.08),
                                    title: experience.name,
                                    subTitle:
                                        experience.description,
                                    image: experience.image,
                                  ),
                                );
                              }),
                        ),
                        const SizedBox(height: 20,),
                        CustomHeading("Stores near you",(){
                          Navigator.of(context,rootNavigator: true).pushNamed(CategoryProductPage.routeName, arguments: {'categoryType': "store_near_you",'categoryName': "Stores near you"},);
                        }),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: context.watch<HomeNotifier>().storesNearYou.length,
                              itemBuilder: (context, index) {
                                MerchantModel merchant=context.watch<HomeNotifier>().storesNearYou.elementAt(index);

                                return  InkWell(
                                    onTap: (){
                                      if(merchant.business_nature=="shop"){
                                        context.read<ExploreProvider>().showServiceDetails(0);
                                        Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
                                          'serviceId': merchant.id,
                                          'shopName': merchant.shop_name,
                                        });
                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }else{
                                        Navigator.of(context,rootNavigator: true).pushNamed(ProductOnePage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }
                                },
                                child:StoreCard(
                                  storeName: merchant.shop_name,
                                  priceStartingAt: "2.30 TSW",
                                  storeTag: "Delivery Fee",
                                  storeRating: "4.5",
                                  storeDuration: "20 - 30 min",
                                  storeImage: merchant.shop_front_image,
                                  showSubheading: true,
                                ));
                              }),
                        ),
                        const SizedBox(height: 10,),
                        Divider(color: Constants.colorGray.withValues(alpha: 0.3),),

                        ListView.builder(
                            itemCount: context.watch<HomeNotifier>().featuredGroceryStores.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context,index){
                              MerchantModel merchant=context.watch<HomeNotifier>().featuredGroceryStores.elementAt(index);

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  const SizedBox(height: 10,),
                                  InkWell(
                                    onTap:(){
                                      if(merchant.business_nature=="shop"){
                                        context.read<ExploreProvider>().showServiceDetails(0);
                                        Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
                                          'serviceId': merchant.id,
                                          'shopName': merchant.shop_name,
                                        });
                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }else{
                                        Navigator.of(context,rootNavigator: true).pushNamed(ProductOnePage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                      }
                                    },
                                    child: StoreHeading(
                                      heading: merchant.shop_name,
                                      subHeading: "From Cotsco Wholesale",
                                      rating: "4.5",
                                      image: merchant.shop_front_image,ratingAtLast: false,),
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  if(merchant.products.isNotEmpty)
                                  SizedBox(
                                    height: 220,
                                    child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        itemCount: merchant.products.length,
                                        itemBuilder: (context, index) {
                                          ProductModel product=merchant.products.elementAt(index);

                                          return InkWell(
                                            onTap: (){
                                              if(merchant.business_nature=="shop"){
                                                Navigator.of(context,rootNavigator: true).pushNamed(ProductDetailsScreen.routeName,
                                                    arguments: {
                                                      'product': product,
                                                    });
                                              }else{
                                                Navigator.of(context,rootNavigator: true).pushNamed(ProductOneDetailPage.routeName, arguments: {'serviceId': product.id,}, );
                                              }
                                            },
                                            child: StoreItemCard(
                                                itemName: product.name,
                                                itemPrice: "${product.pricing} TSW",
                                                itemRating: "4.5",
                                                itemDuration: "20 - 30 min",
                                                cartCount: context.watch<BasketProvider>().getProductBasketCount(product.id),
                                                itemImage: product.imageUrl,onCartClicked: ()async{
                                                  if(context.read<BasketProvider>().getProductBasketCount(product.id)>0){
                                                    int itemId=context.read<BasketProvider>().getItemIdByProduct(product.id);
                                                    await context.read<BasketProvider>().deleteBasketItem(itemId);
                                                  }else{
                                                    await context.read<BasketProvider>().addToBasket(product.id, 1);

                                                    print("Cart count");
                                                    print(context.read<BasketProvider>().getProductBasketCount(product.id));
                                                  }
                                                  setState(() {

                                                  });
                                            },),
                                          );
                                        }),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              );
                        }),

                        Divider(
                          color: Constants.colorGray.withValues(alpha: 0.3),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        CustomHeading("Try something new",(){
                          Navigator.of(context,rootNavigator: true).pushNamed(CategoryProductPage.routeName, arguments: {'categoryType': "try_something_new",'categoryName': "Try something new"},);
                        }),
                        const SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: context.watch<HomeNotifier>().trySomethingNew.length,
                              itemBuilder: (context, index) {
                                MerchantModel merchant=context.watch<HomeNotifier>().trySomethingNew.elementAt(index);

                                return StoreCard(
                                  storeName: merchant.shop_name,
                                  priceStartingAt: "2.30 TSW",
                                  storeTag: "Delivery Fee",
                                  storeRating: "4.5",
                                  storeDuration: "20 - 30 min",
                                  storeImage: merchant.shop_front_image,
                                  showSubheading: true,
                                );
                              }),
                        ),
                        const SizedBox(height: 10,),
                        Divider(color: Constants.colorGray.withValues(alpha: 0.3),),
                        const SizedBox(height: 10,),
                        CustomHeading("Hotels offers",(){

                        }),
                        const SizedBox(
                          height: 20,
                        ),
                        const SizedBox(
                          height: 200,
                          child: Center(child: Text("Coming soon",style: TextStyle(color: Constants.colorBlack,fontSize: 20,fontWeight: FontWeight.w700),),),
                          // child: ListView.builder(
                          //     scrollDirection: Axis.horizontal,
                          //     shrinkWrap: true,
                          //     itemCount: 10,
                          //     itemBuilder: (context, index) {
                          //       return StoreCard(
                          //         storeName: "Chakalaka Steak House ",
                          //         priceStartingAt: "2.30 TSW",
                          //         storeTag: "Delivery Fee",
                          //         storeRating: "4.5",
                          //         storeDuration: "20 - 30 min",
                          //         storeImage: "assets/images/sample_food.png",
                          //         showSubheading: true,
                          //       );
                          //     }),
                        ),
                        const SizedBox(height: 10,),
                        Divider(color: Constants.colorGray.withValues(alpha: 0.3),),
                        const SizedBox(height: 10,),
                        CustomHeading("All Stores",(){
                          Navigator.of(context,rootNavigator: true).pushNamed(CategoryProductPage.routeName, arguments: {'categoryType': "all_stores",'categoryName': "All Stores"},);
                        }),
                        const SizedBox(
                          height: 10,
                        ),
                        ListView.builder(
                            scrollDirection: Axis.vertical,
                            itemCount: context.watch<HomeNotifier>().allShops.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context,index){
                              ShopModel shop=context.watch<HomeNotifier>().allShops.elementAt(index);

                              return InkWell(
                                  onTap: (){
                                    context.read<ExploreProvider>().showServiceDetails(0);
                                    Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {
                                      'serviceId': shop.id,
                                      'shopName': shop.firstname+" "+shop.lastname,
                                    });
                                    // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': shop.id,'merchantName': shop.firstname+" "+shop.lastname},);
                                  },
                                  child: FullStoreCard(storeName: "${shop.firstname} ${shop.lastname}", storeRating: '4.5', storeDuration: '20 - 30 min', storeImage: shop.shop_front_image,));
                            })
                      ],
                                    ),
                                  ),
                    ))
              ],
            ),

            if(context.read<BasketProvider>().basketsResult.isNotEmpty)
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.6,
                    ),
                    child: InkWell(
                      onTap: (){
                        Navigator.of(context,rootNavigator: true).pushNamed(BasketPage.routeName);
                      },
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: Constants.colorBlack,
                          borderRadius: const BorderRadius.all(Radius.circular(80)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3), // soft black shadow
                              blurRadius: 8, // how soft
                              offset: const Offset(0, 4), // downward shadow
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: Row(
                          mainAxisSize: MainAxisSize.min, // wrap content
                          children: [
                            const Icon(Icons.shopping_cart_outlined, color: Constants.colorWhite),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                "${context.read<BasketProvider>().basketsResult.first.merchant!.shopname}",
                                style: const TextStyle(
                                  color: Constants.colorWhite,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis, // truncates if too long
                              ),
                            ),
                            if (context.read<BasketProvider>().basketsResult.length > 1) ...[
                              const SizedBox(width: 4),
                              Text(
                                ". ${context.read<BasketProvider>().basketsResult.length - 1}",
                                style: const TextStyle(
                                  color: Constants.colorWhite,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
          ],
        ),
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


  Future<void> launchInBrowser(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // Opens in browser
    )) {
      ToastUtils.show(
        color: Colors.red,"Cannot launch url",
      );
    }
  }
}
