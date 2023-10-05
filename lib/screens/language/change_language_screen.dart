import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';
import 'package:e_commerce/models/language.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../components/main_app_bar.dart';
import '../../utils/app_colors.dart';

class LanguageSelector extends StatefulWidget {
  LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  late Language radioValue;

  void pickLanguage(Language language) {
    setState(() {
      radioValue = language;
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
          (route) =>
      false,
    );
  }

  @override
  Widget build(BuildContext context) {
    radioValue = Language.getSelectedLanguage(context);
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
        body: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.only(left: 40, right: 40),
            child: CustomRadioButton(
                elevation: 0,
                absoluteZeroSpacing: true,
                horizontal: true,
                unSelectedColor: Theme.of(context).canvasColor,
                buttonLables: const [
                  'አማርኛ',
                  'Afan Oromoo',
                  'ትግርኛ',
                  'Af Somali',
                  'English'
                ],
                buttonValues: Language.languages,
                buttonTextStyle: const ButtonTextStyle(
                    selectedColor: Colors.white,
                    unSelectedColor: Colors.black,
                    textStyle: TextStyle(fontSize: 16)),
                radioButtonValue: pickLanguage,
                selectedColor: AppColors.primary,
                defaultSelected: radioValue),
          ),
        ]),
      ),
    );
  }
}
