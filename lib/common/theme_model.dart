import 'package:flutter/material.dart';

class ThemeModel {
  final Color backgroundColor = const Color(0xFFEDF1F9);

  final Color secondBackgroundColor = Colors.white;
  final Color textColor = Colors.black;
  final Color secondTextColor = const Color(0xFFB5BBC9);
  final Color thirdTextColor = const Color(0xFF485068);

  final Color shadowColor = Colors.black.withOpacity(0.07);
  final Color shimmerColor = Colors.black.withOpacity(0.03);

  final Color accentColor = const Color(0xFF0D1F3C);
  final Color secondaryColor = const Color(0xFF347AF0);

  final MaterialColor swatch = const MaterialColor(0xFF0A1943, {
    50: Color(0xFFe2e2e8),
    100: Color(0xFFc6c5d2),
    200: Color(0xFF8f8fa7),
    300: Color(0xFF757592),
    400: Color(0xFF5b5c7e),
    500: Color(0xFF424469),
    600: Color(0xFF282e56),
    700: Color(0xFF0A1943),
    800: Color(0xFF041b41),
    900: Color(0xFF011d3e),
  });

  late TextStyle buttonTextStyle;

  late final ThemeData theme;

  ThemeModel() {
    const fontFamily = "TitilliumWeb";

    buttonTextStyle = const TextStyle(
      fontFamily: fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: 19,
      color: Colors.white,
    );
    theme = ThemeData(
      brightness: Brightness.light,
      dialogBackgroundColor: backgroundColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme:
          ColorScheme.fromSwatch(primarySwatch: swatch, backgroundColor: backgroundColor, brightness: Brightness.light)
              .copyWith(secondary: accentColor),
      bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.transparent),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: backgroundColor,
        selectedItemColor: accentColor,
      ),
      tabBarTheme: TabBarTheme(
        labelColor: backgroundColor,
        unselectedLabelStyle: const TextStyle(
          fontFamily: fontFamily,
          fontWeight: FontWeight.w400,
          fontSize: 15,
        ),
        labelStyle: const TextStyle(
          fontFamily: fontFamily,
          fontWeight: FontWeight.w400,
          fontSize: 15,
        ),
      ),
      appBarTheme: AppBarTheme(
          backgroundColor: accentColor,
          titleTextStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          )),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
            foregroundColor: MaterialStateProperty.all(Colors.white),
            elevation: MaterialStateProperty.all<double>(2.5),
            textStyle: MaterialStateProperty.all<TextStyle>(buttonTextStyle),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            )),
            backgroundColor: MaterialStateProperty.all(const Color(0xFF347AF0))),
      ),
      iconTheme: IconThemeData(
        color: secondTextColor,
      ),
      textTheme: TextTheme(
          displayLarge: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w600, fontSize: 26, color: textColor),
          displayMedium: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w600, fontSize: 19, color: textColor),
          displaySmall: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w700, fontSize: 16, color: textColor),
          headlineMedium: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w700, fontSize: 14, color: textColor),
          headlineSmall: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w600, fontSize: 14, color: textColor),
          titleLarge: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w600, fontSize: 14, color: textColor),
          bodyLarge: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w600, fontSize: 15, color: textColor),
          bodyMedium: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w400, fontSize: 14, color: textColor),
          titleMedium: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w600, fontSize: 14, color: textColor),
          titleSmall: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w600, fontSize: 12, color: textColor),
          bodySmall: TextStyle(fontFamily: fontFamily, fontWeight: FontWeight.w400, fontSize: 12, color: secondTextColor)),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: secondBackgroundColor,
        filled: true,
        enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: secondTextColor)),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          color: secondTextColor,
        ),
        helperStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          color: textColor,
        ),
        hintStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          color: secondTextColor,
        ),
      ),
    );
  }
}
