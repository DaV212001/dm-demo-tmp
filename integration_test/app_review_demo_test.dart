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

      // 3. Switch to Home tab, browse, open product, and Add to Cart
      final homeTab = find.text('Home');
      if (homeTab.evaluate().isNotEmpty) {
        await tester.tap(homeTab.last, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 3));
      }

      final scrollables = find.byType(Scrollable).hitTestable();
      if (scrollables.evaluate().isNotEmpty) {
        await tester.drag(scrollables.first, const Offset(0, -500));
        await pumpFor(tester, const Duration(seconds: 2));
        await tester.drag(scrollables.first, const Offset(0, -500));
        await pumpFor(tester, const Duration(seconds: 2));
      }

      // Tap "Add to cart" on an ItemCard to open ItemScreen
      final cardAddBtn = find.widgetWithText(ElevatedButton, 'Add to cart').hitTestable();
      debugPrint('[DEMO] cardAddBtn hitTestable matches: ${cardAddBtn.evaluate().length}');
      if (cardAddBtn.evaluate().isNotEmpty) {
        await tester.ensureVisible(cardAddBtn.first);
        await pumpFor(tester, const Duration(seconds: 1));
        await tester.tap(cardAddBtn.first, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 4));

        // On ItemScreen, tap "Add to cart" in BottomCostBar
        final addToCartBtn = find.text('Add to cart').hitTestable();
        debugPrint('[DEMO] itemScreen addToCartBtn hitTestable matches: ${addToCartBtn.evaluate().length}');
        if (addToCartBtn.evaluate().isNotEmpty) {
          await tester.tap(addToCartBtn.last, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 2));
        }

        // Go back to Home using Navigator.pop on ItemScreen
        final navState = tester.state<NavigatorState>(find.byType(Navigator).last);
        if (navState.canPop()) {
          navState.pop();
          await pumpFor(tester, const Duration(seconds: 2));
        }
      }

      // 4. Cart tab -> tap Checkout (stop at Checkout screen without placing order)
      final cartTab = find.text('Cart');
      if (cartTab.evaluate().isNotEmpty) {
        await tester.tap(cartTab.last, warnIfMissed: false);
        await pumpFor(tester, const Duration(seconds: 3));

        final checkoutBtn = find.text('Checkout').hitTestable();
        debugPrint('[DEMO] checkoutBtn hitTestable matches: ${checkoutBtn.evaluate().length}');
        if (checkoutBtn.evaluate().isNotEmpty) {
          await tester.tap(checkoutBtn.last, warnIfMissed: false);
          await pumpFor(tester, const Duration(seconds: 4));

          // Navigate back from Checkout
          final navCheckout = tester.state<NavigatorState>(find.byType(Navigator).last);
          if (navCheckout.canPop()) {
            navCheckout.pop();
            await pumpFor(tester, const Duration(seconds: 2));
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
    timeout: const Timeout(Duration(minutes: 4)),
  );
}
