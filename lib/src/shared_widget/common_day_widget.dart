import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CommonDayWidget extends StatelessWidget {
  const CommonDayWidget({
    super.key,
    required this.dayCount,
  });

  final int dayCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      //padding: const EdgeInsets.all(Sizes.p12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Sizes.p8),
        color: AppColors.dayBgGreyColor,
      ),
      width: 64,
      height: 64,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppText(
            dayCount.toString(),
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.txtPrimaryColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
          AppText(
            dayCount>1?'Days':'Day',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.txtPrimaryColor,
                  fontWeight: FontWeight.w400,
                ),
          ),
        ],
      ),
    );
  }
}
