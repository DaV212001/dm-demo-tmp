import 'dart:io';

import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/svg_icon.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/footer_data.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/user/pre_login_user_screen.dart';
import 'package:e_commerce/screens/user/sections/route_list.dart';
import 'package:e_commerce/screens/user/sections/user_screen_footer.dart';
import 'package:e_commerce/screens/user/sections/user_screen_header.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/services/legal_documents_services.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/model_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:e_commerce/utils/update_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PostLoginUserScreen extends StatefulWidget {
  PostLoginUserScreen({super.key});

  @override
  State<PostLoginUserScreen> createState() => _PostLoginUserScreenState();
}

class _PostLoginUserScreenState extends State<PostLoginUserScreen> {
  bool awaitResponse = false;
  Future? _future;

  Future<dynamic> fetchData() async {
    try {
      UpdateManager um = UpdateManager();
      um.showUpdateDialog(context);
      final userService = UserService();
      final userData = await userService.fetchLoggedInUser();
      final LegalDocumentsService footerService = LegalDocumentsService();
      final FooterData footerData = await footerService.getFooterData();
      return [userData, footerData];
    } catch (error) {
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
    _future = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ModelTheme>(
        builder: (context, ModelTheme themeNotifier, child) {
          return Scaffold(
              body: FutureBuilder(
                  future: _future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Loading();
                    }
                    if (snapshot.hasError) {
                      return Center(
                          child: ErrorCard(
                            errorType: snapshot.error.toString(),
                            refresh: () {
                              setState(() {
                                _future = fetchData();
                              });
                            },
                          ));
                    }
                    return buildUserScreen(snapshot.data[0]! as User,
                        snapshot.data[1]! as FooterData, context, themeNotifier);
                  }));
        });
  }

  Widget buildUserScreen(User user, FooterData footerData, BuildContext context,
      ModelTheme themeNotifier) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Center(
        child: ListView(scrollDirection: Axis.vertical, children: [
          buildAppBar(context, themeNotifier),
          UserScreenHeader(
            user: user,
          ),
          RouteList(
            user: user,
            refresh: () {
              setState(() {
                _future = fetchData();
              });
            },
          ),
          SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.only(
                left: isTablet ? 100.w : 12.w,
                right: isTablet ? 100.w : 12.w,
                bottom: 10.h),
            height: 50.h,
            child: Button(
              awaitResponse: awaitResponse,
              press: () async {
                setState(() {
                  awaitResponse = true;
                });
                AuthService.logout();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => PreLoginUserScreen()),
                );
              },
              text: 'logout'.tr(),
            ),
          ),
          if (Platform.isIOS)
            Container(
              padding: EdgeInsets.only(
                  left: isTablet ? 100.w : 12.w,
                  right: isTablet ? 100.w : 12.w,
                  bottom: 10.h),
              height: 50.h,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _requestAccountDeletion(context),
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                label: const Text(
                  'Delete Account',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          UserScreenFooter(footerData: footerData)
        ]));
  }

  Future<void> _requestAccountDeletion(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 24),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Delete Account',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: const Text(
          'Submit an account deletion request? This will permanently delete your profile, order history, and account data. This action cannot be undone once processed.',
          style: TextStyle(height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete Account'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('delete_account_pending', true);
      } catch (_) {}

      await AuthService.logout();
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              'Your account deletion request is pending and will be processed.'),
          backgroundColor: Colors.redAccent,
          duration: Duration(seconds: 5),
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const PreLoginUserScreen()),
      );
    }
  }

  Widget buildAppBar(BuildContext context, ModelTheme themeNotifier) {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Align(
        alignment: Alignment.centerRight,
        child: IconButton(
          onPressed: () {
            theme.brightness == Brightness.light
                ? themeNotifier.isDark = true
                : themeNotifier.isDark = false;
          },
          icon: SvgIcon(
            image: theme.brightness == Brightness.dark
                ? Assets.iconsLight
                : Assets.iconsDark,
            color: theme.colorScheme.primary,
            size: isTablet ? 50.sp :35.sp,
          ),
        ),
      ),
    );
  }
}
