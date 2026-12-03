import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:e_commerce/main.dart' as app;

Future<void> pumpFor(WidgetTester tester, Duration duration) async {
  final steps = duration.inMilliseconds ~/ 100;
  for (int i = 0; i < steps; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    await Future.delayed(const Duration(milliseconds: 100));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'App Store Review Demo Flow (Browse, Login, Delete Account)',
    (WidgetTester tester) async {
      app.main();
      await pumpFor(tester, const Duration(seconds: 4));

      // 1. Step through onboarding SplashScreen if shown
      final forwardIcon = find.byIcon(Icons.arrow_forward_ios);
      for (int i = 0; i < 2; i++) {
        if (forwardIcon.evaluate().isNotEmpty) {
          await tester.tap(forwardIcon.first);
          await pumpFor(tester, const Duration(seconds: 1));
        }
      }

      final shopText = find.textContaining('Shop', findRichText: true);
      if (shopText.evaluate().isNotEmpty) {
        await tester.tap(shopText.first);
        await pumpFor(tester, const Duration(seconds: 2));
      }

      // 2. Home screen browsing & scroll
      await pumpFor(tester, const Duration(seconds: 3));
      final scrollables = find.byType(Scrollable);
      if (scrollables.evaluate().isNotEmpty) {
        await tester.drag(scrollables.first, const Offset(0, -350));
        await pumpFor(tester, const Duration(seconds: 2));
      }

      // 3. Category & Cart tabs
      for (final label in ['Category', 'Categories']) {
        final tab = find.text(label);
        if (tab.evaluate().isNotEmpty) {
          await tester.tap(tab.first);
          await pumpFor(tester, const Duration(seconds: 2));
          break;
        }
      }

      final cartTab = find.text('Cart');
      if (cartTab.evaluate().isNotEmpty) {
        await tester.tap(cartTab.first);
        await pumpFor(tester, const Duration(seconds: 2));
      }

      // 4. Profile tab -> Login screen
      final profileTab = find.text('Profile');
      if (profileTab.evaluate().isNotEmpty) {
        await tester.tap(profileTab.first);
        await pumpFor(tester, const Duration(seconds: 2));
      }

      final loginBtn = find.text('Login');
      if (loginBtn.evaluate().isNotEmpty) {
        await tester.tap(loginBtn.first);
        await pumpFor(tester, const Duration(seconds: 2));
      }

      // 5. Enter demo credentials: 0944070484 / 12345678
      final fields = find.byType(TextFormField);
      if (fields.evaluate().length >= 2) {
        await tester.enterText(fields.at(0), '0944070484');
        await pumpFor(tester, const Duration(milliseconds: 500));
        await tester.enterText(fields.at(1), '12345678');
        await pumpFor(tester, const Duration(milliseconds: 500));
        FocusManager.instance.primaryFocus?.unfocus();
        await pumpFor(tester, const Duration(milliseconds: 500));

        final submitLogin = find.widgetWithText(ElevatedButton, 'Login');
        debugPrint('[DEMO] submitLogin matches: ${submitLogin.evaluate().length}');
        if (submitLogin.evaluate().isNotEmpty) {
          await tester.tap(submitLogin.last, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 8));
        }
      }

      // 6. Navigate to Profile tab (now authenticated PostLoginUserScreen)
      final profileAfter = find.text('Profile');
      debugPrint('[DEMO] profileAfter matches: ${profileAfter.evaluate().length}');
      if (profileAfter.evaluate().isNotEmpty) {
        await tester.tap(profileAfter.last, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 4));
      }

      // 7. Scroll down to reveal iOS-gated Delete Account button
      final postScrolls = find.byType(Scrollable);
      if (postScrolls.evaluate().isNotEmpty) {
        await tester.drag(postScrolls.last, const Offset(0, -400));
        await pumpFor(tester, const Duration(seconds: 2));
      }

      final deleteBtn = find.text('Delete Account');
      debugPrint('[DEMO] deleteBtn matches: ${deleteBtn.evaluate().length}');
      if (deleteBtn.evaluate().isNotEmpty) {
        await tester.tap(deleteBtn.first, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 4));

        // Dismiss modal so demo account stays active
        final cancelBtn = find.text('Cancel');
        if (cancelBtn.evaluate().isNotEmpty) {
          await tester.tap(cancelBtn.first, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 1));
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
