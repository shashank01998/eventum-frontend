import 'package:carousel_slider/carousel_slider.dart';
import 'package:components/common_widget/app_asset_image.dart';
import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/component/progress_stepper_widget.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:components/common_widget/shop_item.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/checkout/checkout_page.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ShoppingDetailsPage extends StatelessWidget {
  const ShoppingDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Sizes.p16),
              child: Center(
                child: SizedBox(
                  width: 1200,
                  child: Column(
                    children: [
                      Visibility(
                        visible: isMobile,
                        child: const Column(
                          children: [
                            ProgressStepperWidget(
                              title: 'Back to Shop',
                              step: 'STEP 3/3',
                              pageName: 'Shop',
                            ),
                            gapH8,
                          ],
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Visibility(
                            visible: !isMobile,
                            child: Row(
                              children: [
                                thumbList(context),
                                gapW16,
                              ],
                            ),
                          ),
                          Expanded(child: imageContainer(context)),
                          gapW16,
                          Visibility(
                            visible: MediaQuery.of(context).size.width > 950,
                            child: Expanded(
                              child: itemDetails(context),
                            ),
                          ),
                        ],
                      ),
                      Visibility(
                        visible: MediaQuery.of(context).size.width < 950,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            gapH64,
                            itemDetails(context),
                          ],
                        ),
                      ),
                      gapH64,
                      mightLikeList(context),
                    ],
                  ),
                ),
              ),
            ),
          ),
          BottomPriceWidget(
            price: '₹3499',
            item: '4 Item',
            showSkip: true,
            onSkipPressed: () {},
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

  Widget thumbList(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 600,
      child: ListView.separated(
        itemBuilder: (context, index) {
          return const AppContainer(
            padding: EdgeInsets.zero,
            child: AppAssetImage(
              name: 'assets/dummy/shop_img.png',
            ),
          );
        },
        separatorBuilder: (_, __) => gapH16,
        itemCount: 4,
      ),
    );
  }

  Widget imageContainer(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);

    return isMobile
        ? SizedBox(
            width: double.maxFinite,
            height: 350,
            child: Stack(
              children: [
                ListView.separated(
                  itemCount: 15,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (
                    BuildContext context,
                    int itemIndex,
                  ) =>
                      AppAssetImage(
                    name: 'assets/dummy/shop_img.png',
                    boxFit: BoxFit.cover,
                    width: MediaQuery.of(context).size.width - 150,
                    height: 330,
                  ),
                  separatorBuilder: (_, __) => gapW16,
                ),
                const Align(
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Card(
                        shape: CircleBorder(),
                        child: Icon(Icons.chevron_left),
                      ),
                      Card(
                        shape: CircleBorder(),
                        child: Icon(Icons.chevron_right),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        : const AppContainer(
            padding: EdgeInsets.zero,
            height: 600,
            child: AppAssetImage(
              name: 'assets/dummy/shop_img.png',
              boxFit: BoxFit.cover,
            ),
          );
  }

  Widget itemDetails(BuildContext context) {
    return AppContainer(
      padding: const EdgeInsets.symmetric(
          horizontal: Sizes.p24, vertical: Sizes.p32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'Shape up tee',
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH8,
          AppText(
            'Round out your wardrobe with a tee that looks good on all shapes and sizes.',
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.txtSecondaryColor,
                ),
          ),
          gapH24,
          const PriceTxtWidget(
            price: 'MRP: ₹1499',
            abbr: ' Inclusive of taxes',
          ),
          gapH32,
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  hintText: 'Select Size',
                  labelText: 'Select Size',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextField(
                  hintText: 'Quantity',
                  labelText: 'Quantity',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppButton(
                  'Add to bag',
                  onPressed: () {},
                ),
              ),
            ],
          ),
          gapH24,
          Container(
            width: double.maxFinite,
            decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Sizes.p8),
                ),
                color: const Color(0xFFE5F6FD)),
            padding: const EdgeInsets.all(Sizes.p16),
            child: const Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Color(0xFF0288D1),
                ),
                gapW8,
                Expanded(
                  child: AppText('This is included in the conference kit.'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget mightLikeList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'Best selling item',
          textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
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
      ],
    );
  }
}
