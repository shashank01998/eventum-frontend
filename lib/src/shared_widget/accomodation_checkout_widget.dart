import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/common_drop_down.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AccomodationCheckoutWidget extends StatelessWidget {
  const AccomodationCheckoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Sizes.p12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'Accommodation (Rooms)',
                  textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                AppText(
                  'The Leela Bhartiya City',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtPrimaryColor,
                        fontWeight: FontWeight.w400,
                      ),
                ),
                gapH12,
                Row(
                  children: [
                    CommonDropDownWidget<String>(
                      items: [
                        DropdownMenuItem(
                          value: '1',
                          child: AppText(
                            '1',
                            textStyle: Theme.of(context).textTheme.bodyMedium,
                          ),
                        )
                      ],
                      value: '1',
                      height: 30,
                      onChanged: (String? value) {},
                    ),
                    gapW8,
                    const Expanded(
                      child: PriceTxtWidget(
                        price: '₹12,000',
                        abbr: '+ ₹2160',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Sizes.p8),
              color: AppColors.dayBgGreyColor,
            ),
            width: 64,
            height: 64,
            child: Icon(
              Icons.emoji_people,
              color: AppColors.greyIconColor,
            ),
          )
        ],
      ),
    );
  }
}
