import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/models/user.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';

class FilledData {
  //Later remove all filled data


  static String description = "Product Description";
  static String logo = 'assets/images/logo2.png';

  static List<Extra> extras = [
    Extra(
      title: "Specifications",
      description: "Brand, Express Delivery, Model",
      body: """
                - Size : 
                - Brand : 
                - Colors:""",
    ),
    Extra(
      title: "Delivery Option",
      description: "Paid Delivery for BR25",
      body: "",
    ),
    Extra(
      title: "Services",
      description: "Warranty Available and 7-day returns",
      body: "",
    ),
    Extra(
      title: "Payment Option",
      description: "Credit Card, Mobile Money, Loans, Cash",
      body: "",
    ),
  ];

  static String date = "2023-09-29T16:53:08.000000Z";

  static int quantity = 3;

  static int review = 3;

  static int noOfReview = 3;

  static int price = 1113;

  static List<Review> reviews = [
    Review(
      id: 1,
      rating: 5,
      title: "Great Product!",
      body: "I'm really happy with this purchase. It exceeded my expectations.",
      user: User(firstName: "Nhatty", lastName: "Solomon"),
      time: DateTime.parse("2023-09-28T12:02:14.000000Z"),
    ),
    Review(
      id: 2,
      rating: 2,
      title: "Not Satisfied",
      body:
          "The product didn't meet my expectations. I'm not happy with the performance.",
      time: DateTime.parse("2023-09-28T12:02:14.000000Z"),
      user: User(firstName: "Natnael", lastName: "Solomon"),
    ),
    Review(
      id: 3,
      rating: 5,
      title: "Looks Amazing",
      body: "I love the design and performance. It's a great product!",
      time: DateTime.parse("2023-09-29T16:53:08.000000Z"),
      user: User(firstName: "Mohammed", lastName: "Ibrahim"),
    ),
  ];

  static String reviewBody =
      "I love the design and performance. It's a great product!";

  static String orderName = "Laptop";

  static int minOrder = 1;

  static String minVersion = "1.0.0";

  static double price2 = 1000;
  static double rating = 3;

  static Map<String, dynamic> footerData = {
    "copy_right_text": "Copyright © Digital Merkato",
    "social_media_links": {
      "facebook": "https://www.digitalmerkato.co/",
      "youtube": "https://www.digitalmerkato.co/",
      "instagram": "https://www.digitalmerkato.co/",
      "tiktok": "https://www.digitalmerkato.co/",
      "telegram": "https://www.digitalmerkato.co/",
      "twitter": "https://www.digitalmerkato.co/",
      "linkedin": "https://www.digitalmerkato.co/"
    }
  };

  static List<Address> addresses = [
    Address(
      type: Address.TEXT_ADDRESS,
      id: 1,
      country: "United States",
      city: "New York",
      region: "Manhattan",
      specificAddress: "1234 Elm Street",
    ),
    Address(
      type: Address.TEXT_ADDRESS,
      id: 2,
      country: "United States",
      city: "Los Angeles",
      region: "Downtown",
      specificAddress: "Apt 567",
    ),
    Address(
      type: Address.MAP_LOCATION,
      id: 3,
      specificAddress: "Home",
      latLng: LatLng(8.974355921580651, 38.724621310830116),
    ),
    Address(
      type: Address.MAP_LOCATION,
      id: 4,
      specificAddress: "Work",
      latLng: LatLng(8.988363885405334, 38.72336603701115),
    ),
    Address(
      type: Address.MAP_LOCATION,
      id: 5,
      specificAddress: "School",
      latLng: LatLng(8.952035583445387, 38.71237266808748),
    ),
  ];
  static int addressType = 1;
}
