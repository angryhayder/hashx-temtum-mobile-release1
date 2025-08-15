


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tourist/new_layout/utils/constants.dart';

class ShopsPage extends StatefulWidget{
  static const routeName="shop_page";

  const ShopsPage();

  @override
  State<StatefulWidget> createState() =>_ShopsPageState();
}

class _ShopsPageState extends State<ShopsPage>{
  String selectedTag="All";
  final tags=["All","Souvenirs","Local Products"];
  
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.colorGray4,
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
                child: Text('SouviGood Shop',
                  style: const TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.shopping_cart_outlined, color: Constants.colorBlack),
                ),
              ),
            ],
          ),
          SizedBox(height: 10,),
          SizedBox(
            height: 30,
            child: ListView.builder(
                itemCount: tags.length,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context,index){
                  String tag=tags.elementAt(index);
                  return GestureDetector(
                    onTap: (){
                      setState(() {
                        selectedTag=tag;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: tag==selectedTag?Constants.colorPrimary:Constants.colorWhite
                      ),
                      child: Text(tag,style: TextStyle(color: tag==selectedTag?Constants.colorWhite:Constants.colorGray),),
                    ),
                  );
                }),
          ),
          SizedBox(height: 10,),
          Expanded(child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GridView.builder(
                  itemCount: 10,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 columns
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.65, // Adjust height vs width
                  ),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  padding: EdgeInsets.all(8),
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Constants.colorWhite
                      ),
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:BorderRadius.all(Radius.circular(10)),
                            child: Image.asset(
                              "assets/images/sample_food.png",
                              width: double.infinity,
                              height: 140,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Baobab Fruit Powder etst",
                            style: TextStyle(
                              color: Constants.colorWalletPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 2),
                          Text(
                            "Local Products",
                            style: TextStyle(
                              color: Constants.colorWalletPrimary.withValues(alpha: 0.4),
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "5.4 TSW",
                                style: TextStyle(
                                  color: Constants.colorPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star_rate_outlined,
                                    color: Constants.colorWalletPrimary,
                                    size: 20,
                                  ),
                                  Text(
                                    "4.9",
                                    style: TextStyle(
                                      color: Constants.colorWalletPrimary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 40,)
              ],
            ),
          ))
        ],
      )),
    );
  }
}