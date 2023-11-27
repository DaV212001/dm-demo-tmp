import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/vertical_items_list.dart';
import 'package:e_commerce/models/item.dart';
import 'package:e_commerce/services/item_service.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../../components/svg_icon.dart';
import '../../generated/assets.dart';
import '../../models/language.dart';
import '../../utils/screen_utils.dart';
import '../language/change_language_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final PagingController<int, Item> _pagingController =
      PagingController(firstPageKey: 1);
  late FocusNode _searchFieldFocusNode;
  late String currentQuery = '';
  bool searchedOnce = false;

  @override
  void initState() {
    super.initState();
    _searchFieldFocusNode = FocusNode();
    _searchFieldFocusNode.requestFocus();
    EasyDebounce.fire('search_debounce');
  }

  Future<List<Item>> fetchData(String query, int pageKey) async {
    try {
      final service = ItemService();
      final data = await service.fetchItemBySearch(query, pageKey);
      return data;
    } catch (error) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    String selectedLanguage = Language.getSelectedLanguage(context).name;
    Icon arrowIcon = Icon(Icons.chevron_right_outlined,
        color: theme.colorScheme.primary, size: 25.sp);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
      appBar: MainAppBar(
        hasBackButton: true,
        onSearchQueryChange: onChange,
        focusNode: _searchFieldFocusNode,
      ),
      body: searchedOnce
          ? VerticalItemsList(
          pagingController: _pagingController,
          isSearchList: true
      )
          : Center(
          child: ErrorCard(
            errorType: "empty_search_query",
          )
      )
    );
  }

  void onChange(String query) {
    EasyDebounce.debounce(
      'search_debounce',
      Duration(milliseconds: 500),
      () {
        if (query == "") {
          setState(() {
            searchedOnce = false;
          });
        } else if (currentQuery != query && query != "") {
          if (!searchedOnce) {
            _pagingController.addPageRequestListener((pageKey) {
              fetchData(currentQuery, pageKey).then((data) {
                if (data.length < 15) {
                  _pagingController.appendLastPage(data);
                } else {
                  _pagingController.appendPage(data, pageKey + 1);
                }
              }).catchError((error) {
                _pagingController.error = error;
              });
            });
            setState(() {
              searchedOnce = true;
            });
          }
          currentQuery = query;
          _pagingController.refresh();
        }
      },
    );
  }

  @override
  void dispose() {
    _searchFieldFocusNode.dispose();
    EasyDebounce.cancel('search_debounce');
    super.dispose();
  }
}
