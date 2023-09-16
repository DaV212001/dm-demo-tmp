class ItemType{
  final String name; //phone,laptop,jeans
  final List<String> variationFields;
  //["ram","size","color"]

  ItemType({required this.name, required this.variationFields});
}