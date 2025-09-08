


import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/new_layout/models/variant_model.dart';
import 'package:tourist/new_layout/models/variant_type_model.dart';
import 'package:tourist/new_layout/providers/product_detail_provider.dart';
import 'package:tourist/new_layout/screens/make_reservation_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/image_slider.dart';
import 'package:tourist/new_layout/widgets/product_config_feature.dart';

class ProductPlaceOrderPage extends StatefulWidget{
  static const routeName="product_place_order";

  const ProductPlaceOrderPage({super.key});

  @override
  State<StatefulWidget> createState() =>_ProductPlaceOrderPageState();
}

class _ProductPlaceOrderPageState extends State<ProductPlaceOrderPage>{

  int quantity=1;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final productDetailProvider = context.watch<ProductDetailProvider>();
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
                  "Configure Order",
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
                  const SizedBox(
                    height: 8,
                  ),
                  CustomImageCarousel(
                      imageUrls: productDetailProvider
                          .productModel!.images),
                  // Stack(
                  //   children: [
                  //     ClipRRect(
                  //       borderRadius: BorderRadius.all(
                  //           Radius.circular(12)),
                  //       child: Image.asset(
                  //         "assets/images/sample_restaurant.png",
                  //         height: MediaQuery.of(context)
                  //                 .size
                  //                 .height *
                  //             0.3,
                  //         fit: BoxFit.cover,
                  //       ),
                  //     ),
                  //     Positioned(
                  //         top: 0,
                  //         bottom: 0,
                  //         left: 8,
                  //         child: RoundedIconButton(
                  //             Icon(
                  //               Icons.arrow_back_ios_outlined,
                  //               color: Constants.colorBlack,
                  //             ),
                  //             () {})),
                  //     Positioned(
                  //         top: 0,
                  //         bottom: 0,
                  //         right: 8,
                  //         child: RoundedIconButton(
                  //             Icon(
                  //               Icons
                  //                   .arrow_forward_ios_outlined,
                  //               color: Constants.colorBlack,
                  //             ),
                  //             () {})),
                  //   ],
                  // ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    productDetailProvider.productModel!.name,
                    style: const TextStyle(
                        color: Constants.colorBlack,
                        fontSize: 18,
                        fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Text(
                    productDetailProvider.productModel!.description,
                    style: const TextStyle(
                        color: Constants.colorBlack,
                        fontWeight: FontWeight.w400,
                        fontSize: 14),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  RichText(
                      text: TextSpan(
                          text: "Start from ",
                          style: const TextStyle(
                              color: Constants.colorBlack,
                              fontWeight: FontWeight.w500),
                          children: [
                            TextSpan(
                                text:
                                "TSW ${formatter.format(productDetailProvider.productModel!.pricing)}",
                                style: const TextStyle(
                                    color: Constants.colorPrimary,
                                    fontWeight: FontWeight.w600))
                          ])),
                  const SizedBox(
                    height: 24,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                  "assets/icons/ic_vegan.svg"),
                              const SizedBox(
                                height: 4,
                              ),
                              const Text(
                                "N/A",
                                style: TextStyle(
                                    color: Constants.colorGray,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                              )
                            ],
                          )),
                      Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                  "assets/icons/ic_starter.svg"),
                              const SizedBox(
                                height: 4,
                              ),
                              Text(
                                "${productDetailProvider.productModel!.category}",
                                style: const TextStyle(
                                    color: Constants.colorGray,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                              )
                            ],
                          )),
                      Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                  "assets/icons/ic_duration.svg"),
                              const SizedBox(
                                height: 4,
                              ),
                              const Text(
                                "23 min",
                                style: TextStyle(
                                    color: Constants.colorGray,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                              )
                            ],
                          ))
                    ],
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.warning_amber_sharp,
                        color: Colors.amber,
                        size: 18,
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Text(
                        "Allergy Disclaimer: ",
                        style: TextStyle(
                            color: Constants.colorBlack,
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: 2,
                      ),
                      Text(
                        "Contains dairy and gluten.",
                        style: TextStyle(
                            color: Constants.colorGray,
                            fontSize: 14),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Divider(
                    color: Constants.colorGray
                        .withValues(alpha: 0.2),
                    thickness: 0.5,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Text(
                    "Ingredients",
                    style: TextStyle(
                        color: Constants.colorBlack,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  const Text(
                    "Halloumi (milk), cherry tomatoes, zucchini, red onion, olive oil, flatbread (wheat)",
                    style: TextStyle(
                        color: Constants.colorGray,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Serving size",
                        style: TextStyle(
                            color: Constants.colorBlack,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                      // Text(
                      //   "Large",
                      //   style: TextStyle(
                      //       color: Constants.colorGray,
                      //       fontWeight: FontWeight.w500),
                      // ),
                      Wrap(
                        spacing: 8, // space between items
                        children: productDetailProvider
                            .productModel!.sizes
                            .map((size) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius:
                              BorderRadius.circular(20),
                            ),
                            child: Text(
                              size,
                              style: const TextStyle(
                                color: Constants.colorGray,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Garnish",
                        style: TextStyle(
                            color: Constants.colorBlack,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "Dish Garnish description",
                        style: TextStyle(
                            color: Constants.colorGray,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Side Origin",
                        style: TextStyle(
                            color: Constants.colorBlack,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "Local farm",
                        style: TextStyle(
                            color: Constants.colorGray,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20,)
                ],
              ),
            ),
          )),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            color: Constants.colorWhite,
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
                        Navigator.of(context,rootNavigator: true).pushNamed(MakeReservationPage.routeName);
                      }, child: Text("Add ${quantity} for ${formatter.format(productDetailProvider.productModel!.pricing * quantity)} TSW",style: TextStyle(color: Constants.colorWhite),)),
                )
              ],
            ),
          )
        ],
      )),
    );
  }


  Widget _buildHeadingSubHeading(String heading,String subHeading){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8,),
        Text(heading,style: const TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w600),),
        const SizedBox(height: 4,),
        Text(subHeading,style: const TextStyle(color: Constants.colorGray,fontWeight: FontWeight.w400,fontSize: 14),),
        const SizedBox(height: 8,),
      ],
    );
  }

}