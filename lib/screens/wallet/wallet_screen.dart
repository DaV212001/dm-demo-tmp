import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/header.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/components/wallet/transaction_card.dart';
import 'package:e_commerce/models/wallet_transaction.dart';
import 'package:e_commerce/screens/wallet/make_deposit.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final PagingController<int, WalletTransaction> _pagingController =
      PagingController(firstPageKey: 1);
  bool shouldRefreshBuilder = true;
  late Future<String> amount;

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

  Future<String> fetchWalletData() async {
    print("Fetching user data");
    try {
      UserService service = UserService();
      final amount = await service.fetchWalletAmount();
      return amount;
    } catch (error) {
      print('Error: $error');
      rethrow;
    }
  }

  @override
  void initState() {
    print("fetch wallet history");
    amount = fetchWalletData();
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
    return Scaffold(
        appBar: MainAppBar(
          title: "your_wallet".tr(),
          hasMainIcons: false,
        ),
        body: RefreshWidget(
            child: FutureBuilder<String>(
              future: amount,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Loading();
                }
                if (snapshot.hasError) {
                  return Center(
                      child: ErrorCard(
                    errorType: snapshot.error.toString(),
                    refresh: () {
                      setState(() {
                        amount = fetchWalletData();
                      });
                    },
                  ));
                }
                return buildWalletScreen(snapshot.data!);
              },
            ),
            onRefresh: () async {
              setState(() {
                amount = fetchWalletData();
              });
              _pagingController.refresh();
            }));
  }

  Widget buildWalletScreen(String amount) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    final double desiredItemWidth = isTablet ? 200.w : 400.w;
    final double desiredItemHeight = isTablet ? 110.h : 100.h;
    final int crossAxisCount =
        (ScreenUtils.width(context) / desiredItemWidth).floor();
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
    return Column(
      children: [
        Container(
          height: 100.h,
          margin: EdgeInsets.symmetric(horizontal: isTablet ? 0.w : 10.w),
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 5.w : 10.w,
            vertical: isTablet ? 10.h : 15.h,
          ),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "total_balance".tr(),
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.unselectedWidgetColor),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Text(
                    "etb".tr(args: [amount]),
                    style: TextStyle(
                        fontSize: isTablet ? 12.sp : 18.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary),
                  )
                ],
              ),
              Button(
                  width: 120.w,
                  text: "deposit".tr(),
                  press: () {
                    pushNewScreen(
                      context,
                      screen: MakeDeposit(),
                      withNavBar: false,
                      pageTransitionAnimation:
                          PageTransitionAnimation.cupertino,
                    );
                  })
            ],
          ),
        ),
        SizedBox(
            height: 40.h, child: Header(title: "your_wallet_history".tr())),
        SizedBox(
          height: 645.h,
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
                  ErrorCard(errorType: "empty_transaction_list"),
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
                    padding:
                        EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
                    child: TransactionCard(
                      transaction: transaction,
                    ));
              },
            ),
          ),
        ),
      ],
    );
  }
}
