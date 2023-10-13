import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/theme/model_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeSelector extends StatefulWidget {
  ThemeSelector({
    Key? key,
  }) : super(key: key);

  @override
  State<ThemeSelector> createState() => _ThemeSelectorState();
}

class _ThemeSelectorState extends State<ThemeSelector> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    List<String> themes = ["light_theme".tr(), "dark_theme".tr()];
    bool isDark = theme.brightness == Brightness.dark;
    String selectedTheme = isDark ? "dark_theme".tr() : "light_theme".tr();
    return Consumer<ModelTheme>(
        builder: (context, ModelTheme themeNotifier, child) {
      return Scaffold(
          appBar: MainAppBar(
            title: "change_theme".tr(),
            hasMainIcons: false,
          ),
          body: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  for (var thisTheme in themes)
                    Container(
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: thisTheme == selectedTheme
                                ? theme.colorScheme.inversePrimary
                                : theme.colorScheme.primary,
                            width: 2),
                      ),
                      child: RadioListTile<String>(
                        selected: true,
                        dense: true,
                        activeColor: theme.colorScheme.inversePrimary,
                        controlAffinity: ListTileControlAffinity.trailing,
                        title: Flex(
                          direction: Axis.horizontal,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    thisTheme,
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: theme.unselectedWidgetColor),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        value: thisTheme,
                        groupValue: selectedTheme,
                        onChanged: (value) {
                          selectedTheme = value!;
                          value == "dark_theme".tr()
                              ? themeNotifier.isDark = true
                              : themeNotifier.isDark = false;
                        },
                      ),
                    ),
                  SizedBox(height: 10,),
                  Button(
                    awaitResponse: false,
                    text: 'continue'.tr(),
                    press: () {
                      Navigator.pop(context);
                    },
                  )
                ]),
          ));
    });
  }
}
