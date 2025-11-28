import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class RoomInfoRowWidget extends StatelessWidget {
  const RoomInfoRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppText(
          'Single Occupancy:',
          textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.txtSecondaryColor,
                fontWeight: FontWeight.w400,
              ),
        ),
        gapW4,
        Expanded(
            child: AppText(
          '₹16,780 + ₹3,020 (18% GST)',
          textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
                fontWeight: FontWeight.w400,
              ),
        )),
      ],
    );
  }
}
