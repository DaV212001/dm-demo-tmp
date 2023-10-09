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
      background: prussianBlue,
      primaryContainer: prussianBlue2,
    ),
    bottomNavigationBarTheme:
    BottomNavigationBarThemeData(backgroundColor: Colors.white),
    textTheme: TextTheme(
      headlineSmall: TextStyle(
        color: gunmetal,
        fontWeight: FontWeight.w400,
        fontSize: 13,
      ),
      headlineMedium: TextStyle(
          color: gunmetal,
          fontSize: 18,
          fontWeight: FontWeight.w600
      ),
      headlineLarge: TextStyle(
        color: denim,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
      bodySmall: TextStyle(
        color: cadetGray,
        fontSize: 13,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
  );



  static const Color denim = Color(0xFF285EAC);
  static const Color antiFlashWhite = Color(0xFFEEEEEE);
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

}
