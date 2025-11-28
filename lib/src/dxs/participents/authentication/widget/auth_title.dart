import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AuthTitle extends StatelessWidget {
  const AuthTitle(
    this.title, {
    super.key,
    this.isPrimary = true,
  });

  final String title;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return AppText(
      title,
      textStyle: isPrimary
          ? Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.txtPrimaryColor,
              )
          : Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
    );
  }
}
