import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:e_commerce/screens/splash_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/locale_deligates/_OmMaterialLocalizationsDelegate.dart';
import 'package:e_commerce/utils/locale_deligates/_SoMaterialLocalizationsDelegate.dart';
import 'package:e_commerce/utils/locale_deligates/_TiMaterialLocalizationsDelegate.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  //this changes the status bar color
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppColors.primary,
  ));
  WidgetsFlutterBinding.ensureInitialized();
  await FastCachedImageConfig.init(clearCacheAfter: const Duration(days: 15));
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
        supportedLocales: [
          Locale('ti'),
          Locale('en'),
          Locale('am'),
          Locale('om'),
          Locale('so')
        ],
        path: 'assets/translations',
        fallbackLocale: Locale('en'),
        child: DigitalMerkato()),
  );
}

class DigitalMerkato extends StatefulWidget {
  @override
  State<DigitalMerkato> createState() => _DigitalMerkatoState();
}

class _DigitalMerkatoState extends State<DigitalMerkato> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          ...context.localizationDelegates,
          OmMaterialLocalizations.delegate,
          TiMaterialLocalizations.delegate,
          SoMaterialLocalizations.delegate,
        ],
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/main': (context) => const MainLayoutScreen()
        });
  }
}
