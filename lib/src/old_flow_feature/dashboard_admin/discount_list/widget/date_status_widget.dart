import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class DateStatusWidget extends StatelessWidget {
  final DateTime date;

  const DateStatusWidget({super.key, required this.date});

  String checkDateStatus(DateTime date) {
    DateTime currentDate = DateTime.now();

    if (date.isBefore(currentDate)) {
      return "Expired";
    } else {
      return "Active";
    }
  }

  @override
  Widget build(BuildContext context) {
    String status = checkDateStatus(date);
    Color textColor =
        status == "Expired" ? AppColors.errorColor : AppColors.txtPrimaryColor;

    return AppText(
      status,
      textStyle: TextStyle(
        color: textColor,
      ),
    );
  }
}
