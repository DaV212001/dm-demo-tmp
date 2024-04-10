import 'dart:io';
import 'package:e_commerce/screens/verify_paymnet/verify_payment_screen.dart';
import 'package:e_commerce/services/firebase_service.dart';
import 'package:e_commerce/utils/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:e_commerce/screens/splash/splash_screen.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/theme/model_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter_android/google_maps_flutter_android.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:e_commerce/screens/notification/notification_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  //this changes the status bar color
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppTheme.denim,
  ));
  WidgetsFlutterBinding.ensureInitialized();
  await FastCachedImageConfig.init(clearCacheAfter: const Duration(days: 15));
  await EasyLocalization.ensureInitialized();
  // await GoogleMapsFlutterAndroid().initializeWithRenderer(
  //     AndroidMapRenderer.latest); //map crashes with out this
  //this code prevents hot reload. todo uncomment when done debuging

  if (Platform.isAndroid) {
    await AndroidInAppWebViewController.setWebContentsDebuggingEnabled(true);

    var swAvailable = await AndroidWebViewFeature.isFeatureSupported(
        AndroidWebViewFeature.SERVICE_WORKER_BASIC_USAGE);
    var swInterceptAvailable = await AndroidWebViewFeature.isFeatureSupported(
        AndroidWebViewFeature.SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST);

    if (swAvailable && swInterceptAvailable) {
      AndroidServiceWorkerController serviceWorkerController =
          AndroidServiceWorkerController.instance();

      await serviceWorkerController
          .setServiceWorkerClient(AndroidServiceWorkerClient(
        shouldInterceptRequest: (request) async {
          print(request);
          return null;
        },
      ));
    }
  }

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseService().initNotification();
  runApp(
    // DevicePreview(
    //   enabled: !kReleaseMode,
    //   builder: (context) =>
    EasyLocalization(
        supportedLocales: [
          // needed to use these locales because om,ti and, sm where not supported
          Locale('en'),
          Locale('en', 'AU'),
          Locale('en', 'CA'),
          Locale('am'),
          Locale('en', 'GB')
        ],
        path: 'assets/locale',
        fallbackLocale: Locale('en'),
        child: DigitalMerkato()),
    // ),
  );
}

class DigitalMerkato extends StatefulWidget {
  @override
  State<DigitalMerkato> createState() => _DigitalMerkatoState();
}

class _DigitalMerkatoState extends State<DigitalMerkato> {
  bool isFirstTimeUser = true;

  @override
  void initState() {
    // TODO: implement initState
    _checkFirstTimeUser();
    super.initState();
  }

  Future<void> _checkFirstTimeUser() async {
    print("Checking First TimeUser");
    await FirebaseService().checkTokenRegistration(false);
    final prefs = await SharedPreferences.getInstance();
    final hasLaunchedBefore =
        prefs.getBool('hasLaunchedDigitalMerkatoBefore') ?? false;
   if (hasLaunchedBefore) {
      setState(() {
        isFirstTimeUser = false;
      });
    } else {
      await prefs.setBool('hasLaunchedDigitalMerkatoBefore', true);
    }
  }

  @override
  Widget build(BuildContext context) {
    Language.selectedLanguage = Language.getSelectedLanguage(context);
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ModelTheme())],
      child: Consumer<ModelTheme>(
          builder: (context, ModelTheme themeNotifier, child) {
        // themeNotifier.isDark = true; // using to check dark theme

        Widget homeScreen;
        print("First Time User status $isFirstTimeUser");
        if (isFirstTimeUser) {
          print("To SplashScreen $isFirstTimeUser");
          homeScreen = SplashScreen();
        } else {
          print("To SignupScreen $isFirstTimeUser");
          homeScreen = VerifyPaymentScreen(referenceNumber: "Laravel_123434");
        }
        return ScreenUtilInit(
          designSize: const Size(412, 883), //Never change this value
          child: MaterialApp(
              localizationsDelegates: [
                GlobalMaterialLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                ...context.localizationDelegates,
              ],
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              themeMode:
                  themeNotifier.isDark ? ThemeMode.dark : ThemeMode.light,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              initialRoute: '/',
              routes: {
                '/': (context) => homeScreen,
                '/main': (context) => const MainLayoutScreen(),
                '/notification': (context) => const NotificationScreen(),
              }),
        );
      }),
    );
  }
}
