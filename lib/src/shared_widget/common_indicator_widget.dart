import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CommonIndicatorWidget extends StatelessWidget {
  const CommonIndicatorWidget({
    super.key,
    required this.isActive,
    required this.isDone,
    required this.title,
    required this.number,
  });

  final bool isActive;
  final bool isDone;
  final String title;
  final String number;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: !isActive ? Colors.white : AppColors.secondaryColor,
            border: isActive
                ? null
                : isDone
                    ? Border.all(
                        color: AppColors.secondaryColor,
                        width: 1,
                      )
                    : Border.all(
                        color: Colors.grey,
                        width: 1,
                      ),
          ),
          child: Center(
            child: isDone
                ? const Icon(
                    Icons.check,
                    color: AppColors.secondaryColor,
              size: 18,
                  )
                : AppText(
                    number,
                    textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: isActive
                              ? Colors.white
                              : AppColors.txtSecondaryColor,
                          fontWeight: FontWeight.w400,
                        ),
                  ),
          ),
        ),
        gapW8,
        AppText(
          title,
          textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        )
      ],
    );
  }
}
