import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:e_commerce/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('App Store Review Demo Flow', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    app.main();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // Step through onboarding SplashScreen if shown
    final forwardIcon = find.byIcon(Icons.arrow_forward_ios);
    for (int i = 0; i < 2; i++) {
      if (forwardIcon.evaluate().isNotEmpty) {
        await tester.tap(forwardIcon.first);
        await tester.pumpAndSettle(const Duration(milliseconds: 600));
        await Future.delayed(const Duration(milliseconds: 800));
      }
    }

    // Tap "Shop" button on last splash page
    final shopText = find.textContaining('Shop', findRichText: true);
    if (shopText.evaluate().isNotEmpty) {
      await tester.tap(shopText.first);
      await tester.pumpAndSettle(const Duration(seconds: 1));
    }

    // Home screen: wait for API data and scroll smoothly
    await Future.delayed(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 1));

    final scrollables = find.byType(Scrollable);
    if (scrollables.evaluate().isNotEmpty) {
      await tester.drag(scrollables.first, const Offset(0, -350));
      await tester.pump(const Duration(seconds: 1));
      await Future.delayed(const Duration(seconds: 2));

      await tester.drag(scrollables.first, const Offset(0, -350));
      await tester.pump(const Duration(seconds: 1));
      await Future.delayed(const Duration(seconds: 2));
    }

    // Switch to Category tab
    for (final label in ['Category', 'Categories']) {
      final tab = find.text(label);
      if (tab.evaluate().isNotEmpty) {
        await tester.tap(tab.first);
        await tester.pump(const Duration(seconds: 1));
        await Future.delayed(const Duration(seconds: 3));
        break;
      }
    }

    // Switch to Cart tab
    final cartTab = find.text('Cart');
    if (cartTab.evaluate().isNotEmpty) {
      await tester.tap(cartTab.first);
      await tester.pump(const Duration(seconds: 1));
      await Future.delayed(const Duration(seconds: 2));
    }

    // Switch to Profile tab
    final profileTab = find.text('Profile');
    if (profileTab.evaluate().isNotEmpty) {
      await tester.tap(profileTab.first);
      await tester.pump(const Duration(seconds: 1));
      await Future.delayed(const Duration(seconds: 3));
    }
  });
}
