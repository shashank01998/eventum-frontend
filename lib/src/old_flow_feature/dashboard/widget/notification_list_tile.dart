import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';

class NotificationTile extends StatelessWidget {
  final NotificationItem notification;

  const NotificationTile({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(notification.icon, color: const Color(0xFF707070)),
      title: Text(
        notification.title,
        maxLines: 1,
      ),
      subtitle:
          Text(notification.time, style: const TextStyle(color: Colors.grey)),
      contentPadding: EdgeInsets.zero,
      titleTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.txtPrimaryColor,
            fontSize: 12,
          ),
      subtitleTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.txtSecondaryColor,
            fontSize: 10,
          ),
      minVerticalPadding: 0,
      minLeadingWidth: 8,
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
    );
  }
}

class NotificationItem {
  final IconData icon;
  final String title;
  final String time;

  NotificationItem({
    required this.icon,
    required this.title,
    required this.time,
  });
}
