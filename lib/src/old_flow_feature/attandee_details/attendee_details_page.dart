import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/common_drop_down.dart';
import 'package:components/common_widget/component/order_price_summary.dart';
import 'package:components/common_widget/info_view.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/extension/format_price_extension.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/gst_model.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/shared_widget/attendee_item_widget.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendeeDetailsPage extends StatefulWidget {
  const AttendeeDetailsPage({super.key});

  @override
  State<AttendeeDetailsPage> createState() => _AttendeeDetailsPageState();
}

class _AttendeeDetailsPageState extends State<AttendeeDetailsPage> {
  bool isDesktop = true;

  final organizationCtr = TextEditingController();
  final organizationAddressCtr = TextEditingController();

  final gstCtr = TextEditingController();

  final controller = Get.find<EventDetailsController>();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    setData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      body: isDesktop ? desktopBody(context) : mobileBody(context),
    );
  }

  Widget desktopBody(BuildContext context) {
    return GetBuilder<EventDetailsController>(builder: (controller) {
      return Column(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                  width: 1200,
                  child: ListView(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: Sizes.p16),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  list(),
                                  gapH24,
                                  AppText(
                                    'INVOICE',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: AppColors.txtSecondaryColor,
                                        ),
                                  ),
                                  gapH12,
                                  AppContainer(
                                    showShadow: false,
                                    padding: EdgeInsets.zero,
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(Sizes.p16),
                                          child: Row(
                                            children: [
                                              Theme(
                                                data: ThemeData(
                                                  useMaterial3: false,
                                                ),
                                                child: Switch(
                                                  value: controller.gstSwitch,
                                                  onChanged: (value) {
                                                    controller.gstSwitch = value;
                                                    controller.update();
                                                  },
                                                  activeColor:
                                                      AppColors.primaryColor,
                                                ),
                                              ),
                                              gapW8,
                                              AppText(
                                                'Raise invoice on our Organization and I will provide GST details',
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                      color: AppColors
                                                          .txtPrimaryColor,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        gapH4,
                                        const Divider(height: 1),
                                        Visibility(
                                          visible: controller.gstSwitch,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: Sizes.p24,vertical: Sizes.p16),
                                            child: Form(
                                              key: formKey,
                                              child: Column(
                                                children: [
                                                  Align(
                                                    alignment: Alignment.topLeft,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                        left: Sizes.p12,
                                                        bottom: Sizes.p16,
                                                        top: Sizes.p16,
                                                      ),
                                                      child: AppText(
                                                        'Enter your GST details',
                                                        textStyle:
                                                            Theme.of(context)
                                                                .textTheme
                                                                .bodyLarge
                                                                ?.copyWith(
                                                                  color: AppColors
                                                                      .txtPrimaryColor,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: Sizes.p16),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child:
                                                                  AppTextFormField(
                                                                labelText:
                                                                    'Organization Name',
                                                                hintText:
                                                                    'Enter here',
                                                                //controller: organizationCtr,
                                                                validator: (value) =>
                                                                    controller
                                                                        .validateOrganization(
                                                                            value),
                                                                controller:
                                                                    organizationCtr,
                                                              ),
                                                            ),
                                                            gapW16,
                                                            Expanded(
                                                              child:
                                                                  AppTextFormField(
                                                                labelText:
                                                                    'GST Number',
                                                                hintText:
                                                                    'Enter here',
                                                                controller:
                                                                    gstCtr,
                                                                validator: (value) =>
                                                                    controller
                                                                        .validateGST(
                                                                            value),
                                                                // controller: industryCtr,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        gapH24,
                                                        AppTextFormField(
                                                          labelText:
                                                              'Organization address',
                                                          hintText: 'Enter here',
                                                          //controller: organizationCtr,
                                                          validator: (value) =>
                                                              controller
                                                                  .validateOrganizationAddress(
                                                                      value),
                                                          controller:
                                                              organizationAddressCtr,
                                                        ),
                                                        gapH24,
                                                        InfoView(
                                                          leadingIcon: const Icon(
                                                            Icons.info_outline,
                                                            color: AppColors
                                                                .infoColor,
                                                            size: Sizes.p20,
                                                          ),
                                                          titleTxt: AppText(
                                                            'We don\'t validate GST details at our end. Please ensure that you have entered correct details.',
                                                            textStyle:
                                                                Theme.of(context)
                                                                    .textTheme
                                                                    .bodySmall
                                                                    ?.copyWith(
                                                                      color: AppColors
                                                                          .infoTxtColor,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                          ),
                                                          bgColor: AppColors
                                                              .infoBGLightColor,
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  gapH48,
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AppText(
                                    'ORDER SUMMARY',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: AppColors.txtSecondaryColor,
                                        ),
                                  ),
                                  gapH12,
                                  AppContainer(
                                    padding: EdgeInsets.zero,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            Sizes.p24,
                                            Sizes.p16,
                                            Sizes.p24,
                                            Sizes.p16,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                      child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      AppText(
                                                        controller
                                                                .selectedTicket
                                                                ?.ticketName ??
                                                            '',
                                                        textStyle:
                                                            Theme.of(context)
                                                                .textTheme
                                                                .bodyLarge
                                                                ?.copyWith(
                                                                  color: AppColors
                                                                      .txtPrimaryColor,
                                                                ),
                                                      ),
                                                      gapH8,
                                                      AppText(
                                                        controller
                                                            .getDescriptionDateText(
                                                                controller
                                                                    .selectedTicket!),
                                                        textStyle: Theme.of(
                                                                context)
                                                            .textTheme
                                                            .labelSmall
                                                            ?.copyWith(
                                                                color: AppColors
                                                                    .txtSecondaryColor,
                                                                fontSize:
                                                                    Sizes.p12),
                                                      ),
                                                      gapH8,
                                                    ],
                                                  )),
                                                  CommonDayWidget(
                                                    dayCount: controller
                                                        .getDaysToShow(
                                                            ticket: controller
                                                                .selectedTicket),
                                                  )
                                                ],
                                              ),
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Chip(
                                                    label: AppText(
                                                      '${(controller.selectedTicket?.selectedTicketCount ?? 1).toString()} Qty',
                                                      textStyle:
                                                          Theme.of(context)
                                                              .textTheme
                                                              .labelLarge
                                                              ?.copyWith(
                                                                color: AppColors
                                                                    .infoTxtColor,
                                                              ),
                                                    ),
                                                    shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(100),
                                                        side: const BorderSide(
                                                            color: Color(
                                                                0xFFE5F6FD))),
                                                    backgroundColor:
                                                        const Color(0xFFE5F6FD),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: Sizes.p8,
                                                        vertical: Sizes.p4),
                                                  ),
                                                  gapW8,
                                                  Expanded(
                                                    child: PriceTxtWidget(
                                                      price:
                                                          '${controller.selectedTicket?.price.toDouble().formatPrice()}',
                                                      abbr:
                                                          '+ ${controller.getGst(price: (controller.selectedTicket?.price ?? 1).toDouble()).formatPrice()}',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Divider(
                                          height: 1,
                                        ),
                                         Visibility(
                                          visible: controller.getNetworkingQty() != 0,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.fromLTRB(
                                                  Sizes.p24,
                                                  Sizes.p16,
                                                  Sizes.p24,
                                                  Sizes.p16,
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        Expanded(child: Column( crossAxisAlignment:
                                                        CrossAxisAlignment.start,children: [
                                                          AppText(
                                                            'Networking dinner',
                                                            textStyle:
                                                            Theme.of(context)
                                                                .textTheme
                                                                .bodyLarge
                                                                ?.copyWith(
                                                              color: AppColors
                                                                  .txtPrimaryColor,
                                                            ),
                                                          ),
                                                          gapH8,
                                                          AppText(
                                                            '18th of SEP',
                                                            textStyle: Theme.of(
                                                                context)
                                                                .textTheme
                                                                .labelSmall
                                                                ?.copyWith(
                                                                color: AppColors
                                                                    .txtSecondaryColor,
                                                                fontSize:
                                                                Sizes.p12),
                                                          ),
                                                          gapH8,
                                                        ],)),
                                                        Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                            BorderRadius.circular(
                                                                Sizes.p8),
                                                            color:
                                                            AppColors.dayBgGreyColor,
                                                          ),
                                                          width: 64,
                                                          height: 64,
                                                          child: Center(
                                                            child: SizedBox(
                                                              width: 35,height: 24,
                                                              child: Image.asset(
                                                                'assets/icons/networking_dinner.png',
                                                              ),
                                                            ),
                                                          ),
                                                        )

                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .center,
                                                      children: [
                                                        Chip(
                                                          label: AppText(
                                                            '${controller.getNetworkingQty().toString()} Qty',
                                                            textStyle:
                                                            Theme.of(context)
                                                                .textTheme
                                                                .labelLarge
                                                                ?.copyWith(
                                                              color: AppColors
                                                                  .infoTxtColor,
                                                            ),
                                                          ),
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                              BorderRadius
                                                                  .circular(100),
                                                              side: const BorderSide(
                                                                  color: Color(
                                                                      0xFFE5F6FD))),
                                                          backgroundColor:
                                                          const Color(0xFFE5F6FD),
                                                          padding: const EdgeInsets
                                                              .symmetric(
                                                              horizontal: Sizes.p8,
                                                              vertical: Sizes.p4),
                                                        ),
                                                        gapW8,
                                                        Expanded(
                                                          child: PriceTxtWidget(
                                                            price: controller.addOns.first.price.toDouble().formatPrice(),
                                                            abbr: '+ ${controller.getGst(price: (controller.addOns.first.price ?? 1).toDouble()).formatPrice()}',
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const Divider(
                                                height: 1,
                                              ),
                                            ],
                                          ),
                                        ),
                                        gapH16,
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: Sizes.p16,
                                            top: Sizes.p8,
                                            right: Sizes.p16,
                                          ),
                                          child: participantsRow(context),
                                        ),
                                        OrderPriceSummaryWidget(
                                          subTotal: controller
                                              .getSubtotal()
                                              .formatPrice(),
                                          gatewayFee: controller
                                              .getGatewayFee()
                                              .formatPrice(),
                                          gst:
                                              controller.getGst(),
                                          totalAmount: controller
                                              .getTotal()
                                              .formatPrice(),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                              Sizes.p24,
                                              Sizes.p24,
                                              Sizes.p24,
                                              Sizes.p24),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: previousBtn(),
                                              ),
                                              gapW16,
                                              Expanded(
                                                child: continueBtn(),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  //  networkDinnerBox(context),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                      gapH48,
                      gapH48,
                    ],
                  )),
            ),
          ),
        ],
      );
    });
  }

  Widget mobileBody(BuildContext context) {
    return GetBuilder<EventDetailsController>(builder: (controller) {
      return ListView(
        children: [
          list(),
          gapH16,
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Sizes.p16, Sizes.p16, Sizes.p16, Sizes.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'INVOICE',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtSecondaryColor,
                      ),
                ),
                gapH12,
                AppContainer(
                  showShadow: false,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Theme(
                            data: ThemeData(
                              useMaterial3: false,
                            ),
                            child: Switch(
                              value: controller.gstSwitch,
                              onChanged: (value) {
                                controller.gstSwitch = value;
                                controller.update();
                              },
                              activeColor: AppColors.primaryColor,
                            ),
                          ),
                          gapW8,
                          Expanded(
                            child: AppText(
                              'Raise invoice on our Organization and I will provide GST details',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.txtPrimaryColor,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      gapH4,
                      Visibility(
                        visible: controller.gstSwitch,
                        child: Column(
                          children: [
                            const Divider(height: 1),
                            Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: Sizes.p12,
                                  bottom: Sizes.p16,
                                  top: Sizes.p16,
                                ),
                                child: AppText(
                                  'Enter your GST details',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        color: AppColors.txtPrimaryColor,
                                      ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.p16),
                              child: Form(
                                key: formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: AppTextFormField(
                                            labelText: 'Organization Name',
                                            hintText: 'Enter here',
                                            //controller: organizationCtr,
                                            validator: (value) => controller
                                                .validateOrganization(value),
                                            controller: organizationCtr,
                                          ),
                                        ),
                                        gapW16,
                                        Expanded(
                                          child: AppTextFormField(
                                            labelText: 'GST Number',
                                            hintText: 'Enter here',
                                            controller: gstCtr,
                                            validator: (value) =>
                                                controller.validateGST(value),
                                            // controller: industryCtr,
                                          ),
                                        ),
                                      ],
                                    ),
                                    gapH12,
                                    AppTextFormField(
                                      labelText: 'Organization address',
                                      hintText: 'Enter here',
                                      //controller: organizationCtr,
                                      validator: (value) => controller
                                          .validateOrganizationAddress(value),
                                      controller: organizationAddressCtr,
                                    ),
                                    gapH24,
                                    InfoView(
                                      leadingIcon: const Icon(
                                        Icons.info_outline,
                                        color: AppColors.infoColor,
                                        size: Sizes.p20,
                                      ),
                                      titleTxt: AppText(
                                        'We don\'t validate GST details at our end. Please ensure that you have entered correct details.',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: AppColors.infoTxtColor,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                      bgColor: AppColors.infoBGLightColor,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Sizes.p16, Sizes.p16, Sizes.p16, Sizes.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  'ORDER SUMMARY',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtSecondaryColor,
                      ),
                ),
                gapH12,
                AppContainer(
                  padding: EdgeInsets.zero,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          Sizes.p16,
                          Sizes.p20,
                          Sizes.p16,
                          Sizes.p20,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    controller.selectedTicket?.ticketName ?? '',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                          color: AppColors.txtPrimaryColor,
                                        ),
                                  ),
                                  AppText(
                                    controller.getDescriptionDateText(
                                        controller.selectedTicket!),
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                            color: AppColors.txtSecondaryColor,
                                            fontSize: Sizes.p12),
                                  ),
                                  gapH8,
                                  Row(
                                    children: [
                                      CommonDropDownWidget<String>(
                                        items: [
                                          DropdownMenuItem(
                                            value: (controller.selectedTicket
                                                        ?.selectedTicketCount ??
                                                    1)
                                                .toString(),
                                            child: AppText(
                                              (controller.selectedTicket
                                                          ?.selectedTicketCount ??
                                                      1)
                                                  .toString(),
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: AppColors
                                                        .txtSecondaryColor,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                            ),
                                          )
                                        ],
                                        value: (controller.selectedTicket
                                                    ?.selectedTicketCount ??
                                                1)
                                            .toString(),
                                        height: 30,
                                      ),
                                      gapW8,
                                      Expanded(
                                        child: PriceTxtWidget(
                                          price:
                                              '${controller.selectedTicket?.price.toDouble().formatPrice()}',
                                          abbr:
                                              '+ ${controller.getGst(price: (controller.selectedTicket?.price ?? 1).toDouble()).formatPrice()}',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            CommonDayWidget(
                              dayCount: controller.getDaysToShow(
                                  ticket: controller.selectedTicket),
                            )
                          ],
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: Sizes.p16,
                          top: Sizes.p8,
                          right: Sizes.p16,
                        ),
                        child: participantsRow(context),
                      ),
                      OrderPriceSummaryWidget(
                        subTotal: controller.getSubtotal().formatPrice(),
                        gatewayFee: controller.getGatewayFee().formatPrice(),
                        gst: controller.getGst(),
                        totalAmount: controller.getTotal().formatPrice(),
                      ),
                      gapH32,
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                            Sizes.p16, 0, Sizes.p16, Sizes.p16),
                        child: Row(
                          children: [
                            Expanded(
                              child: previousBtn(),
                            ),
                            gapW16,
                            Expanded(
                              child: continueBtn(),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          gapH48,
          gapH48,
        ],
      );
    });
  }

  Widget list() {
    return Padding(
      padding: isDesktop
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(
              vertical: Sizes.p16, horizontal: Sizes.p16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'ATTENDEE LIST',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.txtSecondaryColor,
                ),
          ),
          gapH12,
          ListView.separated(
            itemBuilder: (context, index) {
              return AttendeeItemWidget(
                title:
                    'Attendee ${index + 1} ${index == 0 ? '(Primary contact)' : ''}',
                attendeeDetails:
                    controller.selectedTicket?.attendeeDetails[index],
                onSave: (attendeeDetails) {
                  controller.selectedTicket?.attendeeDetails[index] =
                      attendeeDetails;
                  controller.update();
                },
                addOns: controller.addOns,
              );
            },
            separatorBuilder: (_, __) => gapH12,
            itemCount: controller.selectedTicket?.attendeeDetails.length ?? 0,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
          ),
        ],
      ),
    );
  }

  Widget previousBtn() {
    return AppTxtButton(
      title: 'Previous',
      shape: RoundedRectangleBorder(
        side: const BorderSide(
          color: AppColors.primaryColor,
        ),
        borderRadius: BorderRadius.circular(Sizes.p8),
      ),
      onPressed: () {
        controller.moveToPreviousPage();
      },
    );
  }

  Widget continueBtn() {
    return Visibility(
      visible: !controller.getStartedLoading,
      replacement: const Center(
        child: CommonLoader(),
      ),
      child: AppButton(
        'Continue',
        onPressed: controller.isFormValidated()
            ? () async {
                if (controller.isFormValidated()) {
                  if (controller.gstSwitch) {
                    if (!(formKey.currentState?.validate() ?? false)) {
                      return;
                    }
                    controller.gstModel = GSTModel(
                      organizationCtr.text.trim(),
                      gstCtr.text.trim(),
                      organizationAddressCtr.text.trim(),
                    );
                  } else {
                    controller.gstModel = null;
                  }
                  await controller.getStarted(
                    isBillForOrg: controller.gstSwitch,
                    gstNumber: gstCtr.text.trim(),
                    orgName: organizationCtr.text.trim(),
                    address: organizationAddressCtr.text.trim(),
                  );
                  if (controller.getStartedResponseModel?.status ?? false) {
                    controller.moveToNextPage();
                  } else {
                    String errorMsg = '';
                    switch (controller.getStartedResponseModel?.message) {
                      case "event_not_valid":
                        errorMsg = 'Event is expired';
                        break;
                      case "package_not_valid":
                        errorMsg = 'Package is expired';
                        break;
                      case "ticket_not_valid":
                        errorMsg = 'Ticket is expired';
                        break;
                      case "is_primary_guest_not_found":
                        errorMsg = 'is_primary_guest_not_found';
                        break;
                      case "attendees_details_not_valid":
                        errorMsg =
                            'Participant details are not valid please check again';
                        break;
                      case "billing_details_not_found_or_not_valid":
                        errorMsg = 'Billing details are not valid';
                        break;
                      case "email_id_repeated":
                        errorMsg =
                            'Email ids should be unique for participants.';
                        break;
                      default:
                        errorMsg = 'Something went wrong, try later.';
                    }
                    SnackBarHelper().showSnackBar(errorMsg);
                  }
                }
                // controller.moveToNextPage();
              }
            : null,
      ),
    );
  }

  Widget networkDinnerBox(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppContainer(
          showShadow: false,
          child: Column(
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
                        textStyle:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                      gapH4,
                      AppText(
                        'Gain access to an exclusive dinner party dedicated for networking on the 18th of SEP.',
                        textStyle:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                  fontWeight: FontWeight.w400,
                                ),
                      ),
                    ],
                  )),
                  gapW12,
                  const AppContainer(
                    padding: EdgeInsets.zero,
                    child: Center(
                        child: Icon(
                      Icons.emoji_people_outlined,
                      size: 20,
                    )),
                    height: 40,
                    width: 40,
                    bgColor: AppColors.dayBgGreyColor,
                    showShadow: false,
                  ),
                ],
              ),
              gapH12,
              const Divider(
                height: 1,
              ),
              gapH12,
              const PriceTxtWidget(
                price: '₹3,999',
                abbr: '/person',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget participantsRow(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          'Participant(s)',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        AppText(
          controller.selectedTicket?.selectedTicketCount.toString() ?? '',
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        )
      ],
    );
  }

  void setData() {
    if (controller.gstModel != null) {
      organizationCtr.text = controller.gstModel?.organizationName ?? '';
      gstCtr.text = controller.gstModel?.gstNumber ?? '';
      organizationAddressCtr.text =
          controller.gstModel?.organizationAddress ?? '';
    }
  }
}
