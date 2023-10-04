import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';
import 'package:flutter/material.dart';

import '../../components/main_app_bar.dart';
import '../../models/language.dart';
import '../../utils/app_colors.dart';

class LanguageSelector extends StatefulWidget {
  late final Function(Language) onLanguageChanged;
  final Language currentLanguage;
  final String? selectedLanguageCode;

  LanguageSelector({
    Key? key,
    required this.onLanguageChanged,
    required this.currentLanguage,
    this.selectedLanguageCode,
  }) : super(key: key);

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  String? selectedLanguage = '';

  String radioValue = '';
  Language? _languageValue;
  @override
  void initState() {
    super.initState();
    // _languageValue = widget.currentLanguage;
      _languageValue = languages
          .firstWhere((lang) => lang.code == widget.selectedLanguageCode);

  }

  radioFunction(value) {
    setState(() {
      _languageValue = value;
      widget.onLanguageChanged(value);
      print('value = ${value.name}');
    });
  }
  List<Language> languages = [
    Language('አማርኛ', 'am'),
    Language('Afan Oromoo', 'om'),
    Language('ትግርኛ', 'ti'),
    Language('Af Somali', 'so'),
    Language('English', 'en')
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(
            title: "Change Language",
            hasMainIcons: false,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 40,right: 40, top: 30),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text("Hello Mr FirstName",style: TextStyle(color: AppColors.primary, fontSize: 20)),
              ),
              SizedBox(height: 5),
              for (var language in languages)
             Container(
               margin: EdgeInsets.all(5),
               decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(12),
                 border: Border.all(color: AppColors.primary,width: 2),
               ),
               child: RadioListTile<Language>(
                          selected: true,
                          toggleable: true,
                          dense: true,
                          activeColor: AppColors.primary,
                          controlAffinity: ListTileControlAffinity.trailing,
                          title: Flex(
                            direction: Axis.horizontal,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(language.name, style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.black
                                    ),)
                                  ],
                                ),
                              )
                            ],
                          ),
                          value: language,
                          groupValue: _languageValue,
                          onChanged: radioFunction,
                        ),
             ),


            ]
        ),
      )
    );
  }
}
// return Scaffold(
// appBar: const MainAppBar(
// title: "Change Language",
// hasMainIcons: false,
// ),
// body: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
// Center(
// child: Text("Hello Mr Name"),
// ),
// Padding(
// padding: const EdgeInsets.only(left: 40, right: 40),
// child: CustomRadioButton(
// elevation: 4,
// absoluteZeroSpacing: true,
// horizontal: true,
// unSelectedColor: Theme.of(context).canvasColor,
// buttonLables: const [
// 'አማርኛ',
// 'Afan Oromoo',
// 'ትግርኛ',
// 'Af Somali',
// 'English'
// ],
// buttonValues: const [
// 'አማርኛ',
// 'Afan Oromoo',
// 'ትግርኛ',
// 'Af Somali',
// 'English'
// ],
// buttonTextStyle: const ButtonTextStyle(
//
// selectedColor: Colors.white,
// unSelectedColor: Colors.black,
// textStyle: TextStyle(fontSize: 16),
//
// ),
// margin: EdgeInsets.symmetric(vertical: 5),
//
// radioButtonValue: radioFunction,
// selectedColor: AppColors.primary,
// defaultSelected: radioValue),
// ),
// ]),
// );