import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/my_profile/models/history_provider.dart';

class OrderHistoryScreen extends StatefulWidget {
  static const routeName = "/orders-history";

  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<HistoryProvider>().getOrdersHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    HistoryProvider provider = context.watch<HistoryProvider>();
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor:themeModel.secondaryColor,
          iconTheme: const IconThemeData(color: Colors.white),
          centerTitle: true,
          title: const Text("Order History")),
      body: provider.isLoading?Center(
        child: SizedBox(
            height: 100,
            child: Lottie.asset("assets/images/progress.json")),
      ) :ListView.builder(
        itemCount: provider.orders.length,
        itemBuilder: (context, index) {
          final order = provider.orders[index];
          return order.items.isEmpty? const SizedBox() :ExpansionTile(
            collapsedIconColor: themeModel.secondaryColor,
            iconColor: themeModel.secondaryColor,
            leading:  Icon(Icons.receipt_long, color: themeModel.secondaryColor),
            title: Text("Order #${order.id}"),
            subtitle: Text(
                "Placed on ${order.createdAt.toLocal().toString().split(' ')[0]}"),
            children:  order.items.map((item) {
              return ListTile(
                leading: CachedNetworkImage(
                  imageUrl: item.product.images.first,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(
                    child: SizedBox(
                        height: 30,
                        child: Lottie.asset("assets/images/progress.json")),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
                title: Text(item.product.name),
                subtitle: item.size.isEmpty?  Text(
                    "Qty: ${item.quantity}") : Text(
                    "Size: ${item.size} | Qty: ${item.quantity}"),
                trailing: Text("\$${item.product.price * item.quantity}"),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
