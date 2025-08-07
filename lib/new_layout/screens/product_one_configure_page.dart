


import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tourist/new_layout/models/variant_model.dart';
import 'package:tourist/new_layout/models/variant_type_model.dart';
import 'package:tourist/new_layout/screens/make_reservation_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/product_config_feature.dart';

class ProductOneConfigurePage extends StatefulWidget{
  static const routeName="product_one_configure";

  const ProductOneConfigurePage({super.key});

  @override
  State<StatefulWidget> createState() =>_ProductOneConfigurePageState();
}

class _ProductOneConfigurePageState extends State<ProductOneConfigurePage>{
  List<VariantTypeModel>variantTypes=[
    VariantTypeModel("Choose Dish Variant", "Select 1 option", true, [VariantModel("Standard Option", "15.4 TSW", true),VariantModel("Variant Option 1", "18.4 TSW", false),VariantModel("Variant Option 2", "22.0 TSW", false)]),
    VariantTypeModel("Choose Add-Ons", "", false, [VariantModel("Extra Halloumi", "2.4 TSW", true),VariantModel("Gluten-Free Flatbread", "0.4 TSW", false)]),
    VariantTypeModel("Suggested Beverages", "", false, [VariantModel("Coke", "2.4 TSW", true)])
  ];
  int quantity=1;

  @override
  void initState() {
    super.initState();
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
                  ListView.builder(
                      itemCount: variantTypes.length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context,index){
                        VariantTypeModel variantType=variantTypes.elementAt(index);
                        return ProductConfigFeature(title: variantType.title, subTitle: variantType.subTitle, isRequired: variantType.isRequired, variants: variantType.variants);
                      }),
                  _buildHeadingSubHeading("Special Order Rule", "Gluten-free flatbread requires 24h notice"),
                  _buildHeadingSubHeading("Cancellation Terms", "Cancellable up to 1 hour before pickup."),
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
                      }, child: const Text("Add 1 for 32.00 TSW",style: TextStyle(color: Constants.colorWhite),)),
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