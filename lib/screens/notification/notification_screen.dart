import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/components/notification/notification_card.dart';
import 'package:e_commerce/models/notification_data.dart';
import 'package:e_commerce/services/notification_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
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
      fetchData(pageKey).then((data) {
        _pagingController.appendPage(data, pageKey + 1);
      }).catchError((error) {
        _pagingController.error = error;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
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
                  style: TextStyle(color: theme.buttonTheme.colorScheme?.primary),
                ))
          ],
        ),
        body: PagedListView(
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<NotificationData>(
              itemBuilder: (context, notification, index) =>
                  buildSlidableCards(notification, index, theme)),
        ));
  }

  Widget buildSlidableCards(
      NotificationData notification, int index, ThemeData theme) {
    return Slidable(
      child: NotificationCard(
        data: notification,
      ),
      endActionPane: ActionPane(
        motion: ScrollMotion(),
        children: [
          notification.isRead
              ? Container()
              : SlidableAction(
                  onPressed: (context) {
                    setState(() {
                      notification.isRead = true;
                      markNotificationAsRead(notification.id);
                    });
                  },
                  backgroundColor: theme.primaryColor,
                  foregroundColor: theme.colorScheme.secondary,
                  icon: Icons.mark_email_read_outlined,
                  label: 'read'.tr(),
                ),
          SlidableAction(
            onPressed: (context) {
              setState(() {
                _pagingController.itemList?.removeAt(index);
                removeNotification(notification.id);
              });
            },
            backgroundColor: theme.colorScheme.error,
            foregroundColor: theme.colorScheme.secondary,
            icon: Icons.delete,
            label: 'delete'.tr(),
          ),
        ],
      ),
    );
  }

  void removeNotification(String id) {
    NotificationService service = NotificationService();
    service.removeNotification(id);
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
