import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/component/progress_stepper_widget.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:components/common_widget/shop_item.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/checkout/checkout_page.dart';
import 'package:eventum_app/src/features/shopping/shopping_details_page.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ShoppingPage extends StatelessWidget {
  const ShoppingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(
        title: const LogoAppBar(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Sizes.p16,
              vertical: Sizes.p12,
            ),
            child: ProgressStepperWidget(
              title: 'CHOOSE ANY ITEM',
              step: 'STEP 3 / 3',
              pageName: 'Shop',
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(Sizes.p16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      'Best selling item',
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                    gapH16,
                    SizedBox(
                      height: 275,
                      child: ListView.separated(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return const ShopItem();
                        },
                        separatorBuilder: (_, __) => gapW16,
                        itemCount: 4,
                      ),
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4, // number of items in each row
                              mainAxisSpacing: 8.0, // spacing between rows
                              crossAxisSpacing: 8.0, // spacing between columns
                              childAspectRatio: 2 / 3),
                      padding: const EdgeInsets.all(8.0),
                      // padding around the grid
                      itemCount: 9,
                      // total number of items
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const ShoppingDetailsPage(),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Container(
                                  width: double.maxFinite,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(Sizes.p16)),
                                  child: Image.asset(
                                    'assets/dummy/shop_img.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              gapH4,
                              AppText(
                                'Shape up tee',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: AppColors.txtPrimaryColor,
                                    ),
                              ),
                              AppText(
                                '₹1499',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppColors.txtPrimaryColor,
                                    ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          BottomPriceWidget(
            price: '₹12,999',
            item: '2 item',
            showSkip: true,
            onProceedPresses: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CheckoutPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
