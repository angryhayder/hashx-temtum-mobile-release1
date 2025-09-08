


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/new_layout/providers/basket_provider.dart';
import 'package:tourist/new_layout/utils/constants.dart';

import '../../common/theme_model.dart';
import '../../utils/assets.dart';
import '../providers/product_detail_provider.dart';
import '../widgets/image_slider.dart';
import '../widgets/rounded_icon_button.dart';

class ProductTwoDetailPage extends StatefulWidget{
  static const routeName="product_two_detail";

  const ProductTwoDetailPage({super.key});

  @override
  State<StatefulWidget> createState() =>_ProductTwoDetailPageState();
}

class _ProductTwoDetailPageState extends State<ProductTwoDetailPage>{
  int? productId;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      productId = args?['productId'];

      if (productId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.read<ProductDetailProvider>().getProductById(productId.toString());
          if(context.read<BasketProvider>().getProductBasketCount(productId!)>0){
            context.read<ProductDetailProvider>().quantity=context.read<BasketProvider>().getProductBasketCount(productId!);
          }else{
            context.read<ProductDetailProvider>().quantity=1;
          }
        });
      }

      _isInitialized = true;
    }
  }


  @override
  Widget build(BuildContext context) {
    final productDetailProvider = context.watch<ProductDetailProvider>();
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(onPressed: (){
            Navigator.of(context).pop();
          }, icon: const Icon(Icons.clear,color: Constants.colorGray,)),
          productDetailProvider.isLoading
              ? SizedBox(
              height: MediaQuery.of(context).size.height * 0.75,
              child: Center(
                child: SizedBox(
                    height: 100,
                    child: Lottie.asset("assets/images/progress.json")),
              ))
              : (productDetailProvider.productModel != null)
              ?Expanded(child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8,),
                  CustomImageCarousel(
                      imageUrls: productDetailProvider
                          .productModel!.images),
                  // Stack(
                  //   children: [
                  //     ClipRRect(
                  //       borderRadius: const BorderRadius.all(Radius.circular(12)),
                  //       child: Image.asset("assets/images/sample_restaurant.png",height: MediaQuery.of(context).size.height*0.3,fit: BoxFit.cover,),
                  //     ),
                  //     Positioned(
                  //         top: 0,
                  //         bottom: 0,
                  //         left: 8,
                  //         child: RoundedIconButton(const Icon(Icons.arrow_back_ios_outlined,color: Constants.colorBlack,), (){})),
                  //     Positioned(
                  //         top: 0,
                  //         bottom: 0,
                  //         right: 8,
                  //         child: RoundedIconButton(const Icon(Icons.arrow_forward_ios_outlined,color: Constants.colorBlack,), (){})),
                  //   ],
                  // ),
                  const SizedBox(height: 16,),
                  Text(productDetailProvider.productModel!.name,style: const TextStyle(color: Constants.colorBlack,fontSize: 18,fontWeight: FontWeight.w700),),
                  const SizedBox(height: 2,),
                  Text(productDetailProvider.productModel!.description,style: TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w400,fontSize: 14),),
                  const SizedBox(height: 16,),
                  RichText(text: TextSpan(
                      text: "Start from ",
                      style: TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w500),
                      children: [
                        TextSpan(
                            text: "TSW ${formatter.format(productDetailProvider.productModel!.pricing)}",
                            style: TextStyle(color: Constants.colorPrimary,fontWeight: FontWeight.w600)
                        )
                      ]
                  )),
                ],
              ),
            ),
          )):Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  width: double.maxFinite,
                ),
                SvgPicture.asset(
                  Assets.kNoItemImage,
                  height: MediaQuery.of(context).size.height / 3,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'No products details !',
                  style: themeModel
                      .theme.appBarTheme.titleTextStyle!
                      .copyWith(color: Colors.black87),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 5,
                ),
              ],
            ),
          ),
          productDetailProvider.productModel == null|| productDetailProvider.isLoading
              ? const SizedBox.shrink():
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
                            if(productDetailProvider.quantity>1){
                              productDetailProvider.quantity=productDetailProvider.quantity-1;
                            }
                          },
                          child: SvgPicture.asset("assets/icons/ic_minus.svg"),
                        ),
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text("${productDetailProvider.quantity}",style: const TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w600),)),
                        InkWell(
                          onTap: (){
                            productDetailProvider.quantity=productDetailProvider.quantity+1;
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
                      onPressed: ()async{
                        if(context.read<BasketProvider>().getProductBasketCount(productId!)>0){
                          await context.read<BasketProvider>().updateBasketItem(context.read<BasketProvider>().getItemIdByProduct(productDetailProvider.productModel!.id), productDetailProvider.quantity);
                        }else{
                          await context.read<BasketProvider>().addToBasket(productDetailProvider.productModel!.id, productDetailProvider.quantity);
                        }
                        Navigator.of(context).pop();
                      }, child: Text("Add ${productDetailProvider.quantity} for ${formatter.format(productDetailProvider.quantity * productDetailProvider.productModel!.pricing)} TSW",style: TextStyle(color: Constants.colorWhite),)),
                )
              ],
            ),
          )
        ],
      )),
    );
  }
}