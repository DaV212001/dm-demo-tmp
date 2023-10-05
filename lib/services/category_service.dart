import 'dart:convert';

import 'package:e_commerce/models/category.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;


class CategoryService {
  Future<List<Category>> fetchCategories() async {
    try {
      await ErrorUtil.checkConnection();
      final response =
      await http.get(Uri.parse('https://api.digitalmerkato.co/api/all_categories'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        List<Category> listOfCategories = Category.convertJsonToCategories(
            jsonData);
        // listOfCategories =
        //     Category.convertJsonToCategories(jsonData);
        return listOfCategories;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      print(error);
      rethrow;
    }
  }

  static Map<String, dynamic> jsonData = {
    "message": "Category data",
    "data": [
      {
        "id": 1,
        "name": {
          "en": "Electronics",
          "am": "ኤሌክትሮኒክስ",
          "or": "Elektirooniksii",
          "sm": "Elektrooniga",
          "tr": "ኤሌክትሮኒክስ"
        },
        "image":
        "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
        "created_at": null,
        "updated_at": null,
        "sub_category": [
          {
            "id": 1,
            "name": {
              "en": "Mobile Phones",
              "am": "ሞባይል ስልክቶች",
              "or": "Bilbiloota Mobaayilaa",
              "sm": "Taleefannada gacanta",
              "tr": "ሞባይል ቴሌፎናት"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 1,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Smart Phones",
                  "am": "ዘመናዊ ስልኮች",
                  "or": "Bilbiloota Ismaartii",
                  "sm": "Taleefannada casriga ah",
                  "tr": "ስማርት ስልክታት"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Features Phones",
                  "am": "ስልኮች ባህሪያት",
                  "or": "Amaloota Bilbiloota",
                  "sm": "Telefoonada Astaamaha",
                  "tr": "ባህርያት ስልክታት"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Tablets",
                  "am": "ታብሌቶች",
                  "or": "Taableetota",
                  "sm": "Kiniinnada",
                  "tr": "ጽላት"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Accessories",
                  "am": "መለዋወጫዎች",
                  "or": "Meeshaalee gargaarsaa",
                  "sm": "Agabka",
                  "tr": "መሳርሒታት"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 2,
            "name": {
              "en": "TVs",
              "am": "ቴሌቪዥኖች",
              "or": "TV",
              "sm": "TV-yada",
              "tr": "ቲቪታት"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 1,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Smart TVs",
                  "am": "ስማርት ቲቪዎች",
                  "or": "TV ismaartii",
                  "sm": "TV-yada casriga ah",
                  "tr": "ስማርት ቲቪታት"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "LED TVs",
                  "am": "የ LED ቴሌቪዥኖች",
                  "or": "TV LED",
                  "sm": "TV-yada LED",
                  "tr": "ኤልኢዲ ቲቪታት"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Curved TVs",
                  "am": "ጥምዝ ቲቪዎች",
                  "or": "TV qaxxaamuraa",
                  "sm": "TV-yada qaloocan",
                  "tr": "ቁልቁል ዝኣፉ ቲቪታት"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "OLED TVs",
                  "am": "OLED ቲቪዎች",
                  "or": "TV OLED",
                  "sm": "TV-yada OLED",
                  "tr": "OLED ቲቪታት"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "TV Accessories",
                  "am": "የቲቪ መለዋወጫዎች",
                  "or": "Meeshaalee TV",
                  "sm": "Qalabka TV-ga",
                  "tr": "ናይ ቲቪ መሳርሒታት"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 3,
            "name": {
              "en": "Computers",
              "am": "ኮምፒውተሮች",
              "or": "Kompitara",
              "sm": "Kombiyuutarada",
              "tr": "ኮምፒዩተራት"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 1,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Laptops",
                  "am": "ላፕቶፖች",
                  "or": "Laaptooppii",
                  "sm": "Laabtoobyada",
                  "tr": "ላፕቶፕ"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Desktop & Montiors",
                  "am": "ዴስክቶፕ እና ማሳያዎች",
                  "or": "Desktop & Montiors kan jedhu",
                  "sm": "Desktop & Kormeerayaal",
                  "tr": "ዴስክቶፕ & ሞንቲየርስ"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Printers & Scanners",
                  "am": "አታሚዎች እና ስካነሮች",
                  "or": "Maxxantoota fi Iskaanaroota",
                  "sm": "Daabacadaha & Sawir-qaadayaasha",
                  "tr": "መሕተሚታትን ስካነራትን።"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Gaming",
                  "am": "ጨዋታ",
                  "or": "Tapha taphachuu",
                  "sm": "Ciyaarta",
                  "tr": "ጸወታታት"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Projectors and Displays",
                  "am": "ፕሮጀክተሮች እና ማሳያዎች",
                  "or": "Pirojektarootaa fi Agarsiistota",
                  "sm": "Mashruucyada iyo Bandhigyada",
                  "tr": "ፕሮጀክተራትን ዲስፕለይን"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Accessories",
                  "am": "መለዋወጫዎች",
                  "or": "Meeshaalee gargaarsaa",
                  "sm": "Agabka",
                  "tr": "መሳርሒታት"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 7,
                "name": {
                  "en": "Photography",
                  "am": "ፎቶግራፍ ማንሳት",
                  "or": "Suuraa kaasuun",
                  "sm": "Sawir qaade",
                  "tr": "ስእሊ ምውሳድ"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          }
        ]
      },
      {
        "id": 2,
        "name": {
          "en": "Fashion",
          "am": "ፋሽን",
          "or": "Faashinii",
          "sm": "Fashion",
          "tr": "ፋሽን"
        },
        "image":
        "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654506002022_416.png",
        "created_at": null,
        "updated_at": null,
        "sub_category": [
          {
            "id": 1,
            "name": {
              "en": "Mens Wear",
              "am": "የወንዶች ልብስ",
              "or": "Uffata Dhiiraa",
              "sm": "Dharka Ragga",
              "tr": "ናይ ደቂ ተባዕትዮ ክዳን"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 2,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Jeans",
                  "am": "ጂንስ",
                  "or": "Jiinii",
                  "sm": "Jeans",
                  "tr": "ጂንስ"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "T-shirts",
                  "am": "ቲሸርት",
                  "or": "T-shirt jedhamuun beekama",
                  "sm": "funaanado",
                  "tr": "ቲሸርት"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Trousers and Shorts",
                  "am": "ሱሪ እና ቁምጣ",
                  "or": "Suuraa fi Uffata Gabaabaa",
                  "sm": "Surwaal iyo surwaal gaaban",
                  "tr": "ሱሩዕን ሓጺርን"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Suits,Blazers and Jackets",
                  "am": "ሱትስ፣ ብሌዘር እና ጃኬቶች",
                  "or": "Suuta,Blazer fi Jaakkeetii",
                  "sm": "Suits, Blazers iyo Jaakadaha",
                  "tr": "ኮስትሞ፣ብሌዘርን ጃኬትን"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Traditional Wear",
                  "am": "የባህላዊ ልብስ",
                  "or": "Uffata Aadaa",
                  "sm": "Dhar dhaqameed",
                  "tr": "ባህላዊ ኣከዳድና"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Mens Accessories",
                  "am": "የወንዶች መለዋወጫዎች",
                  "or": "Aksiisoora Dhiiraa",
                  "sm": "Alaabada Ragga",
                  "tr": "ናይ ደቂ ተባዕትዮ መሳርሒታት"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 2,
            "name": {
              "en": "Womens Wear",
              "am": "ናይ ደቂ ኣንስትዮ ክዳን",
              "or": "Uffata Dubartootaa",
              "sm": "Dumarku xidhaan",
              "tr": "ናይ ደቂ ኣንስትዮ ክዳን"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 2,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Dresses",
                  "am": "ቀሚሶች",
                  "or": "Uffata",
                  "sm": "dharka",
                  "tr": "ክዳውንቲ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Tops",
                  "am": "ከፍተኛ",
                  "or": "Tops jedhu",
                  "sm": "Toos",
                  "tr": "ቶፕስ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Trousers",
                  "am": "ሱሪ",
                  "or": "Surree",
                  "sm": "Surwaal",
                  "tr": "ስረ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Jumpsuits and Playsuites",
                  "am": "Jumpsuits እና Playsuites",
                  "or": "Jumpsuits fi Playsuites jedhu",
                  "sm": "Jumpsuits iyo Playsuites",
                  "tr": "ጃምፕሱትን ፕለይሱትን"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Suits and Blazzers",
                  "am": "አለባበስ እና ጃንጥላዎች",
                  "or": "Suutaa fi Blaazer",
                  "sm": "Suits and Blazzers",
                  "tr": "ኮስትሞን ብላዘርን"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Skirts",
                  "am": "ቀሚሶች",
                  "or": "Sirtii",
                  "sm": "Skirts",
                  "tr": "ስረ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 7,
                "name": {
                  "en": "Traditional Wear",
                  "am": "የባህላዊ ልብስ",
                  "or": "Uffata Aadaa",
                  "sm": "Dhar-dhaqameed",
                  "tr": "ባህላዊ ኣከዳድና"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 8,
                "name": {
                  "en": "Womens Accessories",
                  "am": "የሴቶች መለዋወጫዎች",
                  "or": "Meeshaalee Dubartootaa",
                  "sm": "Qalabyada Haweenka",
                  "tr": "ናይ ደቂ ኣንስትዮ መሳርሒታት"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 3,
            "name": {
              "en": "Mens Shoes",
              "am": "የወንዶች ጫማ",
              "or": "Kophee Dhiiraa",
              "sm": "Kabaha Ragga",
              "tr": "ናይ ደቂ ተባዕትዮ ጫማ"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 2,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Formal Shoes",
                  "am": "መደበኛ ጫማዎች",
                  "or": "Kophee Foormaalii",
                  "sm": "Kabaha rasmiga ah",
                  "tr": "ወግዓዊ ጫማ"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Casual Shoes",
                  "am": "የተለመዱ ጫማዎች",
                  "or": "Kophee Casual",
                  "sm": "Kabaha Casual",
                  "tr": "ተራ ጫማ"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Sandals and Slippers",
                  "am": "ጫማዎች እና ተንሸራታቾች",
                  "or": "Saandalii fi Silipaarii",
                  "sm": "Sandal iyo Slippers",
                  "tr": "ሳንዱቕን ስሊፐርን"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 4,
            "name": {
              "en": "Womens Shoes",
              "am": "የሴቶች ጫማ",
              "or": "Kophee Dubartootaa",
              "sm": "Kabaha Dumarka",
              "tr": "ጫማ ደቂ ኣንስትዮ"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 2,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Heels",
                  "am": "ተረከዝ",
                  "or": "Heels jedhu",
                  "sm": "Crib",
                  "tr": "ሸርባዕባዕ"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Flats",
                  "am": "ጠፍጣፋ",
                  "or": "Flaatota",
                  "sm": "Salaan",
                  "tr": "ፍላት"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Sandals  and Slippers",
                  "am": "ጫማዎች እና ተንሸራታቾች",
                  "or": "Saandalii fi Silipaarii",
                  "sm": "Sandal iyo Slippers",
                  "tr": "ሳንዱቕን ስሊፐርን"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Wedges",
                  "am": "ሽብልቅ",
                  "or": "Wedges jedhu",
                  "sm": "Qalabka",
                  "tr": "ዌጅስ"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 5,
            "name": {
              "en": "Mens Accessories",
              "am": "የወንዶች መለዋወጫዎች",
              "or": "Aksiisoora Dhiiraa",
              "sm": "Alaabada Ragga",
              "tr": "ናይ ደቂ ተባዕትዮ መሳርሒታት"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 2,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Watches",
                  "am": "ሰዓቶች",
                  "or": "Sa'aatii",
                  "sm": "Watches",
                  "tr": "ሰዓታት"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Belts and Wallets",
                  "am": "ቀበቶዎች እና የኪስ ቦርሳዎች",
                  "or": "Sabbataa fi Wallet",
                  "sm": "Suunka iyo boorsooyinka",
                  "tr": "ቀበቶን ቦርሳን"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Socks, Vests and Breifs",
                  "am": "ካልሲዎች፣ ቬስትስ እና ብሬፍ",
                  "or": "Soksii, Veestii fi Breifs",
                  "sm": "Socks, Jaakadaha iyo Dharka",
                  "tr": "ካልሲ፡ ቬስትን ብራይፍን"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Perfumes, Deodrants and Toiletries",
                  "am": "ሽቶዎች፣ ዲዮድራንቶች እና መጸዳጃ ቤቶች",
                  "or": "Urgooftuu, Deodrants fi Meeshaalee Mana Fincaanii",
                  "sm": "Perfumes, Caraf-qubka iyo Musqulaha",
                  "tr": "ሽታታት፡ ዲኦድራንት ከምኡ'ውን ናይ ሽቓቕ ኣቑሑት"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Sunglasses, Caps and Huts",
                  "am": "የፀሐይ መነጽር፣ ኮፍያ እና ጎጆ",
                  "or": "Uffata Aduu, Kophee fi Godoo",
                  "sm": "Muraayadaha qorraxda, koofiyadaha iyo aqallada",
                  "tr": "መነጽር ጸሓይ፡ ቆቢዕን ጎጆን"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Jewellery",
                  "am": "ጌጣጌጥ",
                  "or": "Faaya",
                  "sm": "Dahab",
                  "tr": "ስልማት"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 7,
                "name": {
                  "en": "Bags",
                  "am": "ቦርሳዎች",
                  "or": "Boorsaa",
                  "sm": "Boorsooyin",
                  "tr": "ቦርሳታት"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 8,
                "name": {
                  "en": "Ties and Cufflinks",
                  "am": "እስራት እና ማያያዣዎች",
                  "or": "Hidhaa fi Cufflinks",
                  "sm": "Ties and Kafflinks",
                  "tr": "ክራቫታን ካፍሊንክስን"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 9,
                "name": {
                  "en": "Shaving Kit",
                  "am": "የመላጨት ኪት",
                  "or": "Kiitii Haaddachuu",
                  "sm": "Qalabka xiirashada",
                  "tr": "ናይ ምልጻይ ኪት"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 6,
            "name": {
              "en": "Womens Accessories",
              "am": "ናይ ደቂ ኣንስትዮ መሳርሒታት",
              "or": "Meeshaalee Dubartootaa",
              "sm": "Qalabyada Haweenka",
              "tr": "ናይ ደቂ ኣንስትዮ መሳርሒታት"
            },
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "category_id": 2,
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Bags and Purses",
                  "am": "ቦርሳዎች እና ቦርሳዎች",
                  "or": "Boorsaa fi Borsaa",
                  "sm": "Boorsooyin iyo Kiishado",
                  "tr": "ቦርሳታትን ቦርሳታትን"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Belts and Wallets",
                  "am": "ቀበቶዎች እና የኪስ ቦርሳዎች",
                  "or": "Sabbataa fi Wallet",
                  "sm": "Suunka iyo boorsooyinka",
                  "tr": "ቀበቶን ቦርሳን"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Jewellery",
                  "am": "ጌጣጌጥ",
                  "or": "Faaya",
                  "sm": "Dahab",
                  "tr": "ስልማት"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Perfumes, Deodrants and Toiletries",
                  "am": "ሽቶዎች፣ ዲዮድራንቶች እና መጸዳጃ ቤቶች",
                  "or": "Urgooftuu, Deodrants fi Meeshaalee Mana Fincaanii",
                  "sm": "Perfumes, Caraf-qubka iyo Musqulaha",
                  "tr": "ሽታታት፡ ዲኦድራንት ከምኡ'ውን ናይ ሽቓቕ ኣቑሑት"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Shower Cups",
                  "am": "የሻወር ዋንጫዎች",
                  "or": "Kubbaawwan Shawaari",
                  "sm": "Koobabka qubeyska",
                  "tr": "ሻወር ኩባያታት"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Watches",
                  "am": "ሰዓቶች",
                  "or": "Sa'aatii",
                  "sm": "Watches",
                  "tr": "ሰዓታት"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 7,
                "name": {
                  "en": "Lingerie and Sleepware",
                  "am": "የውስጥ ልብስ እና የእንቅልፍ እቃዎች",
                  "or": "Uffata keessaa fi Meeshaalee Hirriba",
                  "sm": "Dharka dharka iyo dharka hurdada",
                  "tr": "ላንጀሪን ስሊፕዌርን"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 8,
                "name": {
                  "en": "Underwares and Bra",
                  "am": "Underwares እና Bra",
                  "or": "Meeshaalee jalaa fi Bra",
                  "sm": "Underwares iyo bra",
                  "tr": "ኣንደርዌርን ብራን"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 9,
                "name": {
                  "en": "Shaving Kit",
                  "am": "የመላጨት ኪት",
                  "or": "Kiitii Haaddachuu",
                  "sm": "Qalabka xiirashada",
                  "tr": "ናይ ምልጻይ ኪት"
                },
                "sub_category_id": 6,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          }
        ]
      },
      {
        "id": 4,
        "name": {
          "en": "Baby Kids and Toys",
          "am": "የሕፃን ልጆች እና መጫወቻዎች",
          "or": "Daa'imman Ijoollee fi Meeshaalee Taphaa",
          "sm": "Caruurta iyo Alaabta",
          "tr": "ህጻናት ህጻናትን መጻወቲታትን"
        },
        "image":
        "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505799681_992.png",
        "created_at": null,
        "updated_at": null,
        "sub_category": [
          {
            "id": 1,
            "name": {
              "en": "Diapering and Daily Care",
              "am": "ዳይፐር እና ዕለታዊ እንክብካቤ",
              "or": "Daappii fi Kunuunsa Guyyaa Guyyaa",
              "sm": "Xafaayadda iyo Daryeelka Maalinlaha ah",
              "tr": "ዳያፐርን መዓልታዊ ክንክንን"
            },
            "category_id": 4,
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Daily Care",
                  "am": "ዕለታዊ እንክብካቤ",
                  "or": "Kunuunsa Guyyaa Guyyaa",
                  "sm": "Daryeel maalmeedka",
                  "tr": "መዓልታዊ ክንክን"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Bathtime Essentials",
                  "am": "የመታጠቢያ ጊዜ አስፈላጊ ነገሮች",
                  "or": "Waan Barbaachisoo Yeroo Dhiqannaa",
                  "sm": "Aasaaska wakhtiga qubeyska",
                  "tr": "ኣገደስቲ ነገራት ኣብ ግዜ ምሕጻብ"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Diapers and Wipes",
                  "am": "ዳይፐር እና ማጽጃዎች",
                  "or": "Daappii fi Haxooftuu",
                  "sm": "Xafaayadda iyo masaxarada",
                  "tr": "ዳያፐርን መንጽሂን"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Diaper Bags and Changing Mats",
                  "am": "የዳይፐር ቦርሳዎች እና የሚቀይሩ ምንጣፎች",
                  "or": "Boorsaa Daappii fi Matta'aa Jijjiirraa",
                  "sm": "Bacaha xafaayadda iyo dermooyinka beddela",
                  "tr": "ናይ ዳያፐር ቦርሳን መቐየሪ መንጸፍን"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Potty",
                  "am": "ፖቲ",
                  "or": "Pootii",
                  "sm": "Potty",
                  "tr": "ድስቲ"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Feeding and Nursing",
                  "am": "መመገብ እና ነርሲንግ",
                  "or": "Nyaachisuu fi Narsii",
                  "sm": "Quudinta iyo Kalkaalisada",
                  "tr": "ምምጋብን ምጥባስን"
                },
                "sub_category_id": 1,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 2,
            "name": {
              "en": "Toys and Games",
              "am": "መጫወቻዎች እና ጨዋታዎች",
              "or": "Meeshaalee taphaa fi Tapha",
              "sm": "Aabaha iyo Ciyaaraha",
              "tr": "መጻወቲን ጸወታን"
            },
            "category_id": 4,
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Board Games",
                  "am": "የቦርድ ጨዋታዎች",
                  "or": "Tapha Boordii",
                  "sm": "Ciyaaraha guddiga",
                  "tr": "ጸወታታት ሰሌዳ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Puzzles",
                  "am": "እንቆቅልሾች",
                  "or": "Puzzles jedhu",
                  "sm": "Puzzles",
                  "tr": "ሕንቅልሕንቅሊተይ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Cars and Trucks",
                  "am": "መኪኖች እና መኪናዎች",
                  "or": "Konkolaataa fi Konkolaataa Fe'umsaa",
                  "sm": "Baabuurta iyo Baabuurta",
                  "tr": "መካይንን ናይ ጽዕነት መካይንን"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Teddy Bears",
                  "am": "ቴዲ ድቦች",
                  "or": "Teedii Bears",
                  "sm": "Teddy Bears",
                  "tr": "ቴዲ ቢርስ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Outdoor Play",
                  "am": "የውጭ ጨዋታ",
                  "or": "Tapha Alaa",
                  "sm": "Ciyaarta bannaanka",
                  "tr": "ናይ ደገ ጸወታ"
                },
                "sub_category_id": 2,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 3,
            "name": {
              "en": "Toddler Wear",
              "am": "የታዳጊዎች ልብስ",
              "or": "Uffata Daa'imaa",
              "sm": "Dharka socod baradka",
              "tr": "ናይ ህጻናት ክዳን"
            },
            "category_id": 4,
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Body Suits",
                  "am": "የሰውነት ልብሶች",
                  "or": "Suuta Qaamaa",
                  "sm": "Dharka Jirka",
                  "tr": "ናይ ኣካላት ስረ"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Footies",
                  "am": "እግር",
                  "or": "Miila miila",
                  "sm": "cagaha",
                  "tr": "እግሪ እግሪ"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Blankets and Sleepers",
                  "am": "ብርድ ልብስ እና የሚያንቀላፋ",
                  "or": "Firaashaa fi Namoota Ciisisan",
                  "sm": "Bustayaal iyo Hurdo",
                  "tr": "ኮቦርታን ድቃስን"
                },
                "sub_category_id": 3,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 4,
            "name": {
              "en": "Girls Fashion",
              "am": "የልጃገረዶች ፋሽን",
              "or": "Faashinii Shamarranii",
              "sm": "Fashida Gabdhaha",
              "tr": "ፋሽን ኣዋልድ"
            },
            "category_id": 4,
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Tops, Jackets and Sweatshirts",
                  "am": "ቁንጮዎች፣ ጃኬቶች እና ሹራብ ሸሚዝ",
                  "or": "Top, Jaakkeetii fi Sweatshirt",
                  "sm": "Dusha, Jaakadaha iyo funaanadaha dhididka",
                  "tr": "ቶፕስ፣ ጃኬትን ስዊትሸርትን"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Trousers and Leggings",
                  "am": "ሱሪ እና እግር",
                  "or": "Suutaa fi Leggings",
                  "sm": "Surwaalka iyo Lugaha",
                  "tr": "ሱሩዕን ሌጊንን"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Underwares and Socks",
                  "am": "የውስጥ ዕቃዎች እና ካልሲዎች",
                  "or": "Meeshaalee jalaa fi Soksii",
                  "sm": "Underwares iyo sharabaadada",
                  "tr": "ትሕቲ ንብረትን ካልሲን"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Shoes",
                  "am": "ጫማ",
                  "or": "Kopheewwan",
                  "sm": "Kabaha",
                  "tr": "ጫማታት"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Skirts and Dresses",
                  "am": "ቀሚሶች እና ቀሚሶች",
                  "or": "Sirtii fi Uffata",
                  "sm": "Skirts iyo Dharka",
                  "tr": "ስረታትን ክዳውንትን"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Traditional Wear",
                  "am": "የባህላዊ ልብስ",
                  "or": "Uffata Aadaa",
                  "sm": "Dhar-dhaqameed",
                  "tr": "ባህላዊ ኣከዳድና"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 7,
                "name": {
                  "en": "2-Piece Set",
                  "am": "2-ቁራጭ ስብስብ",
                  "or": "Tuuta 2-Piece",
                  "sm": "Labada Qaybood",
                  "tr": "2-ቁራጽ ስብስብ"
                },
                "sub_category_id": 4,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          },
          {
            "id": 5,
            "name": {
              "en": "Boys Fashion",
              "am": "የወንዶች ፋሽን",
              "or": "Faashinii Ijoollee Dhiiraa",
              "sm": "Boys Fashion",
              "tr": "ፋሽን ኣወዳት"
            },
            "category_id": 4,
            "image":
            "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
            "created_at": null,
            "updated_at": null,
            "sub_sub_category": [
              {
                "id": 1,
                "name": {
                  "en": "Shirts and T-Shirts",
                  "am": "ሸሚዝ እና ቲሸርት",
                  "or": "Shamizii fi T-Shirt",
                  "sm": "Shaararka iyo funaanadaha",
                  "tr": "ማልያን ቲሸርትን"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 2,
                "name": {
                  "en": "Trousers and Shorts",
                  "am": "ሱሪ እና ቁምጣ",
                  "or": "Suuraa fi Uffata Gabaabaa",
                  "sm": "Surwaal iyo surwaal gaaban",
                  "tr": "ሱሩዕን ሓጺርን"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 3,
                "name": {
                  "en": "Socks, Vests and Underwares",
                  "am": "ካልሲዎች፣ አልባሳት እና የውስጥ ሱሪዎች",
                  "or": "Soksii, Veestii fi Meeshaalee Jala",
                  "sm": "Socks, Jaakadaha iyo Dharka hoostiisa",
                  "tr": "ካልሲ፡ ቬስትን ውሽጣዊ ኣቕሑን"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 4,
                "name": {
                  "en": "Sleepwear",
                  "am": "የእንቅልፍ ልብስ",
                  "or": "Uffata hirribaa",
                  "sm": "Dharka hurdada",
                  "tr": "ናይ ድቃስ ክዳውንቲ"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 5,
                "name": {
                  "en": "Shoes",
                  "am": "ጫማ",
                  "or": "Kopheewwan",
                  "sm": "Kabaha",
                  "tr": "ጫማታት"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 6,
                "name": {
                  "en": "Traditional Wear",
                  "am": "የባህላዊ ልብስ",
                  "or": "Uffata Aadaa",
                  "sm": "Dhar-dhaqameed",
                  "tr": "ባህላዊ ኣከዳድና"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              },
              {
                "id": 7,
                "name": {
                  "en": "Sets",
                  "am": "ስብስቦች",
                  "or": "Saagi",
                  "sm": "Dejinta",
                  "tr": "ሰባት"
                },
                "sub_category_id": 5,
                "image":
                "https://commercepal.s3.af-south-1.amazonaws.com/WebThumbnail/Images/parent_1654505707041_831.png",
                "created_at": null,
                "updated_at": null
              }
            ]
          }
        ]
      },
    ],
  };
}
