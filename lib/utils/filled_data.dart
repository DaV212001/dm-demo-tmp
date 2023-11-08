import 'package:e_commerce/models/extra.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/models/user.dart';

class FilledData {
  //Later remove all filled data
  static String image =
      "https://images.unsplash.com/photo-1695653422259-8a74ffe90401?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxlZGl0b3JpYWwtZmVlZHwxfHx8ZW58MHx8fHx8&auto=format&fit=crop&w=500&q=60";
  static String imageCategory =
  "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png";
  static List<String> images = [
    "https://images.unsplash.com/photo-1695653422259-8a74ffe90401?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxlZGl0b3JpYWwtZmVlZHwxfHx8ZW58MHx8fHx8&auto=format&fit=crop&w=500&q=60",
    "https://images.unsplash.com/photo-1695681675989-7b03f0dfffd8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHw0fHx8ZW58MHx8fHx8&auto=format&fit=crop&w=500&q=60"
  ];

  static String description = "Product Description";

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

  static String tokenWithOrders =
      "24|9yEuc0allJCaq8HakdBu8mI0YHZdnArn55Ehb2G29e74bab2";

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
}
