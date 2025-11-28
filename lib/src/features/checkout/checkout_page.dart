import 'package:components/common_widget/adon_list_item.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/cart_item_widget.dart';
import 'package:components/common_widget/component/order_price_summary.dart';
import 'package:components/common_widget/component/progress_stepper_widget.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/billing_address/billing_address.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: AppColors.bgGreyColor,
      body: isDesktop
          ? Column(
              children: [
                Expanded(
                    child: Center(
                  child: SizedBox(
                    width: 1200,
                    child: SingleChildScrollView(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(Sizes.p16),
                                  child: ListView.separated(
                                    itemBuilder: (context, index) {
                                      return Container(
                                          clipBehavior: Clip.antiAlias,
                                          decoration: ShapeDecoration(
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          Sizes.p8)),
                                              color: Colors.white),
                                          child: const CartItemWidget());
                                    },
                                    shrinkWrap: true,
                                    physics: const ClampingScrollPhysics(),
                                    separatorBuilder: (_, __) => gapH16,
                                    itemCount: 3,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: Sizes.p16,
                                    vertical: Sizes.p16,
                                  ),
                                  child: AppText(
                                    'You might also like',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.txtPrimaryColor,
                                        ),
                                  ),
                                ),
                                gapH16,
                                ListView.separated(
                                  shrinkWrap: true,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16),
                                  physics: const ClampingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return const AdOnListItem(
                                      adOnAssets: 'assets/icons/adon.svg',
                                    );
                                  },
                                  separatorBuilder: (_, __) => gapH16,
                                  itemCount: 3,
                                )
                              ],
                            ),
                          ),
                          gapW16,
                          SizedBox(
                            width: 400,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                  Sizes.p8, Sizes.p16, Sizes.p16, Sizes.p16),
                              child: AppContainer(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        Sizes.p24,
                                        Sizes.p24,
                                        Sizes.p24,
                                        Sizes.p4,
                                      ),
                                      child: AppText(
                                        'ORDER SUMMARY',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color:
                                                  AppColors.txtSecondaryColor,
                                            ),
                                      ),
                                    ),
                                    const OrderPriceSummaryWidget(gst: 9,),
                                    gapH48,
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )),
                BottomPriceWidget(
                  price: '₹14,519',
                  item: '4 item',
                  onProceedPresses: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BillingAddressPage(),
                      ),
                    );
                  },
                )
              ],
            )
          : Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Sizes.p16,
                    vertical: Sizes.p12,
                  ),
                  child: ProgressStepperWidget(
                    title: '3 ITEMS IN BAG',
                    step: 'STEP 4 / 4',
                    pageName: 'Checkout',
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: Sizes.p16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          color: Colors.white,
                          child: ListView.separated(
                            itemBuilder: (context, index) {
                              return const CartItemWidget();
                            },
                            shrinkWrap: true,
                            physics: const ClampingScrollPhysics(),
                            separatorBuilder: (_, __) => const Divider(),
                            itemCount: 3,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            Sizes.p24,
                            Sizes.p24,
                            Sizes.p24,
                            Sizes.p4,
                          ),
                          child: AppText(
                            'ORDER SUMMARY',
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                          ),
                        ),
                        const OrderPriceSummaryWidget(gst: 9,),
                        gapH48,
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Sizes.p16,
                            vertical: Sizes.p16,
                          ),
                          child: AppText(
                            'You might also like',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.txtPrimaryColor,
                                ),
                          ),
                        ),
                        gapH16,
                        ListView.separated(
                          shrinkWrap: true,
                          padding:
                              const EdgeInsets.symmetric(horizontal: Sizes.p16),
                          physics: const ClampingScrollPhysics(),
                          itemBuilder: (context, index) {
                            return const AdOnListItem(
                              adOnAssets: 'assets/icons/adon.svg',
                            );
                          },
                          separatorBuilder: (_, __) => gapH16,
                          itemCount: 3,
                        )
                      ],
                    ),
                  ),
                ),
                BottomPriceWidget(
                  price: '₹14,519',
                  item: '4 item',
                  onProceedPresses: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BillingAddressPage(),
                      ),
                    );
                  },
                )
              ],
            ),
    );
  }
}
