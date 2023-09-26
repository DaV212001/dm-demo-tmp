import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/vertical_items_list.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Item> searchResults = [];
  bool isLoading = false;
  bool hasError = false;
  late FocusNode _searchFieldFocusNode;

  @override
  void initState() {
    super.initState();
    _searchFieldFocusNode = FocusNode();
    _searchFieldFocusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchFieldFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        hasBackButton: true,
        onSearchQueryChange: onChange,
        focusNode: _searchFieldFocusNode,
      ),
      body:buildItemList(),
    );
  }

  Widget buildItemList(){
    if(isLoading){
      return Loading();
    }
    if(hasError){
      return SingleChildScrollView(
        child: Center(
            child: ErrorCard(
              refresh: () {
                setState(() {
                  searchResults = [];
                });
              },
            )),
      );
    }
    return VerticalItemsList(
      items: searchResults,
    );

  }

  void onChange(String query) {
    ItemService service = ItemService();
    setState(() {
      hasError = false;
      isLoading = true;
    });

    service.fetchItemBySearch(query).then((results) {
      setState(() {
        searchResults = results;
        isLoading = false;
      });
    }).catchError((error) {
      setState(() {
        hasError = true;
        isLoading = false;
      });
    });
  }

}
