import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/notification_list_tile.dart';
import 'package:flutter/material.dart';

class NotificationListWidget extends StatelessWidget {
  NotificationListWidget({super.key});

  final List<NotificationItem> notifications = [
    NotificationItem(
        icon: Icons.person,
        title: 'New user registered',
        time: '39 minutes ago'),
    NotificationItem(
        icon: Icons.person,
        title: 'New user registered',
        time: '39 minutes ago'),
    NotificationItem(
        icon: Icons.person,
        title: 'New user registered',
        time: '39 minutes ago'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Notifications',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.txtPrimaryColor,
            ),
          ),
          ...notifications
              .map((notification) =>
                  NotificationTile(notification: notification))
              .toList(),
        ],
      ),
    );
  }
}
