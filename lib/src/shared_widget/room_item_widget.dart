import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/offer_price_txt.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';

class RoomItemWidget extends StatelessWidget {
  const RoomItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppContainer(
              child: Icon(
                Icons.bedroom_parent_outlined,
              ),
            ),
            gapW8,
            PriceTxtWidget(
              price: '₹6999',
              abbr: ' + ₹729 / night',
            ),
            Expanded(child: SizedBox.shrink()),
            OfferPriceTxt(price: '₹8999'),
            gapW8,
            AppText('12% off discount'),
            gapW8,
            AppButton(
              'Book',
              onPressed: () {},
            ),
          ],
        ),
        gapH12,
        AppText(
          'Standard Twin Room',
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH8,
        Wrap(
          direction: Axis.horizontal,
          runSpacing: Sizes.p8,
          spacing: Sizes.p8,
          children: [
            iconText(context, '2 twin beds', Icons.bed_outlined),
            iconText(context, 'Free breakfast', Icons.check_circle_outline),
            iconText(context, '215 sq. ft.', Icons.bedroom_parent_outlined),
          ],
        )
      ],
    ));
  }

  Widget iconText(BuildContext context, String txt, IconData iconData) {
    return AppText(
      txt,
      icon: Icon(
        iconData,
        color: AppColors.txtSecondaryColor,
      ),
      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.txtSecondaryColor,
          ),
    );
  }
}
