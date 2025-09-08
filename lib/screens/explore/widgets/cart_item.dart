import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/data/cart/cart_model.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/screens/explore/models/cart_provider.dart';
import 'package:tourist/widgets/bounce.dart';

class CartItemWidget extends StatelessWidget {
  final CartModel item;

  const CartItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.read<CartProvider>();
    final themeModel = context.watch<ThemeModel>();
    final configNotifier = context.read<ConfigNotifier>();
    return Container(
      height: MediaQuery.of(context).size.height/7.5,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: themeModel.secondBackgroundColor,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(item.imageUrl, width: 100, height: 100, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment:CrossAxisAlignment.start ,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const Text("Category", style: TextStyle(color: Colors.grey)),

                      ],
                    ),
                    Bounce(
                      onPressed: () => cartProvider.removeItem(item.id),
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: themeModel.backgroundColor,
                        child:const Icon(Icons.delete_outline,size: 18,color: Colors.black87,) ,
                      ),
                    )
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    Text("${formatter.format(item.price)} ${configNotifier.config!.symbol}", style: themeModel.theme.textTheme.displaySmall!.copyWith(fontSize: 14)),
                    const Spacer(),
                    Bounce(
                      onPressed: () => cartProvider.increment(item.id),
                      child: CircleAvatar(
                        radius: 11,
                        backgroundColor: themeModel.backgroundColor,
                        child:const Icon(Icons.add,size: 14,color: Colors.black87,) ,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Text(item.quantity.toString(),style: themeModel.theme.textTheme.displaySmall!.copyWith(fontSize: 14),),
                    ),
                    Bounce(
                      onPressed: () => cartProvider.decrement(item.id),
                      child: CircleAvatar(
                        radius: 11,
                        backgroundColor: themeModel.backgroundColor,
                        child:const Icon(Icons.remove,size: 14,color: Colors.black87,) ,
                      ),
                    ),


                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
