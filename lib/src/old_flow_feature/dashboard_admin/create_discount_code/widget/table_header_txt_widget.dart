import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TableHeaderTxtWidget extends StatelessWidget {
  const TableHeaderTxtWidget(
    this.text, {
    super.key,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return AppText(
      text,
      textAlign: TextAlign.right,
      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.txtPrimaryColor,
            fontWeight: FontWeight.w500,
          ),
    );
  }
}
