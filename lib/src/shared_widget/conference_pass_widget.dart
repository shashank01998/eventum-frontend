import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/common_drop_down.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ConferencePassWidget extends StatelessWidget {
  const ConferencePassWidget({
    super.key,
    required this.title,
    required this.date,
    required this.day,
    required this.price,
    required this.gstPrice,
    required this.dropDownValue,
    this.padding,
  });

  final String title;
  final String date;
  final int day;
  final String price;
  final String gstPrice;
  final String dropDownValue;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.all(Sizes.p12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    title,
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                  gapH8,
                  AppText(
                    date,
                    textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.txtPrimaryColor,
                          fontWeight: FontWeight.w400,
                        ),
                  ),
                  gapH12,
                ],
              )),
              CommonDayWidget(dayCount: day)
            ],
          ),
          Row(
            children: [
              Chip(
                label: AppText(
                  '${(dropDownValue).toString()} Qty',
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.infoTxtColor,
                      ),
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                    side: const BorderSide(color: Color(0xFFE5F6FD))),
                backgroundColor: const Color(0xFFE5F6FD),
                padding: const EdgeInsets.symmetric(
                    horizontal: Sizes.p8, vertical: Sizes.p4),
              ),
              gapW8,
              Expanded(
                child: PriceTxtWidget(
                  price: '$price',
                  abbr: '+ $gstPrice',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
