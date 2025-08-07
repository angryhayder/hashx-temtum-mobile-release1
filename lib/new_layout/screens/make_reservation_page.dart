




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tourist/new_layout/utils/constants.dart';

class MakeReservationPage extends StatefulWidget{
  static const routeName="make_reservation";

  const MakeReservationPage({super.key});
  @override
  State<StatefulWidget> createState() =>_MakeReservationPageState();
}

class _MakeReservationPageState extends State<MakeReservationPage>{
  int guestCount=1;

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
          Expanded(child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20,),
                const Text("Date",style: TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w400),),
                const SizedBox(height: 8,),
                InkWell(
                  onTap: ()async{
                    DateTime? picked = await showIOSDatePickerBottomSheet(context);
                    if (picked != null) {
                      print("Picked Date: $picked");
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      border: Border.all(color: Constants.colorSecondaryBackground,width: 1,style: BorderStyle.solid),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Sunday 20th July",style: TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w600,fontSize: 16),),
                        Icon(Icons.date_range,color: Constants.colorBlack,size: 20,)
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16,),
                const Text("Time",style: TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w400),),
                const SizedBox(height: 8,),
                InkWell(
                  onTap: ()async{
                    final result = await showTimeRangePicker(context);
                    if (result != null) {
                      print("Start: ${result['start']}, End: ${result['end']}");
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      border: Border.all(color: Constants.colorSecondaryBackground,width: 1,style: BorderStyle.solid),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("8:00 PM",style: TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w600,fontSize: 16),),
                            SizedBox(width: 4,),
                            Icon(Icons.arrow_forward_outlined,color: Constants.colorBlack,size: 20,),
                            SizedBox(width: 4,),
                            Text("10:00 PM",style: TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w600,fontSize: 16),),
                          ],
                        ),
                        Icon(Icons.access_time,color: Constants.colorBlack,size: 20,)
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16,),
                const Text("Guests",style: TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w400),),
                const SizedBox(height: 8,),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    border: Border.all(color: Constants.colorSecondaryBackground,width: 1,style: BorderStyle.solid),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: (){
                          setState(() {
                            if(guestCount>1){
                              guestCount--;
                            }
                          });
                        },
                        child: const Icon(Icons.remove,color: Constants.colorBlack,),
                      ),
                      Text("$guestCount Guests",style: const TextStyle(color: Constants.colorBlack,fontWeight: FontWeight.w600,fontSize: 16),),
                      GestureDetector(
                        onTap: (){
                          setState(() {
                            guestCount++;
                          });
                        },
                        child: const Icon(Icons.add,color: Constants.colorBlack,),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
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

                      }, child: const Text("Continue",style: TextStyle(color: Constants.colorWhite),)),
                ),
                const SizedBox(height: 16,),
              ],
            ),
          )),
        ],
      )),
    );
  }



  Future<DateTime?> showIOSDatePickerBottomSheet(BuildContext context,
      {DateTime? initialDate}) async {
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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                      child: const Text("Done", style: TextStyle(fontWeight: FontWeight.bold)),
                      onPressed: () {
                        Navigator.pop(context, tempPickedDate); // return selected date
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


  Future<Map<String, String>?> showTimeRangePicker(BuildContext rootContext) async {
    final timeSlots = generateTimeSlots();
    int startIndex = 16; // 8:00 AM
    int endIndex = 20;   // 10:00 AM

    FixedExtentScrollController startController =
    FixedExtentScrollController(initialItem: startIndex);
    FixedExtentScrollController endController =
    FixedExtentScrollController(initialItem: endIndex);

    return await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return SizedBox(
          height: 360,
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                      child:
                      const Text("Done", style: TextStyle(fontWeight: FontWeight.bold)),
                      onPressed: () {
                        if (endIndex <= startIndex) {
                          Navigator.of(context).pop(); // First close the bottom sheet
                          Future.delayed(const Duration(milliseconds: 100), () {
                            ScaffoldMessenger.of(rootContext).showSnackBar(const SnackBar(
                              content: Text("End time must be after start time"),
                              backgroundColor: Colors.red,
                            ));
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
                        child: Text("From",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.w500))),
                    Expanded(
                        child: Text("To",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.w500))),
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