import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: denim,
    unselectedWidgetColor: gray,
    cardColor: antiFlashWhite,
    scaffoldBackgroundColor: white,
    colorScheme: ColorScheme.light(
      primary: denim,
      secondary: antiFlashWhite,
      secondaryContainer: cadetGray,
      background: prussianBlue,
      primaryContainer: prussianBlue2,
      tertiary: gunmetal
    ),
    bottomNavigationBarTheme:
    BottomNavigationBarThemeData(backgroundColor: Colors.white),
    textTheme: TextTheme(
      headlineSmall: TextStyle(),
      headlineMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500
      ),
      headlineLarge: TextStyle(),
      bodySmall: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400
      ),
      bodyMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500
      ),
      bodyLarge: TextStyle(),
      titleSmall: TextStyle(),
      titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500
      ),
      titleLarge: TextStyle()
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
  );



  static const Color denim = Color(0xFF285EAC);
  static const Color antiFlashWhite = Color(0xFFEEEEEE);
  static const Color platinum = Color(0xE7EEEEEE);
  static const Color gray = Color(0xFF757575);
  static const Color gunmetal = Color(0xFF1F2937);
  static const Color gold = Color(0xFFFED600);
  static const Color prussianBlue = Color(0xFF27374D);
  static const Color prussianBlue2 = Color(0xFF1E293B);
  static const Color cadetGray = Color(0xFF9E9E9E);
  static const Color denim_O20 = Color(0x33285EAC);
  static const Color gold_O40 = Color(0x66FED600);
  static const Color tyrianPurple_40 = Color(0x2659002E);
  static const Color tomato = Color(0xFFFE4A49);
  static const Color white = Color(0xFFFFFFFF);



  static TextStyle addressCardButton(Color color) => TextStyle(
      color: color,
      fontWeight: FontWeight.normal,
      fontSize: 15);

  static BorderRadius topBorderRadius = BorderRadius.only(
      topLeft: Radius.circular(5),
      topRight: Radius.circular(5));

  static BorderRadius allBorderRadius = BorderRadius.all(Radius.circular(5));
}
