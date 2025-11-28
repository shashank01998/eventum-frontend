import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TopTitleValueContainer extends StatelessWidget {
  const TopTitleValueContainer({
    super.key,
    required this.isUp,
    required this.title,
    required this.value,
    required this.growthPercentage,
    required this.bgColor,
  });

  final bool isUp;
  final String title, value, growthPercentage;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      showShadow: false,
      bgColor: bgColor,
      width: 210,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          AppText(
            title,
            textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.txtPrimaryColor,
                  fontSize: 12,
                ),
          ),
          gapH12,
          AppText(
            value,
            textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH12,
          Visibility(
            visible: growthPercentage.isNotEmpty,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AppText(
                  '${isUp ? '+' : '-'}${growthPercentage}',
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color:
                            isUp ? AppColors.successColor : AppColors.errorColor,
                        fontSize: 12,
                      ),
                ),
                gapW4,
                isUp
                    ? const Icon(
                        Icons.trending_up,
                        color: AppColors.successColor,
                        size: 18,
                      )
                    : const Icon(
                        Icons.trending_down,
                        color: AppColors.errorColor,
                        size: 18,
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
