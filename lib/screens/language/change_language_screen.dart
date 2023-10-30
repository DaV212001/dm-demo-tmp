import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

  @override
  Widget build(BuildContext context) {
    selectedLanguage = Language.getSelectedLanguage(context);
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "change_language".tr(),
          hasMainIcons: false,
        ),
        body: Padding(
          padding: EdgeInsets.only(
              left: isTablet ? 40.w : 20.w,
              right: isTablet ? 40.w : 20.w,
              top: isTablet ? 30.h : 10.h),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (var language in Language.languages)
                  Container(
                    margin: EdgeInsets.all(5.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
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
                      contentPadding: EdgeInsets.symmetric(
                        vertical: isTablet ? 10.h : 5.h,
                        horizontal: isTablet ? 15.w : 10.w,
                      ),
                      title: Text(
                        language.name,
                        style: TextStyle(
                            fontSize: isTablet ? 14.sp : 17.sp,
                            color: language == selectedLanguage
                                ? theme.colorScheme.tertiary
                                : theme.unselectedWidgetColor),
                      ),
                      value: language,
                      groupValue: selectedLanguage,
                      onChanged: changeLanguage,
                    ),
                  ),
                SizedBox(
                  height: 20.h,
                ),
                Button(
                  text: 'continue'.tr(),
                  press: () {
                    Navigator.pop(context);
                  },
                )
              ]),
        ));
  }
}
