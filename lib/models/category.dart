class Category{
  String name;
  String image;
  List<String> subcategories; //Later: change to List<Subcategories> type

  Category({required this.name, required this.subcategories, required this.image});
}