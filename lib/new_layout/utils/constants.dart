
import 'dart:ui';

import 'package:geolocator/geolocator.dart';

class Constants{
  static const Color colorPrimary = Color(0xFF3783F5);
  static const Color colorPrimaryDark = Color(0xFF0A1938);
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
  static const Color colorWalletPrimary = Color(0xFF09409D);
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