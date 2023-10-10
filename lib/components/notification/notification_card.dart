import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/notification_data.dart';
import 'package:e_commerce/services/notification_service.dart';
import 'package:flutter/material.dart';

class NotificationCard extends StatefulWidget {
  final NotificationData data;

  const NotificationCard({super.key, required this.data});

  @override
  State<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard> {
  void remove() {
    NotificationService service = NotificationService();
    service.removeNotification(widget.data.id);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
          color: widget.data.isRead
              ? theme.scaffoldBackgroundColor
              : theme.colorScheme.inverseSurface),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 8.0,
              height: 8.0,
              decoration: widget.data.isRead
                  ? null
                  : BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),
            ),
            SizedBox(
              width: 8,
            ),
            CircleAvatar(
              backgroundColor: theme.colorScheme.secondaryContainer,
              child: ClipOval(
                  child:
                      CachedImage(url: widget.data.image, fit: BoxFit.contain)),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.data.title,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(widget.data.body)
                ],
              ),
            ),
            Text(widget.data.date)
          ],
        ),
      ),
    );
  }
}
