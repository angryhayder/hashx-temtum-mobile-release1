import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/restaurant_notifier.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';

import '../../basket/views/basket_screen.dart';

class MakeReservationScreen extends StatefulWidget {
  static const routeName = "make_reservation";

  const MakeReservationScreen({super.key});
  @override
  State<StatefulWidget> createState() => _MakeReservationScreenState();
}

class _MakeReservationScreenState extends State<MakeReservationScreen> {
  @override
  Widget build(BuildContext context) {
    final restaurantNotifier = context.watch<RestaurantNotifier>();

    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(
        child: Column(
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
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Constants.colorBlack,
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    "Make Reservation",
                    style: TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      "Date",
                      style: TextStyle(
                        color: Constants.colorGray,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        DateTime? picked = await showIOSDatePickerBottomSheet(
                          context,
                          initialDate: DateFormat(
                            "yyyy-MM-dd",
                          ).parse(context.read<RestaurantNotifier>().date),
                        );
                        if (picked != null) {}
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(4),
                          ),
                          border: Border.all(
                            color: Constants.colorSecondaryBackground,
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat("EEEE dd MMM").format(
                                DateFormat("yyyy-MM-dd").parse(
                                  context.read<RestaurantNotifier>().date,
                                ),
                              ),
                              style: TextStyle(
                                color: Constants.colorBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const Icon(
                              Icons.date_range,
                              color: Constants.colorBlack,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Time",
                      style: TextStyle(
                        color: Constants.colorGray,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        final result = await showTimeRangePicker(
                          context,
                          fromTime: context.read<RestaurantNotifier>().fromTime,
                          toTime: context.read<RestaurantNotifier>().toTime,
                        );
                        if (result != null) {
                          if (result['start'] != null &&
                              result['end'] != null) {
                            context.read<RestaurantNotifier>().fromTime =
                                result['start']!;
                            context.read<RestaurantNotifier>().toTime =
                                result['end']!;
                          }
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(4),
                          ),
                          border: Border.all(
                            color: Constants.colorSecondaryBackground,
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  context.watch<RestaurantNotifier>().fromTime,
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.arrow_forward_outlined,
                                  color: Constants.colorBlack,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  context.watch<RestaurantNotifier>().toTime,
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.access_time,
                              color: Constants.colorBlack,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Guests",
                      style: TextStyle(
                        color: Constants.colorGray,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(4),
                        ),
                        border: Border.all(
                          color: Constants.colorSecondaryBackground,
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (context
                                        .read<RestaurantNotifier>()
                                        .guestCount >
                                    1) {
                                  context
                                          .read<RestaurantNotifier>()
                                          .guestCount =
                                      context
                                          .read<RestaurantNotifier>()
                                          .guestCount -
                                      1;
                                }
                              });
                            },
                            child: const Icon(
                              Icons.remove,
                              color: Constants.colorBlack,
                            ),
                          ),
                          Text(
                            "${context.watch<RestaurantNotifier>().guestCount} Guests",
                            style: const TextStyle(
                              color: Constants.colorBlack,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.read<RestaurantNotifier>().guestCount =
                                  context
                                      .read<RestaurantNotifier>()
                                      .guestCount +
                                  1;
                            },
                            child: const Icon(
                              Icons.add,
                              color: Constants.colorBlack,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: double.infinity,
                      height: 80,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Constants.colorPrimaryDark,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                ),
                              ),
                              onPressed:
                                  context.watch<BasketNotifier>().isLoading
                                  ? null
                                  : () {
                                      final basketProvider = context
                                          .read<BasketNotifier>();
                                      final restaurantNotifier = context
                                          .read<RestaurantNotifier>();

                                      basketProvider
                                          .updateBasket(
                                            basketProvider.getBasketIdByService(
                                              restaurantNotifier
                                                  .restaurantServiceModel!
                                                  .id,
                                            ),
                                            buildIsoDateTime(
                                              restaurantNotifier.date,
                                              restaurantNotifier.fromTime,
                                            ),
                                            buildIsoDateTime(
                                              restaurantNotifier.date,
                                              restaurantNotifier.toTime,
                                            ),
                                            restaurantNotifier.guestCount,
                                          )
                                          .then((value) {
                                            Navigator.popUntil(
                                              context,
                                              (route) => route.isFirst,
                                            );
                                            Navigator.of(
                                              context,
                                              rootNavigator: true,
                                            ).pushNamed(BasketScreen.routeName);
                                          })
                                          .onError((error, stack) {
                                            // handle error
                                          });
                                    },
                              child: const Text(
                                "Continue",
                                style: TextStyle(color: Constants.colorWhite),
                              ),
                            ),
                          ),
                          if (context.watch<BasketNotifier>().isLoading)
                            Positioned.fill(
                              child: IgnorePointer(
                                child: Center(
                                  child: Lottie.asset(
                                    "assets/images/progress.json",
                                    height: 36,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<DateTime?> showIOSDatePickerBottomSheet(
    BuildContext context, {
    DateTime? initialDate,
  }) async {
    DateTime tempPickedDate = initialDate ?? DateTime.now();

    return await showModalBottomSheet<DateTime>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SizedBox(
          height: 300,
          child: Column(
            children: [
              // Header with Cancel and Done buttons
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text("Cancel"),
                      onPressed: () {
                        Navigator.pop(context); // dismiss without result
                      },
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text(
                        "Done",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Navigator.pop(
                          context,
                          tempPickedDate,
                        ); // return selected date
                      },
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: initialDate ?? DateTime.now(),
                  mode: CupertinoDatePickerMode.date,
                  onDateTimeChanged: (DateTime newDate) {
                    tempPickedDate = newDate;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<Map<String, String>?> showTimeRangePicker(
    BuildContext rootContext, {
    String? fromTime,
    String? toTime,
  }) async {
    final timeSlots = generateTimeSlots();
    int startIndex = fromTime != null ? timeSlots.indexOf(fromTime!) : 16;
    int endIndex = toTime != null ? timeSlots.indexOf(toTime!) : 18;

    FixedExtentScrollController startController = FixedExtentScrollController(
      initialItem: startIndex,
    );
    FixedExtentScrollController endController = FixedExtentScrollController(
      initialItem: endIndex,
    );

    return await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SizedBox(
          height: 360,
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text("Cancel"),
                      onPressed: () => Navigator.pop(context),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      child: const Text(
                        "Done",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        if (endIndex <= startIndex) {
                          Navigator.of(
                            context,
                          ).pop(); // First close the bottom sheet
                          Future.delayed(const Duration(milliseconds: 100), () {
                            ScaffoldMessenger.of(rootContext).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "End time must be after start time",
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          });
                          return;
                        }
                        Navigator.pop(context, {
                          "start": timeSlots[startIndex],
                          "end": timeSlots[endIndex],
                        });
                      },
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Labels
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "From",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "To",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Pickers
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: startController,
                        itemExtent: 32.0,
                        onSelectedItemChanged: (int index) {
                          startIndex = index;
                        },
                        children: List.generate(
                          timeSlots.length,
                          (index) => Center(child: Text(timeSlots[index])),
                        ),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: endController,
                        itemExtent: 32.0,
                        onSelectedItemChanged: (int index) {
                          endIndex = index;
                        },
                        children: List.generate(
                          timeSlots.length,
                          (index) => Center(child: Text(timeSlots[index])),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

List<String> generateTimeSlots() {
  List<String> timeSlots = [];
  for (int hour = 0; hour < 24; hour++) {
    timeSlots.add(formatTime(hour, 0));
    timeSlots.add(formatTime(hour, 30));
  }
  return timeSlots;
}

String formatTime(int hour, int minute) {
  final isPM = hour >= 12;
  final h = hour % 12 == 0 ? 12 : hour % 12;
  final m = minute.toString().padLeft(2, '0');
  final period = isPM ? 'PM' : 'AM';
  return "$h:$m $period";
}
