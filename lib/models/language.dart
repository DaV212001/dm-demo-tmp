class Language {
  final String name;
  final String code;
  static late String selectedLanguage = "Amharic";
  Language(this.name, this.code);

  static List<Language> get languages => [
    Language('Amharic', 'am'),
    Language('English', 'en'),
    Language('Spanish', 'es'),
    Language('French', 'fr'),
    Language('German', 'de'),
  ];
}