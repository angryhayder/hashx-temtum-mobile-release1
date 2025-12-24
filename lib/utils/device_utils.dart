import 'dart:io';
import 'package:flutter/material.dart';

enum DeviceType { phone, tablet }

class DeviceUtil {
  static DeviceType get _getDeviceType {
    final data = MediaQueryData.fromView(WidgetsBinding.instance.window);
    return data.size.shortestSide < 600 ? DeviceType.phone : DeviceType.tablet;
  }

  static bool get isTablet {
    return _getDeviceType == DeviceType.tablet;
  }

  static double setSp(double value) {
    double width = MediaQueryData.fromView(
      WidgetsBinding.instance.window,
    ).size.width;
    double fontSize = value * (width / 360);
    return isTablet
        ? (width > 768)
              ? (fontSize * 0.7)
              : Platform.isAndroid
              ? (fontSize * 0.7)
              : (fontSize * 0.7)
        : fontSize;
  }

  static double setHeight(double value) {
    double height = MediaQueryData.fromView(
      WidgetsBinding.instance.window,
    ).size.height;
    double fontSize = value * (height / 759);
    return isTablet ? (fontSize * 0.8) : fontSize;
  }

  static double setWidth(double value) {
    double width = MediaQueryData.fromView(
      WidgetsBinding.instance.window,
    ).size.width;
    double scaledWidth = value * (width / 360);
    return isTablet ? (scaledWidth * 0.8) : scaledWidth;
  }
}
