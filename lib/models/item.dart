
class Item {
  String name;
  String description;
  double price;
  double discountPrice;
  double rating;
  String thumbnailUrl;
  List<String> imagesUrl;

  Item(
      {required this.name,
      required this.description,
      required this.price,
      required this.discountPrice,
      required this.rating,
      required this.thumbnailUrl,
      required this.imagesUrl});
}
