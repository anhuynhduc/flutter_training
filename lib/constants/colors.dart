import 'package:flutter/material.dart';

class AppColors {
  static const Color backgroundColor = Color(0xFFEFEFEF); 
  static const Color primaryColor = Color(0xFF0601B4);
  static const Color bgCardSetting = Color(0xFFFFFBFF);
  static const Color circleSetting = Color(0xFFF0F0F8);
  static const Color iconSetting = Color(0xFF312FB9);
  static const Color textTitleSetting = Color(0xFF53555B);
  static const Color textDescSetting = Color(0xFFC8C8C8);
  static const Color iconRowSetting = Color(0xFFACACAC);
  static MaterialColor primarySwatch = createMaterialColor(primaryColor);

  static MaterialColor createMaterialColor(Color color) {
    List<double> strengths = <double>[.05];
    Map<int, Color> swatch = {};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (var strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}