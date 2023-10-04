import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Language {
  final String name;
  final Locale code;

  Language(this.name, this.code);

  static List<Language> languages = [
        Language('አማርኛ', Locale('am')),
        Language('Afan Oromoo', Locale('en', 'GB')),
        Language('ትግርኛ', Locale('en', 'AU')),
        Language('Af Somali', Locale('en', 'CA')),
        Language('English', Locale('en'))
      ];

  static Language getSelectedLanguage(BuildContext context) {
    final Locale currentLocale = context.locale;
    final Language lang  = languages.firstWhere((language) => language.code == currentLocale,
        orElse: () => languages.first);
    print(lang.name);
    print("+++++++++++++++++++++++");
    return lang;
  }



}
