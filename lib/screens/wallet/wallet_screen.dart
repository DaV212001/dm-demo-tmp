import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/components/wallet/transaction_card.dart';
import 'package:e_commerce/models/wallet_transaction.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final PagingController<int, WalletTransaction> _pagingController =
      PagingController(firstPageKey: 1);
  bool shouldRefreshBuilder = true;

  Future<List<WalletTransaction>> fetchData(int pageKey) async {
    try {
      final service = UserService();
      final data = await service.fetchWalletHistory(pageKey);
      return data;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }


  Future<dynamic> fetchWalletData() async {
    print("Fetching user data");
    try {

    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    print("fetch wallet history");
    _pagingController.addPageRequestListener((pageKey) {
      fetchData(pageKey).then((data) {
        if (data.length < 15) {
          _pagingController.appendLastPage(data);
        } else {
          _pagingController.appendPage(data, pageKey + 1);
        }
      }).catchError((error) {
        _pagingController.error = error;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 200.w : 400.w;
    final double desiredItemHeight = isTablet ? 110.h : 100.h;
    final int crossAxisCount =
        (ScreenUtils.width(context) / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
    return Scaffold(
        appBar: MainAppBar(
          title: "Your Wallet", // todo localization
          hasMainIcons: false,
        ),
        body: RefreshWidget(
            child: PagedGridView<int, WalletTransaction>(
              pagingController: _pagingController,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: childAspectRatio,
              ),
              builderDelegate: PagedChildBuilderDelegate<WalletTransaction>(
                firstPageProgressIndicatorBuilder: (_) => Loading(),
                newPageProgressIndicatorBuilder: (_) => Loading(),
                noMoreItemsIndicatorBuilder: (_) => SizedBox.shrink(),
                noItemsFoundIndicatorBuilder: (_) =>
                    ErrorCard(errorType: "empty_address_list"),
                //make new error card
                firstPageErrorIndicatorBuilder: (_) => ErrorCard(
                  refresh: () => _pagingController.refresh(),
                  errorType: _pagingController.error.toString(),
                ),
                // newPageErrorIndicatorBuilder: (_) => NewPageErrorIndicator(
                //   error: _pagingController.error,
                //   onTryAgain: () => _pagingController.retryLastFailedRequest(),
                // ),
                itemBuilder: (context, transaction, index) {
                  return Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 5.h, horizontal: 5.w),
                      child: TransactionCard(
                        transaction: transaction,
                      ));
                },
              ),
            ),
            onRefresh: () async {
              _pagingController.refresh();
            }));
  }
}
