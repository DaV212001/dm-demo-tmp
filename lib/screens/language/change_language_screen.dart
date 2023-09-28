import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../components/main_app_bar.dart';
import '../../utils/app_colors.dart';

class LanguageSelector extends StatefulWidget {
  late final Function(String) onLanguageChanged;
  final String currentLanguage;
  LanguageSelector({super.key, required this.onLanguageChanged, required this.currentLanguage});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  String? selectedLanguage;


  String radioValue = '';
  @override
  void initState() {
    super.initState();
    radioValue = widget.currentLanguage;
  }
  radioFunction(value) {
    setState(() {
      radioValue = value;
      widget.onLanguageChanged(value);
      print('value = ${value}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(
        title: "Change Language",
        hasMainIcons: false,
      ),
      body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 40,
                right: 40
              ),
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
                buttonValues: const [
                  'አማርኛ',
                  'Afan Oromoo',
                  'ትግርኛ',
                  'Af Somali',
                  'English'
                ],
                buttonTextStyle: const ButtonTextStyle(
                    selectedColor: Colors.white,
                    unSelectedColor: Colors.black,
                    textStyle: TextStyle(fontSize: 16)),
                radioButtonValue: radioFunction,
                selectedColor: AppColors.primary,
                defaultSelected: radioValue
              ),
            ),
          ]
      ),
    );
  }
}



