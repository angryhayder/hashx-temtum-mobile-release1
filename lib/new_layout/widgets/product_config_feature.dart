


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tourist/new_layout/models/variant_model.dart';
import 'package:tourist/new_layout/utils/constants.dart';

class ProductConfigFeature extends StatefulWidget{
  String title;
  String subTitle;
  bool isRequired;
  List<VariantModel>variants;

  ProductConfigFeature(
      {super.key, required this.title, required this.subTitle, required this.isRequired, required this.variants});

  @override
  State<StatefulWidget> createState() =>_ProductConfigFeatureState();
}

class _ProductConfigFeatureState extends State<ProductConfigFeature>{
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title,style: const TextStyle(fontSize: 18,fontWeight: FontWeight.w600,color: Constants.colorBlack),),
          if(widget.subTitle.isNotEmpty || widget.isRequired)
          Row(
            children: [
              Text(widget.subTitle,style: const TextStyle(color: Constants.colorGray),),
              const SizedBox(width: 12,),
              if(widget.isRequired)
              Container(
                decoration: const BoxDecoration(
                  color: Constants.colorSecondaryBackground,
                  borderRadius: BorderRadius.all(Radius.circular(2))
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 2),
                child: const Text("Required",style: TextStyle(color: Constants.colorBlack),),
              )
            ],
          ),
          const SizedBox(height: 10,),
          ListView.builder(
              itemCount: widget.variants.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context,index){
            return _buildVariant(widget.variants.elementAt(index));
          }),
          const SizedBox(height: 10,),
          Divider(color: Constants.colorGray.withValues(alpha: 0.3),),
          const SizedBox(height: 10,),
        ],
      ),
    );
  }
  
  Widget _buildVariant(VariantModel variant){
    return Column(
      children: [
        const SizedBox(height: 10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(variant.variantName,style: const TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w500),),
                Text(variant.variantPrice,style: const TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w400,fontSize: 14),),
              ],
            ),
            GestureDetector(
              onTap: (){
                setState(() {
                  if(!variant.isSelected){
                    variant.isSelected=true;
                  }else{
                    variant.isSelected=false;
                  }
                });
              },
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 100),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: !variant.isSelected
                      ? SvgPicture.asset(
                    'assets/icons/ic_add_white.svg',
                    key: const ValueKey('icon1'),
                    height: 36,
                    width: 36,
                  )
                      : SvgPicture.asset(
                    'assets/icons/ic_check.svg',
                    key: const ValueKey('icon2'),
                    height: 36,
                    width: 36,
                  ),
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}