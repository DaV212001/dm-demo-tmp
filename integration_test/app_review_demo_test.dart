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
    'App Store Review Demo Flow (Browse, Login, Cart to Checkout, Delete Account)',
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

      // 2. Profile tab -> Login with demo credentials (0944070484 / 12345678)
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

      final fields = find.byType(TextFormField);
      if (fields.evaluate().length >= 2) {
        await tester.enterText(fields.at(0), '0944070484');
        await pumpFor(tester, const Duration(milliseconds: 400));
        await tester.enterText(fields.at(1), '12345678');
        await pumpFor(tester, const Duration(milliseconds: 400));
        FocusManager.instance.primaryFocus?.unfocus();
        await pumpFor(tester, const Duration(milliseconds: 400));

        final submitLogin = find.widgetWithText(ElevatedButton, 'Login');
        if (submitLogin.evaluate().isNotEmpty) {
          await tester.tap(submitLogin.last, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 7));
        }
      }

      // 3. Home screen browsing, open product, and Add to Cart
      await pumpFor(tester, const Duration(seconds: 2));
      final scrollables = find.byType(Scrollable);
      if (scrollables.evaluate().isNotEmpty) {
        await tester.drag(scrollables.first, const Offset(0, -500));
        await pumpFor(tester, const Duration(seconds: 2));
        await tester.drag(scrollables.first, const Offset(0, -500));
        await pumpFor(tester, const Duration(seconds: 2));
      }

      final itemFinder = find.textContaining('Min order');
      debugPrint('[DEMO] itemFinder matches: ${itemFinder.evaluate().length}');
      if (itemFinder.evaluate().isNotEmpty) {
        await tester.ensureVisible(itemFinder.first);
        await pumpFor(tester, const Duration(seconds: 1));
        await tester.tap(itemFinder.first, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 4));

        final addToCartBtn = find.text('Add to cart');
        debugPrint('[DEMO] addToCartBtn matches: ${addToCartBtn.evaluate().length}');
        if (addToCartBtn.evaluate().isNotEmpty) {
          await tester.ensureVisible(addToCartBtn.first);
          await pumpFor(tester, const Duration(milliseconds: 500));
          await tester.tap(addToCartBtn.first, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 2));
        }

        // Go back to Home
        final backBtn = find.byIcon(Icons.arrow_back_ios);
        if (backBtn.evaluate().isNotEmpty) {
          await tester.tap(backBtn.first, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 2));
        } else {
          final backBtn2 = find.byIcon(Icons.arrow_back);
          if (backBtn2.evaluate().isNotEmpty) {
            await tester.tap(backBtn2.first, warnIfMissed: false);
            await pumpFor(tester, const Duration(seconds: 2));
          }
        }
      }

      // 4. Cart tab -> tap Checkout (stop at Checkout screen without placing order)
      final cartTab = find.text('Cart');
      if (cartTab.evaluate().isNotEmpty) {
        await tester.tap(cartTab.last, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 3));

        final checkoutBtn = find.text('Checkout');
        debugPrint('[DEMO] checkoutBtn matches: ${checkoutBtn.evaluate().length}');
        if (checkoutBtn.evaluate().isNotEmpty) {
          await tester.tap(checkoutBtn.last, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 4));

          // Navigate back from Checkout
          final backCheckout = find.byIcon(Icons.arrow_back_ios);
          if (backCheckout.evaluate().isNotEmpty) {
            await tester.tap(backCheckout.first, warnIfMissed: false);
            await pumpFor(tester, const Duration(seconds: 2));
          } else {
            final backCheckout2 = find.byIcon(Icons.arrow_back);
            if (backCheckout2.evaluate().isNotEmpty) {
              await tester.tap(backCheckout2.first, warnIfMissed: false);
              await pumpFor(tester, const Duration(seconds: 2));
            }
          }
        }
      }

      // 5. Profile tab -> scroll down -> Delete Account confirmation modal
      final profileAfter = find.text('Profile');
      if (profileAfter.evaluate().isNotEmpty) {
        await tester.tap(profileAfter.last, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 4));
      }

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

        final cancelBtn = find.text('Cancel');
        if (cancelBtn.evaluate().isNotEmpty) {
          await tester.tap(cancelBtn.first, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 1));
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
