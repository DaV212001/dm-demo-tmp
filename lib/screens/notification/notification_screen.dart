import 'package:e_commerce/components/error_card.dart';
import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/notification/notification_card.dart';
import 'package:e_commerce/components/pull_to_refresh.dart';
import 'package:e_commerce/models/notification_data.dart';
import 'package:e_commerce/services/notification_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late Future<List<NotificationData>> notifications;
  final PagingController<int, NotificationData> _pagingController =
      PagingController(firstPageKey: 1);

  Future<List<NotificationData>> fetchData(int pageKey) async {
    try {
      final service = NotificationService();
      final data = await service.fetchNotifications(pageKey);
      return data;
    } catch (error) {
      rethrow;
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      fetchData(pageKey).then((data){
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
    final ThemeData theme = Theme.of(context);
    return RefreshWidget(
        child: Scaffold(
        appBar: MainAppBar(
          title: "notifications".tr(),
          hasSearchField: false,
          hasMainIcons: false,
          specialAction: [
            TextButton(
                onPressed: () {
                  markAllNotificationAsRead();
                  _pagingController.refresh();
                },
                child: Text(
                  "mark_all_as_read".tr(),
                  style: TextStyle(
                      color: theme.buttonTheme.colorScheme?.primary,
                      fontSize: isTablet ? 10.sp : null),
                ))
          ],
        ),
        body: PagedListView(
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<NotificationData>(
              firstPageProgressIndicatorBuilder: (_) => Loading(),
              newPageProgressIndicatorBuilder: (_) => Loading(),
              noItemsFoundIndicatorBuilder: (_) =>
                  ErrorCard(errorType: "empty_notification_list"),
              firstPageErrorIndicatorBuilder: (_) => ErrorCard(
                refresh: () => _pagingController.refresh(),
                errorType: _pagingController.error.toString(),
              ),
              noMoreItemsIndicatorBuilder: (_) => SizedBox.shrink(),
              itemBuilder: (context, notification, index) =>
                  buildSlidableCards(notification, index, theme)),
        )), onRefresh: () async {
      _pagingController.refresh();
    });
  }

  Widget buildSlidableCards(
      NotificationData notification, int index, ThemeData theme) {
    return Ink(
      child: InkWell(
        onTap: () {
          setState(() {
            notification.isRead = true;
          });
          markNotificationAsRead(notification.id.toString());
        },
        child: NotificationCard(
          data: notification,
        ),
      ),
    );
  }

  void markNotificationAsRead(String id) {
    NotificationService service = NotificationService();
    service.markNotificationAsRead(id);
  }

  void markAllNotificationAsRead() {
    NotificationService service = NotificationService();
    service.markAllNotificationAsRead();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
