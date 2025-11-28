import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppBarTitle extends StatelessWidget {
  const AppBarTitle({
    super.key,
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppColors.txtSecondaryColor,
        ),
        gapW16,
        AppText(
          'UXINDIA25',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
        AppText(
          '/ $title',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
      ],
    );
  }
}
