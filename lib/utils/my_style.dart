import 'package:flutter/material.dart';

class MyStyle {
  static Color cambridgeBlue = const Color.fromARGB(255, 119, 149, 145);
  static Color night = const Color.fromARGB(255, 13, 13, 13);
  static Color onyx = const Color.fromARGB(255, 56, 58, 59);
  static Color antiflashWhite = const Color.fromARGB(255, 230, 234, 238);

  static Color vibrantPurple = const Color.fromARGB(255, 134, 69, 255);
  static Color deepIndigo = const Color.fromARGB(255, 24, 16, 89);

  static ThemeData customTheme = ThemeData(
    bottomNavigationBarTheme: myBottomTheme,
  );

  static BottomNavigationBarThemeData myBottomTheme =
      BottomNavigationBarThemeData(
    unselectedItemColor: night,
    selectedItemColor: cambridgeBlue,
  );

  static TextStyle myCategorieStyle = TextStyle(
    color: night,
    fontSize: 15,
  );

  static TextStyle myFactureTabStyle = const TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle myFactureNumberStyle = TextStyle(
    color: night,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static TextStyle myFacturePriceStyle = const TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );

  static TextStyle myFactureDateStyle = TextStyle(
    color: onyx,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle myDetailsFactureClientTitle = TextStyle(
    color: night,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle myDetailsFactureClientValue = TextStyle(
    color: onyx,
    fontSize: 14,
  );

  static TextStyle myDetailsFactureContentTitle =
      TextStyle(color: night, fontSize: 14, fontWeight: FontWeight.bold);

  static TextStyle myDetailsFactureBottomContent =
      TextStyle(color: night, fontSize: 16, fontWeight: FontWeight.bold);

  static TextStyle myClientsInProfileTextStyle = const TextStyle(
      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold);

  static TextStyle isEmptyList = TextStyle(
    color: night,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle aideTitleStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: night,
      decoration: TextDecoration.underline);
}
