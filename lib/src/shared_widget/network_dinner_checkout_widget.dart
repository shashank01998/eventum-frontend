import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/common_drop_down.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class NetworkDinnerCheckoutWidget extends StatelessWidget {
  const NetworkDinnerCheckoutWidget(
      {super.key, required this.qty, required this.price, required this.abbr});

  final int qty;
  final String price;
  final String abbr;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'Networking dinner',
                  textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                gapH8,
                AppText(
                  '18th of SEP',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtPrimaryColor,
                        fontWeight: FontWeight.w400,
                      ),
                ),
                gapH12,
              ],
            )),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Sizes.p8),
                color: AppColors.dayBgGreyColor,
              ),
              width: 64,
              height: 64,
              child: Center(
                child: SizedBox(
                  width: 35,
                  height: 24,
                  child: Image.asset('assets/icons/networking_dinner.png'),
                ),
              ),
            )
          ],
        ),
        Row(
          children: [
            Chip(
              label: AppText(
                '${(qty).toString()} Qty',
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
                price: price,
                abbr: abbr,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
