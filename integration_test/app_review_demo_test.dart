import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:e_commerce/main.dart' as app;

Future<void> pumpFor(WidgetTester tester, Duration duration) async {
  final steps = duration.inMilliseconds ~/ 100;
  for (int i = 0; i < steps; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'App Store Review Demo Flow',
    (WidgetTester tester) async {
      app.main();
      await pumpFor(tester, const Duration(seconds: 5));

      // Step through onboarding SplashScreen if shown
      final forwardIcon = find.byIcon(Icons.arrow_forward_ios);
      for (int i = 0; i < 2; i++) {
        if (forwardIcon.evaluate().isNotEmpty) {
          await tester.tap(forwardIcon.first);
          await pumpFor(tester, const Duration(seconds: 2));
        }
      }

      // Tap "Shop" button on last splash page
      final shopText = find.textContaining('Shop', findRichText: true);
      if (shopText.evaluate().isNotEmpty) {
        await tester.tap(shopText.first);
        await pumpFor(tester, const Duration(seconds: 2));
      }

      // Home screen: wait for API data and scroll smoothly
      await pumpFor(tester, const Duration(seconds: 4));

      final scrollables = find.byType(Scrollable);
      if (scrollables.evaluate().isNotEmpty) {
        await tester.drag(scrollables.first, const Offset(0, -350));
        await pumpFor(tester, const Duration(seconds: 3));

        await tester.drag(scrollables.first, const Offset(0, -350));
        await pumpFor(tester, const Duration(seconds: 3));
      }

      // Switch to Category tab
      for (final label in ['Category', 'Categories']) {
        final tab = find.text(label);
        if (tab.evaluate().isNotEmpty) {
          await tester.tap(tab.first);
          await pumpFor(tester, const Duration(seconds: 3));
          break;
        }
      }

      // Switch to Cart tab
      final cartTab = find.text('Cart');
      if (cartTab.evaluate().isNotEmpty) {
        await tester.tap(cartTab.first);
        await pumpFor(tester, const Duration(seconds: 3));
      }

      // Switch to Profile tab
      final profileTab = find.text('Profile');
      if (profileTab.evaluate().isNotEmpty) {
        await tester.tap(profileTab.first);
        await pumpFor(tester, const Duration(seconds: 3));
      }
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
