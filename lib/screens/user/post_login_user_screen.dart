import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/svg_icon.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/user/pre_login_user_screen.dart';
import 'package:e_commerce/screens/user/sections/route_list.dart';
import 'package:e_commerce/screens/user/sections/user_screen_header.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/model_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostLoginUserScreen extends StatefulWidget {
  PostLoginUserScreen({super.key});

  @override
  State<PostLoginUserScreen> createState() => _PostLoginUserScreenState();
}

class _PostLoginUserScreenState extends State<PostLoginUserScreen> {
  // // *****************  This code will be executed when the real api is done do not delete it*****************
//   void getData() async{
//     var res = await http.get(Uri.parse("https://reqres.in/api/users/2/") );
//     var r = json.decode(res.body);
//     setState(() {
//       user = User.fromJson(r);
//       circular = false;
//     });
//     print(r);
// }   // *****************  This code will be executed when the real api is done do not delete it*****************
//TODO: THIS DATA SHOULD BE FETCHED IN USER SERVICE

  late Future<User> user;

  Future<User> fetchUser() async {
    try {
      final userData = await UserService.fetchLoggedInUser();
      return userData;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  initState() {
    super.initState();
    user = fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ModelTheme>(
        builder: (context, ModelTheme themeNotifier, child) {
          return Scaffold(
              body: FutureBuilder<User>(
                future: user,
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
                              user = fetchUser();
                            });
                          },
                        ));
                  }
                  return buildUserScreen(
                      snapshot.data!, context, themeNotifier);
                },
              ));
        });
  }

  Widget buildUserScreen(User user, BuildContext context,
      ModelTheme themeNotifier) {
    return Center(
        child: ListView(scrollDirection: Axis.vertical, children: [
          buildAppBar(context, themeNotifier),
          UserScreenHeader(
            user: user,
          ),
          RouteList(user: user),
          Padding(
            padding: const EdgeInsets.only(left: 12.0, right: 12.0, bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Button(
                  press: () async {
                    UserService.logout();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PreLoginUserScreen()),
                    );
                  },
                  text: 'logout'.tr(),
                )
              ],
            ),
          )
        ]));
  }

  Widget buildAppBar(BuildContext context, ModelTheme themeNotifier) {
    ThemeData theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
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
              size: 140,
            ),
          ),
        )
      ],
    );
  }
}
