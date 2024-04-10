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

class PostLoginUserScreen extends StatefulWidget {
  PostLoginUserScreen({super.key});

  @override
  State<PostLoginUserScreen> createState() => _PostLoginUserScreenState();
}

class _PostLoginUserScreenState extends State<PostLoginUserScreen> {
  bool awaitResponse = false;
  Future? _future;

  Future<dynamic> fetchData() async {
    print("Fetching user data");
    try {
      UpdateManager um = UpdateManager();
      um.showUpdateDialog(context);
      final userService = UserService();
      final userData = await userService.fetchLoggedInUser();
      final LegalDocumentsService footerService = LegalDocumentsService();
      final FooterData footerData = await footerService.getFooterData();
      return [userData, footerData];
    } catch (error) {
      print('Error: $error');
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
          UserScreenFooter(footerData: footerData)
        ]));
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
