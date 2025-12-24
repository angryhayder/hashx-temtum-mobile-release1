import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lottie/lottie.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/my_profile/providers/history_provider.dart';

class ReservationHistoryScreen extends StatefulWidget {
  static const routeName = "/reservations-history";

  const ReservationHistoryScreen({super.key});

  @override
  State<ReservationHistoryScreen> createState() =>
      _ReservationHistoryScreenState();
}

class _ReservationHistoryScreenState extends State<ReservationHistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HistoryProvider>().getReservationHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HistoryProvider>();
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: themeModel.secondaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text("Reservation History"),
      ),
      body: provider.isLoading
          ? Center(
              child: SizedBox(
                height: 100,
                child: Lottie.asset("assets/images/progress.json"),
              ),
            )
          : ListView.builder(
              itemCount: provider.reservations.length,
              itemBuilder: (context, index) {
                final reservation = provider.reservations[index];
                return reservation.serviceItems.isEmpty
                    ? const SizedBox()
                    : ExpansionTile(
                        collapsedIconColor: themeModel.secondaryColor,
                        iconColor: themeModel.secondaryColor,
                        leading: Icon(
                          Icons.event,
                          color: themeModel.secondaryColor,
                        ),
                        title: Text("Reservation #${reservation.id}"),
                        subtitle: Text(
                          "From ${reservation.from.toLocal().toString().split(' ')[0]}",
                        ),
                        children: reservation.serviceItems.map((item) {
                          return ListTile(
                            leading: CachedNetworkImage(
                              imageUrl: item.item.heroImage,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(
                                child: SizedBox(
                                  height: 30,
                                  child: Lottie.asset(
                                    "assets/images/progress.json",
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.error),
                            ),
                            title: Text(item.item.publicName),
                            subtitle: Text("Qty: ${item.count}"),
                            trailing: Text(
                              "${formatter.format(item.item.basePrice * item.count)} TSW",
                            ),
                          );
                        }).toList(),
                      );
              },
            ),
    );
  }
}
