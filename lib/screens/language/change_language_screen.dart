import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageSelector extends StatefulWidget {
  LanguageSelector({
    Key? key,
  }) : super(key: key);

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  late Language selectedLanguage;

  void changeLanguage(Language? language) {
    if (language == null) {
      return;
    }
    setState(() {
      selectedLanguage = language;
      Language.selectedLanguage = language;
      context.setLocale(language.code);
    });
  }

  void popAndRefreshApp() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
          builder: (context) => const MainLayoutScreen(
                selectedIndex: 3,
              )),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    selectedLanguage = Language.getSelectedLanguage(context);
    ThemeData theme = Theme.of(context);
    return WillPopScope(
      onWillPop: () async {
        popAndRefreshApp();
        return false;
      },
      child: Scaffold(
          appBar: MainAppBar(
            title: "change_language".tr(),
            hasMainIcons: false,
            specialBackButton: () {
              popAndRefreshApp();
            },
          ),
          body: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  for (var language in Language.languages)
                    Container(
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: language == selectedLanguage
                                ? theme.colorScheme.inversePrimary
                                : theme.colorScheme.primary,
                            width: 2),
                      ),
                      child: RadioListTile<Language>(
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
                                    language.name,
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: theme.unselectedWidgetColor),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        value: language,
                        groupValue: selectedLanguage,
                        onChanged: changeLanguage,
                      ),
                    ),
                  SizedBox(height: 10,),
                  Button(text: 'continue'.tr(), press: () {
                    popAndRefreshApp();
                  },)
                ]),
          )),
    );
  }
}
