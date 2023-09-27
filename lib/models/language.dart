class Language {
  final String name;
  final String code;
  static late String selectedLanguage = "አማርኛ";
  Language(this.name, this.code);

  static List<Language> get languages => [
    Language('አማርኛ', 'am'),
    Language('Afan Oromoo', 'or'),
    Language('ትግርኛ', 'tr'),
    Language('Af Somali', 'sm'),
    Language('English', 'en')
  ];
}