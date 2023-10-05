import 'dart:convert';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/models/review.dart';
import 'package:e_commerce/utils/error_util.dart';
import 'package:http/http.dart' as http;

class ItemService {
  Future<List<Item>> fetchItemsForSubSubcategory(int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      final response =
          await http.get(Uri.parse('https://dummyjson.com/products/'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["products"];
        final List<Item> listOfItems = products.map((item) {
          return Item(
            id: item["id"],
            name: item["title"],
            price: item["price"].toDouble(),
            rating: item["rating"].toDouble(),
            thumbnailUrl: item["thumbnail"],
          );
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchItemsWithBestDeals() async {
    try {
      await ErrorUtil.checkConnection();
      final response =
          await http.get(Uri.parse('https://dummyjson.com/products/?limit=16'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["products"];
        final List<Item> listOfItems = products.map((item) {
          return Item(
            id: item["id"],
            name: item["title"],
            price: item["price"].toDouble(),
            rating: item["rating"].toDouble(),
            thumbnailUrl: item["thumbnail"],
          );
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchSimilarItems() async {
    try {
      await ErrorUtil.checkConnection();
      final response =
          await http.get(Uri.parse('https://dummyjson.com/products/?limit=5'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["products"];
        final List<Item> listOfItems = products.map((item) {
          return Item(
            id: item["id"],
            name: item["title"],
            thumbnailUrl: item["thumbnail"],
            price: item["price"].toDouble(),
            rating: item["rating"].toDouble(),
          );
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<Item> fetchItemById(int id) async {
    try {
      await ErrorUtil.checkConnection();
      //Later replace fake data
      print("started fetching item by Id");
      final response =
          await http.get(Uri.parse('https://dummyjson.com/products/$id'));

      if (response.statusCode == 200) {
        print("got 200 response");
        dynamic jsonData = json.decode(response.body);
        jsonData = productJson;
        final Item itemData = Item.fullFromJson(jsonData);
        return itemData;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<List<Item>> fetchItemBySearch(String query, int pageKey) async {
    try {
      await ErrorUtil.checkConnection();
      final response = await http
          .get(Uri.parse('https://dummyjson.com/products/search?q=$query'));
      print("data fetched");
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> products = jsonData["products"];
        final List<Item> listOfItems = products.map((item) {
          return Item(
            id: item["id"],
            name: item["title"],
            thumbnailUrl: item["thumbnail"],
            price: item["price"].toDouble(),
            rating: item["rating"].toDouble(),
          );
        }).toList();
        return listOfItems;
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<void> addReview(Review review, int itemId) async {
    try {
      await ErrorUtil.checkConnection();
      final response =
          await http.get(Uri.parse('https://dummyjson.com/products/search?q='));
      if (response.statusCode == 200) {
        print("review added");
      } else {
        throw Exception(response.statusCode.toString());
      }
    } catch (error) {
      rethrow;
    }
  }

  static Map<String, dynamic> productJson = {
    "message": "Product get successfully",
    "data": {
      "id": 1,
      "name": {
        "en": "Example Product",
        "am": "የስለም ንግድ",
        "tr": "Örnek Ürün",
        "or": "ସ୍ପଷ୍ଟ ପ୍ରଡକ୍ଟ୍",
        "sm": "Eksempelprodukt"
      },
      "description": {
        "en": "This is an example product.",
        "am": "ይህ የስለም ንግድ ነው።",
        "tr": "Bu bir örnek üründür.",
        "or": "ଏହି ସ୍ପଷ୍ଟ ପ୍ରଡକ୍ଟ୍ ଅଟେ।",
        "sm": "Dette er et eksempelprodukt."
      },
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1695653422259-8a74ffe90401?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxlZGl0b3JpYWwtZmVlZHwxfHx8ZW58MHx8fHx8&auto=format&fit=crop&w=500&q=60",
      "rating": 4,
      "noOfRating": 10,
      "price": 1000,
      "discount_price": 900,
      "item_variation": [
        {
          "id": 1,
          "price": 1000,
          "discount_price": 900,
          "quantity": 10,
          "product_id": 1,
          "created_at": "null",
          "updated_at": "null",
          "images": [
            "https://images.unsplash.com/photo-1695653422259-8a74ffe90401?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxlZGl0b3JpYWwtZmVlZHwxfHx8ZW58MHx8fHx8&auto=format&fit=crop&w=500&q=60",
            "https://images.unsplash.com/photo-1695681675989-7b03f0dfffd8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHw0fHx8ZW58MHx8fHx8&auto=format&fit=crop&w=500&q=60"
          ],
          "measurements": [
            {
              "name": {
                "en": "Ram",
                "am": "ራም",
                "tr": "Ram",
                "or": "ରାମ୍",
                "sm": "Ram"
              },
              "value": {"en": "8", "am": "8", "tr": "8", "or": "8", "sm": "8"},
              "unit": {
                "en": "GB",
                "am": "ጂ",
                "tr": "GB",
                "or": "ଜିବି",
                "sm": "GB"
              }
            },
            {
              "name": {
                "en": "Screen Size",
                "am": "መርት መጠን",
                "tr": "Ekran Boyutu",
                "or": "ସ୍କ୍ରିନ୍ ସାଇଜ",
                "sm": "Skjermstørrelse"
              },
              "value": {
                "en": "15.6",
                "am": "15.6",
                "tr": "15.6",
                "or": "15.6",
                "sm": "15.6"
              },
              "unit": {
                "en": "Inch",
                "am": "ኢንች",
                "tr": "İnç",
                "or": "ଇଞ୍ଚ୍",
                "sm": "Tommer"
              }
            },
            {
              "name": {
                "en": "Hard Disk",
                "am": "ዲስክ መቁጠሪያ",
                "tr": "Hard Disk",
                "or": "ହାର୍ଡ ଡିସ୍କ",
                "sm": "Harddisk"
              },
              "value": {
                "en": "512",
                "am": "512",
                "tr": "512",
                "or": "512",
                "sm": "512"
              },
              "unit": {
                "en": "GB",
                "am": "ጂ",
                "tr": "GB",
                "or": "ଜିବି",
                "sm": "GB"
              }
            }
          ]
        },
        {
          "id": 2,
          "price": 950,
          "discount_price": 880,
          "quantity": 12,
          "product_id": 1,
          "created_at": "null",
          "updated_at": "null",
          "images": [
            "https://images.unsplash.com/photo-1695684720698-3691d44a7c2e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHw4fHx8ZW58MHx8fHx8&auto=format&fit=crop&w=500&q=60",
            "https://images.unsplash.com/photo-1695637082309-304c89c402f2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHwxNXx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=60"
          ],
          "measurements": [
            {
              "name": {
                "en": "Ram",
                "am": "ራም",
                "tr": "Ram",
                "or": "ରାମ୍",
                "sm": "Ram"
              },
              "value": {"en": "8", "am": "8", "tr": "8", "or": "8", "sm": "8"},
              "unit": {
                "en": "GB",
                "am": "ጂ",
                "tr": "GB",
                "or": "ଜିବି",
                "sm": "GB"
              }
            },
            {
              "name": {
                "en": "Screen Size",
                "am": "መርት መጠን",
                "tr": "Ekran Boyutu",
                "or": "ସ୍କ୍ରିନ୍ ସାଇଜ",
                "sm": "Skjermstørrelse"
              },
              "value": {
                "en": "15.6",
                "am": "15.6",
                "tr": "15.6",
                "or": "15.6",
                "sm": "15.6"
              },
              "unit": {
                "en": "Inch",
                "am": "ኢንች",
                "tr": "İnç",
                "or": "ଇଞ୍ଚ୍",
                "sm": "Tommer"
              }
            },
            {
              "name": {
                "en": "Hard Disk",
                "am": "ዲስክ መቁጠሪያ",
                "tr": "Hard Disk",
                "or": "ହାର୍ଡ ଡିସ୍କ",
                "sm": "Harddisk"
              },
              "value": {
                "en": "256",
                "am": "256",
                "tr": "256",
                "or": "256",
                "sm": "256"
              },
              "unit": {
                "en": "GB",
                "am": "ጂ",
                "tr": "GB",
                "or": "ଜିବି",
                "sm": "GB"
              }
            }
          ]
        },
        {
          "id": 3,
          "price": 1100,
          "discount_price": 1000,
          "quantity": 8,
          "product_id": 1,
          "created_at": "null",
          "updated_at": "null",
          "images": [
            "https://images.unsplash.com/photo-1682688759457-52bcb4dc1578?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxlZGl0b3JpYWwtZmVlZHwxNnx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=60",
            "https://images.unsplash.com/photo-1695853173136-c1a5fd62738a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHwxOXx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=60"
          ],
          "measurements": [
            {
              "name": {
                "en": "Ram",
                "am": "ራም",
                "tr": "Ram",
                "or": "ରାମ୍",
                "sm": "Ram"
              },
              "value": {
                "en": "16",
                "am": "16",
                "tr": "16",
                "or": "16",
                "sm": "16"
              },
              "unit": {
                "en": "GB",
                "am": "ጂ",
                "tr": "GB",
                "or": "ଜିବି",
                "sm": "GB"
              }
            },
            {
              "name": {
                "en": "Screen Size",
                "am": "መርት መጠን",
                "tr": "Ekran Boyutu",
                "or": "ସ୍କ୍ରିନ୍ ସାଇଜ",
                "sm": "Skjermstørrelse"
              },
              "value": {
                "en": "14.6",
                "am": "14.6",
                "tr": "14.6",
                "or": "14.6",
                "sm": "14.6"
              },
              "unit": {
                "en": "Inch",
                "am": "ኢንች",
                "tr": "İnç",
                "or": "ଇଞ୍ଚ୍",
                "sm": "Tommer"
              }
            },
            {
              "name": {
                "en": "Hard Disk",
                "am": "ዲስክ መቁጠሪያ",
                "tr": "Hard Disk",
                "or": "ହାର୍ଡ ଡିସ୍କ",
                "sm": "Harddisk"
              },
              "value": {
                "en": "512",
                "am": "512",
                "tr": "512",
                "or": "512",
                "sm": "512"
              },
              "unit": {
                "en": "GB",
                "am": "ጂ",
                "tr": "GB",
                "or": "ଜିବି",
                "sm": "GB"
              }
            }
          ]
        }
      ],
      "item_type": {
        "type": {
          "en": "Laptops",
          "am": "ሊፕትን",
          "tr": "Dizüstü Bilgisayarlar",
          "or": "ଲ୍ୟାପଟପ୍",
          "sm": "Bærbare datamaskiner"
        },
        "variationFields": {
          "en": ["Ram", "Screen Size", "Hard Disk"],
          "am": ["ራም", "መርት መጠን", "ዲስክ መቁጠሪያ"],
          "tr": ["Ram", "Ekran Boyutu", "Hard Disk"],
          "or": ["ରାମ୍", "ସ୍କ୍ରିନ୍ ସାଇଜ", "ହାର୍ଡ ଡିସ୍କ"],
          "sm": ["Ram", "Skjermstørrelse", "Harddisk"]
        }
      },
      "similar_products": [
        {
          "id": 2,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Asus ROG",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 3,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Alienware m15",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 4,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "MSI Stealth",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 5,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "HP Omen",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 6,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Razer Blade",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 7,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Lenovo Legion",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 8,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Dell G5",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 9,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Gigabyte Aorus",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 10,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "ASUS TUF",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 11,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Acer Nitro",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 12,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "MSI GF65",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 13,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Lenovo Ideapad",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 14,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "HP Pavilion",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 15,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "rating": 0,
          "name": {
            "en": "Dell Inspiron",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        }
      ],
      "customer_reviews": [
        {
          "id": 1,
          "product_id": 1,
          "user_id": 1,
          "rating": 5,
          "title": "Great Product!",
          "body":
              "I'm really happy with this purchase. It exceeded my expectations.",
          "created_at": null,
          "updated_at": null,
          "user": {
            "first_name": "Nhatty",
            "last_name": "Solomon",
            "profile_picture": null
          }
        },
        {
          "id": 2,
          "product_id": 1,
          "user_id": 2,
          "rating": 2,
          "title": "Not Satisfied",
          "body":
              "The product didn't meet my expectations. I'm not happy with the performance.",
          "created_at": null,
          "updated_at": "2023-09-28T12:02:14.000000Z",
          "user": {
            "first_name": "Natnael",
            "last_name": "Solomon",
            "profile_picture": null
          }
        },
        {
          "id": 3,
          "product_id": 1,
          "user_id": 4,
          "rating": 5,
          "title": "Looks Amazing",
          "body": "I love the design and performance. It's a great product!",
          "created_at": "2023-09-29T16:53:08.000000Z",
          "updated_at": "2023-09-29T21:22:17.000000Z",
          "user": {
            "first_name": "Mohammed",
            "last_name": "Ibrahim",
            "profile_picture": null
          }
        }
      ]
    }
  };

  static Map<String, dynamic> subSubCategoryData = {
    "message": "Sub-Sub Category get successfully",
    "data": {
      "id": 1,
      "name": {
        "en": "Gaming Laptops",
        "am": null,
        "tr": null,
        "or": null,
        "sm": null
      },
      "sub_category": {
        "name": {
          "en": "Laptops and Phones",
          "am": null,
          "tr": null,
          "or": null,
          "sm": null
        },
        "updated_at": null,
        "created_at": null
      },
      "products": [
        {
          "id": 2,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Asus ROG",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 3,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Alienware m15",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 4,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "MSI Stealth",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 5,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "HP Omen",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 6,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Razer Blade",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 7,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Lenovo Legion",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 8,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Dell G5",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 9,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Gigabyte Aorus",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 10,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "ASUS TUF",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 11,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Acer Nitro",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 12,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "MSI GF65",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 13,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Lenovo Ideapad",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 14,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "HP Pavilion",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 15,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": "2023-10-02T13:54:48.000000Z",
          "updated_at": "2023-10-02T13:54:48.000000Z",
          "name": {
            "en": "Dell Inspiron",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": "Product Description",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        },
        {
          "id": 1,
          "image": null,
          "sub_sub_category_id": 1,
          "created_at": null,
          "updated_at": null,
          "name": {
            "en": "Acer Predator",
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          },
          "description": {
            "en": null,
            "am": null,
            "tr": null,
            "or": null,
            "sm": null
          }
        }
      ],
      "updated_at": null,
      "created_at": null
    }
  };
}
