import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: denim,
    unselectedWidgetColor: gray,
    cardColor: antiFlashWhite,
    scaffoldBackgroundColor: white,
    fontFamily: "Rubik",
    buttonTheme: ButtonThemeData(
        colorScheme: ColorScheme.light(
            primary: denim, secondary: white, primaryContainer: denim_O20)),
    canvasColor: gold,
    colorScheme: ColorScheme.light(
        primary: denim,
        primaryContainer: denim_O20,
        secondary: antiFlashWhite,
        secondaryContainer: cadetGray,
        tertiary: gunmetal,
        error: tomato,
        inversePrimary: gold,
        inverseSurface: gold_O40),
    iconTheme: IconThemeData(
      color: gray
    ),
    dividerColor: gray.withOpacity(0.5),
    bottomNavigationBarTheme:
        BottomNavigationBarThemeData(backgroundColor: white),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: gunmetal.withOpacity(0.9)
    )
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: gold,
    unselectedWidgetColor: gray,
    cardColor: prussianBlue2,
    scaffoldBackgroundColor: prussianBlue,
    fontFamily: "Rubik",
    buttonTheme: ButtonThemeData(
        colorScheme: ColorScheme.dark(
            primary: denim, secondary: white, primaryContainer: denim_O20)),
    canvasColor: gold,
    iconTheme: IconThemeData(
        color: gray
    ),
    colorScheme: ColorScheme.dark(
        primary: gold,
        primaryContainer: gold_O40,
        secondary: antiFlashWhite,
        secondaryContainer: cadetGray,
        tertiary: antiFlashWhite,
        error: tomato,
        inversePrimary: denim,
        inverseSurface: denim_O20),
    dividerColor: gray.withOpacity(0.5),
    bottomNavigationBarTheme:
        BottomNavigationBarThemeData(backgroundColor: prussianBlue),
      snackBarTheme: SnackBarThemeData(
      backgroundColor: platinum
  )
  );

  static const Color denim = Color(0xFF285EAC);
  static const Color antiFlashWhite = Color(0xFFEEEEEE);
  static const Color platinum = Color(0xE7EEEEEE);
  static const Color gray = Color(0xFF757575); //gray darker
  static const Color gunmetal = Color(0xFF1F2937);
  static const Color gold = Color(0xFFFED600);
  static const Color prussianBlue = Color(0xFF27374D);
  static const Color prussianBlue2 = Color(0xFF1E293B);
  static const Color cadetGray = Color(0xFF9E9E9E); //gray
  static const Color denim_O20 = Color(0x33285EAC);
  static const Color gold_O40 = Color(0x66FED600);
  static const Color tyrianPurple_40 = Color(0x2659002E);
  static const Color tomato = Color(0xFFFE4A49);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  static TextStyle addressCardButton(Color color) =>
      TextStyle(color: color, fontWeight: FontWeight.normal, fontSize: 15);

  static BorderRadius topBorderRadius = BorderRadius.only(
      topLeft: Radius.circular(5.r), topRight: Radius.circular(5.r));

  static BorderRadius allBorderRadius = BorderRadius.all(Radius.circular(5.r));

  static BoxConstraints  inputFieldIconTablet = BoxConstraints(
    minWidth: 25.w,
    minHeight: 15.h,
  );
  static TextStyle inputFieldStyleTablet = TextStyle(fontSize: 10.sp);
  static TextStyle inputFieldErrorStyleTablet = TextStyle(fontSize: 10.sp);
  static TextStyle snackBarStyleTablet = TextStyle(fontSize: 13.sp);
  static TextStyle snackBarStyle = TextStyle(fontSize: 15.sp);
}
