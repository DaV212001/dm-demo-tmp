class Language {
  final String name;
  final String code;
  static late Language selectedLanguage = languages[0];
  Language(this.name, this.code);

  static List<Language> get languages => [
    Language('አማርኛ', 'am'),
    Language('Afan Oromoo', 'om'),
    Language('ትግርኛ', 'ti'),
    Language('Af Somali', 'so'),
    Language('English', 'en')
  ];
}