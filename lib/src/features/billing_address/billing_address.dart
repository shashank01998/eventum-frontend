import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/component/order_price_summary.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/booking_confirmation/booking_confirmation_page.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BillingAddressPage extends StatelessWidget {
  const BillingAddressPage({super.key});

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
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.p16,
                                  vertical: Sizes.p12,
                                ),
                                child: Column(
                                  children: [
                                    gapH24,
                                    Align(
                                      alignment: Alignment.topLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: Sizes.p12),
                                        child: AppText(
                                          'BILLING ADDRESS',
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(
                                                color:
                                                    AppColors.txtSecondaryColor,
                                              ),
                                        ),
                                      ),
                                    ),
                                    gapH8,
                                    AppContainer(
                                      padding: const EdgeInsets.all(Sizes.p12),
                                      child: Row(
                                        children: [
                                          Switch(
                                            value: false,
                                            onChanged: (value) {},
                                          ),
                                          gapW8,
                                          Expanded(
                                            child: AppText(
                                              'Add GST details to claim tax benefits',
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    gapH24,
                                    Align(
                                      alignment: Alignment.topLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: Sizes.p12),
                                        child: AppText(
                                          'BILLING ADDRESS',
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(
                                                color:
                                                    AppColors.txtSecondaryColor,
                                              ),
                                        ),
                                      ),
                                    ),
                                    gapH8,
                                    AppContainer(
                                      child: Column(
                                        children: [
                                          AppText(
                                            'Select the address that matches your card or payment method.',
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: AppColors
                                                      .txtSecondaryColor,
                                                ),
                                          ),
                                          gapH24,
                                          AppTextField(
                                            hintText: 'Country',
                                            controller: TextEditingController(),
                                          ),
                                          gapH24,
                                          AppTextField(
                                            hintText: 'Full name',
                                            controller: TextEditingController(),
                                          ),
                                          gapH24,
                                          AppTextField(
                                            hintText: 'Address Line 1',
                                            controller: TextEditingController(),
                                          ),
                                          gapH24,
                                          AppTextField(
                                            hintText: 'Address Line 2',
                                            controller: TextEditingController(),
                                          ),
                                          gapH24,
                                          AppTextField(
                                            hintText: 'State',
                                            controller: TextEditingController(),
                                          ),
                                          gapH24,
                                          Row(
                                            children: [
                                              Expanded(
                                                  child: AppTextField(
                                                hintText: 'City',
                                                controller:
                                                    TextEditingController(),
                                              )),
                                              gapW16,
                                              Expanded(
                                                  child: AppTextField(
                                                hintText: 'PIN Code',
                                                controller:
                                                    TextEditingController(),
                                              )),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    gapH24,
                                    Align(
                                      alignment: Alignment.topLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: Sizes.p12,
                                        ),
                                        child: AppText(
                                          'HOW WOULD YOU LIKE TO PAY?',
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(
                                                color:
                                                    AppColors.txtSecondaryColor,
                                              ),
                                        ),
                                      ),
                                    ),
                                    gapH12,
                                    AppContainer(
                                      padding: EdgeInsets.zero,
                                      child: Column(
                                        children: [
                                          ListTile(
                                            leading: Container(
                                              clipBehavior: Clip.antiAlias,
                                              decoration: ShapeDecoration(
                                                color: const Color(0xFFFAFAFA),
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8)),
                                              ),
                                              child: const Icon(
                                                Icons.credit_card,
                                                color: Color(0xFF303030),
                                              ),
                                            ),
                                            title: const AppText(
                                                'Credit or Debit card'),
                                            trailing: Radio(
                                              value: true,
                                              onChanged: (value) {},
                                              groupValue: true,
                                            ),
                                          ),
                                          const Divider(),
                                          Padding(
                                            padding:
                                                const EdgeInsets.all(Sizes.p16),
                                            child: Column(
                                              children: [
                                                AppTextField(
                                                  labelText: 'Card number',
                                                  hintText: '0000 0000 0000 ',
                                                  controller:
                                                      TextEditingController(),
                                                ),
                                                gapH16,
                                                AppTextField(
                                                  labelText: 'Name on card',
                                                  hintText: 'Enter here',
                                                  controller:
                                                      TextEditingController(),
                                                ),
                                                gapH16,
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: AppTextField(
                                                        labelText:
                                                            'Expiration date',
                                                        hintText: 'mm/yy',
                                                        controller:
                                                            TextEditingController(),
                                                      ),
                                                    ),
                                                    gapW16,
                                                    Expanded(
                                                      child: AppTextField(
                                                        labelText:
                                                            'Security number',
                                                        hintText: 'CVV',
                                                        controller:
                                                            TextEditingController(),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    gapH8,
                                  ],
                                ),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                  ),
                ),
                BottomPriceWidget(
                  price: '',
                  item: '',
                  showSkip: true,
                  onProceedPresses: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BookingConfirmationPage(),
                      ),
                    );
                  },
                )
              ],
            )
          : Column(
              children: [
                Container(height: 1),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(Sizes.p16),
                  child: Row(
                    children: [
                      AppText(
                        'Summary',
                        textStyle:
                            Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                      ),
                      const Expanded(child: SizedBox.shrink()),
                      AppText(
                        '₹14,519 · 4 items',
                        textStyle:
                            Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                      const Icon(Icons.arrow_drop_down)
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Sizes.p16,
                      vertical: Sizes.p12,
                    ),
                    child: Column(
                      children: [
                        gapH24,
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: Sizes.p12),
                            child: AppText(
                              'BILLING ADDRESS',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: AppColors.txtSecondaryColor,
                                  ),
                            ),
                          ),
                        ),
                        gapH8,
                        AppContainer(
                          padding: const EdgeInsets.all(Sizes.p12),
                          child: Row(
                            children: [
                              Switch(
                                value: false,
                                onChanged: (value) {},
                              ),
                              gapW8,
                              Expanded(
                                child: AppText(
                                  'Add GST details to claim tax benefits',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(),
                                ),
                              )
                            ],
                          ),
                        ),
                        gapH24,
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: Sizes.p12),
                            child: AppText(
                              'BILLING ADDRESS',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: AppColors.txtSecondaryColor,
                                  ),
                            ),
                          ),
                        ),
                        gapH8,
                        AppContainer(
                          child: Column(
                            children: [
                              AppText(
                                'Select the address that matches your card or payment method.',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                    ),
                              ),
                              gapH24,
                              AppTextField(
                                hintText: 'Country',
                                controller: TextEditingController(),
                              ),
                              gapH24,
                              AppTextField(
                                hintText: 'Full name',
                                controller: TextEditingController(),
                              ),
                              gapH24,
                              AppTextField(
                                hintText: 'Address Line 1',
                                controller: TextEditingController(),
                              ),
                              gapH24,
                              AppTextField(
                                hintText: 'Address Line 2',
                                controller: TextEditingController(),
                              ),
                              gapH24,
                              AppTextField(
                                hintText: 'State',
                                controller: TextEditingController(),
                              ),
                              gapH24,
                              Row(
                                children: [
                                  Expanded(
                                      child: AppTextField(
                                    hintText: 'City',
                                    controller: TextEditingController(),
                                  )),
                                  gapW16,
                                  Expanded(
                                      child: AppTextField(
                                    hintText: 'PIN Code',
                                    controller: TextEditingController(),
                                  )),
                                ],
                              ),
                            ],
                          ),
                        ),
                        gapH24,
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: Sizes.p12,
                            ),
                            child: AppText(
                              'HOW WOULD YOU LIKE TO PAY?',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: AppColors.txtSecondaryColor,
                                  ),
                            ),
                          ),
                        ),
                        gapH12,
                        AppContainer(
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: [
                              ListTile(
                                leading: Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: ShapeDecoration(
                                    color: const Color(0xFFFAFAFA),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                                  child: const Icon(
                                    Icons.credit_card,
                                    color: Color(0xFF303030),
                                  ),
                                ),
                                title: const AppText('Credit or Debit card'),
                                trailing: Radio(
                                  value: true,
                                  onChanged: (value) {},
                                  groupValue: true,
                                ),
                              ),
                              const Divider(),
                              Padding(
                                padding: const EdgeInsets.all(Sizes.p16),
                                child: Column(
                                  children: [
                                    AppTextField(
                                      labelText: 'Card number',
                                      hintText: '0000 0000 0000 ',
                                      controller: TextEditingController(),
                                    ),
                                    gapH16,
                                    AppTextField(
                                      labelText: 'Name on card',
                                      hintText: 'Enter here',
                                      controller: TextEditingController(),
                                    ),
                                    gapH16,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: AppTextField(
                                            labelText: 'Expiration date',
                                            hintText: 'mm/yy',
                                            controller: TextEditingController(),
                                          ),
                                        ),
                                        gapW16,
                                        Expanded(
                                          child: AppTextField(
                                            labelText: 'Security number',
                                            hintText: 'CVV',
                                            controller: TextEditingController(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        gapH8,
                      ],
                    ),
                  ),
                ),
                BottomPriceWidget(
                  price: '',
                  item: '',
                  showSkip: true,
                  onProceedPresses: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BookingConfirmationPage(),
                      ),
                    );
                  },
                )
              ],
            ),
    );
  }
}
