
import 'dart:ui';

import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

class Constants{
  static const Color colorPrimary = Color(0xFF34469A);
  static const Color colorPrimaryDark = Color(0xFF232F63);
  static const Color colorSecondary = Color(0xFFF56060);
  static const Color colorWhite = Color(0xFFFFFFFF);
  static const Color colorBlack = Color(0xFF000000);
  static const Color colorGray = Color(0xFF666666);
  static const Color colorGray4 = Color(0xFFF5F5F5);
  static const Color colorGray3 = Color(0xFFF7F7F7);
  static const Color colorGray2 = Color(0xFFF3F0F3);
  static const Color colorPrimaryBackground = colorWhite;
  static const Color colorSecondaryBackground = Color(0xFFF3F0F3);
  static const Color colorPrimaryText = Color(0xFF688295);
  static const Color colorWalletPrimary = Color(0xFF34469A);
  static const Color colorWalletBg = Color(0xFFEDF3FD);

}


class Utils{
  static Future<Position?> getUserCoordinates() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled, cannot get location
      print('Location services are disabled.');
      return null;
    }

    // Check for permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('Location permission denied');
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('Location permission permanently denied');
      return null;
    }

    // When permission is granted, get position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    print('Latitude: ${position.latitude}, Longitude: ${position.longitude}');
    return position;
  }
}

double calculateDiscount(bool hasDiscount,String discountType,double amount, double value){
  double discount=0.0;
  if(!hasDiscount){
    if(discountType=="percentage"){
      discount=double.parse((amount*value/100).toStringAsFixed(2));
    }else{
      discount=double.parse(value.toStringAsFixed(2));
    }
  }
  return discount;
}

String formatDate(String isoString) {
  DateTime dateTime = DateTime.parse(isoString).toLocal();
  String day = DateFormat('EEEE').format(dateTime); // Sunday
  String date = DateFormat('d').format(dateTime); // 24
  String month = DateFormat('MMM').format(dateTime); // June

  // Add suffix to date
  String suffix;
  if (date.endsWith("1") && date != "11") {
    suffix = "st";
  } else if (date.endsWith("2") && date != "12") {
    suffix = "nd";
  } else if (date.endsWith("3") && date != "13") {
    suffix = "rd";
  } else {
    suffix = "th";
  }

  return "$day $date$suffix $month";
}

String formatTime(String isoString) {
  DateTime dateTime = DateTime.parse(isoString).toLocal();
  return DateFormat('h:mm a').format(dateTime); // 8:00 PM
}


String buildIsoDateTime(String date, String time) {
  // Example inputs:
  // date = "2025-10-01"
  // time = "08:30 PM"

  // Parse the date
  DateTime parsedDate = DateTime.parse(date);

  // Parse the time
  final timeParts = time.split(" ");
  final hourMinute = timeParts[0].split(":");
  int hour = int.parse(hourMinute[0]);
  int minute = int.parse(hourMinute[1]);

  // Handle AM/PM
  if (timeParts.length > 1) {
    String period = timeParts[1].toUpperCase();
    if (period == "PM" && hour != 12) {
      hour += 12;
    } else if (period == "AM" && hour == 12) {
      hour = 0;
    }
  }

  // Combine date & time
  DateTime finalDateTime = DateTime.utc(
    parsedDate.year,
    parsedDate.month,
    parsedDate.day,
    hour,
    minute,
  );

  // Return ISO8601 string
  return finalDateTime.toIso8601String().replaceAll(".000", "");
}


String buildIsoDateTime2(String date, String time) {
  // Parse the date
  DateTime parsedDate = DateTime.parse(date);

  // Parse the time
  final timeParts = time.split(" ");
  final hourMinute = timeParts[0].split(":");
  int hour = int.parse(hourMinute[0]);
  int minute = int.parse(hourMinute[1]);

  // Handle AM/PM
  if (timeParts.length > 1) {
    String period = timeParts[1].toUpperCase();
    if (period == "PM" && hour != 12) {
      hour += 12;
    } else if (period == "AM" && hour == 12) {
      hour = 0;
    }
  }

  // Combine date & time in local time
  DateTime finalDateTime = DateTime(
    parsedDate.year,
    parsedDate.month,
    parsedDate.day,
    hour,
    minute,
  );

  // Format: yyyy-MM-dd HH:mm
  return DateFormat('yyyy-MM-dd HH:mm').format(finalDateTime);
}

final formatter = NumberFormat.currency(
  locale: 'en_US', // you can change locale e.g. 'hi_IN', 'de_DE'
  symbol: '',      // empty symbol to avoid $ or other signs
  decimalDigits: 2,
);