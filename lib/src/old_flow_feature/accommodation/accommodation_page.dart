import 'package:components/common_widget/app_asset_image.dart';
import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_date_picket.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/component/order_price_summary.dart';
import 'package:components/common_widget/info_view.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/core/extension/format_price_extension.dart';
import 'package:eventum_app/src/old_flow_feature/checkout/checkout_page.dart';
import 'package:eventum_app/src/old_flow_feature/common_app_bar.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/shared_widget/conference_pass_widget.dart';
import 'package:eventum_app/src/shared_widget/room_info_widget.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AccommodationPage extends StatefulWidget {
  const AccommodationPage({super.key});

  @override
  State<AccommodationPage> createState() => _AccommodationPageState();
}

class _AccommodationPageState extends State<AccommodationPage> {
  bool isDesktop = true;
  bool _isExpanded = true;
  final controller = Get.find<EventDetailsController>();

  @override
  Widget build(BuildContext context) {
    isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      body: isDesktop ? desktopWidget(context) : mobileWidget(context),
    );
  }

  Widget desktopWidget(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 1200,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: Sizes.p24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Sizes.p8, vertical: Sizes.p8),
                      child: AppText(
                        'ACCOMMODATION',
                        textStyle:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                      ),
                    ),
                    imageSlider(context),
                    gapH16,
                    AppContainer(
                      showShadow: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            'Trident Hotel Hyderabad',
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                          gapH8,
                          AppText(
                            'Trident Hotel',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                          ),
                          gapH8,
                          const RoomInfoRowWidget(),
                          const RoomInfoRowWidget(),
                          const Divider(),
                          InfoView(
                            bgColor: AppColors.infoBgColor,
                            leadingIcon: const Icon(
                              Icons.info_outline,
                              color: AppColors.infoIconColor,
                              size: 22,
                            ),
                            titleTxt: AppText(
                              'Check-In and Check-out Details',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: AppColors.infoTxtColor,
                                  ),
                            ),
                            trailing: AppTxtButton(
                              title: 'View',
                              onPressed: () {},
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    fontSize: 13,
                                  ),
                            ),
                          )
                        ],
                      ),
                    ),
                    gapH16,
                    roomList(),
                    gapH16,
                    Align(
                      alignment: Alignment.topRight,
                      child: AppTxtButton(
                        title: 'Add new room',
                        onPressed: () {},
                        icon: const Icon(
                          Icons.add,
                          color: AppColors.primaryColor,
                        ),
                        isLeftIcon: true,
                        textStyle: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                              color: AppColors.primaryColor, width: 0.5),
                          borderRadius: BorderRadius.circular(Sizes.p12),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              gapW16,
              SizedBox(
                width: 400,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Sizes.p8, vertical: Sizes.p8),
                      child: AppText(
                        'ORDER SUMMARY',
                        textStyle:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                      ),
                    ),
                    InfoView(
                      bgColor: AppColors.infoIconColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: Sizes.p12,
                        vertical: Sizes.p8,
                      ),
                      leadingIcon: const Icon(
                        Icons.info_outline,
                        color: Colors.white,
                        size: 22,
                      ),
                      titleTxt: AppText(
                        'Room booking is optional, please skip if not needed',
                        textStyle:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                      ),
                      trailing: AppButton(
                        'Skip',
                        textStyle:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: const Color(0xFF1964FF),
                                ),
                        minimumSize: const Size(48, 30),
                        onPressed: () {},
                      ),
                    ),
                    gapH16,
                    AppContainer(
                      showShadow: false,
                      padding: EdgeInsets.zero,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                            gatewayFee:
                                controller.getGatewayFee().formatPrice(),
                            gst: controller.getGst(),
                            totalAmount: controller.getTotal().formatPrice(),
                            discountPercentage: '10',
                            discountAmount:
                                controller.couponResponseModel == null
                                    ? ''
                                    : controller.couponResponseModel
                                                ?.totalDiscounted ==
                                            0
                                        ? ''
                                        : controller.couponResponseModel
                                                ?.totalDiscounted
                                                ?.toDouble()
                                                .formatPrice() ??
                                            '',
                          ),
                          Padding(
                            padding: const EdgeInsets.all(Sizes.p16),
                            child: controller.showCreatePaymentLoading
                                ? const Center(
                                    child: CommonLoader(),
                                  )
                                : Row(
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
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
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
        onPressed: () async {
          controller.moveToNextPage();
        },
      ),
    );
  }

  Widget mobileWidget(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: Sizes.p8, vertical: Sizes.p8),
                child: AppText('ACCOMMODATION'),
              ),
              imageSlider(context),
              gapH16,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Sizes.p12),
                child: AppContainer(
                  showShadow: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'Bengaluru, KA',
                        textStyle:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontWeight: FontWeight.w400,
                                ),
                      ),
                      gapH8,
                      AppText(
                        'The Leela Bhartiya City',
                        textStyle:
                            Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                      gapH8,
                      const RoomInfoRowWidget(),
                      const RoomInfoRowWidget(),
                      const Divider(),
                      InfoView(
                        bgColor: AppColors.infoBgColor,
                        leadingIcon: const Icon(
                          Icons.info_outline,
                          color: AppColors.infoIconColor,
                          size: 22,
                        ),
                        titleTxt: AppText(
                          'Important information about Check-In and Check-in details',
                          textStyle:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.infoTxtColor,
                                  ),
                        ),
                        trailing: AppTxtButton(
                          title: 'View',
                          onPressed: () {},
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontSize: 13,
                                  ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              gapH16,
              roomList(),
              gapH16,
              Align(
                alignment: Alignment.topRight,
                child: AppTxtButton(
                  title: 'Add new room',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.add,
                    color: AppColors.primaryColor,
                  ),
                  isLeftIcon: true,
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: Sizes.p8, vertical: Sizes.p8),
                child: AppText('ORDER SUMMARY'),
              ),
              Padding(
                padding: const EdgeInsets.all(Sizes.p12),
                child: InfoView(
                  bgColor: AppColors.infoIconColor,
                  leadingIcon: const Icon(
                    Icons.info_outline,
                    color: Colors.white,
                    size: 22,
                  ),
                  titleTxt: AppText(
                    'Room booking is optional, please skip if not needed',
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                ),
              ),
              gapH16,
              AppContainer(
                showShadow: false,
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    ConferencePassWidget(
                      title: controller.selectedTicket?.ticketName ?? '',
                      date: '18th and 19th of SEP',
                      day: controller.getDaysToShow(
                          ticket: controller.selectedTicket),
                      gstPrice:
                          (controller.selectedTicket?.gst ?? '').toString(),
                      price: (controller.selectedTicket?.price ?? 0).toString(),
                      dropDownValue:
                          (controller.selectedTicket?.selectedTicketCount ?? 1)
                              .toString(),
                    ),
                    /* const Divider(),
                    const ConferencePassWidget(),*/
                    const Divider(),
                    OrderPriceSummaryWidget(
                      subTotal: controller.getSubtotal().toString(),
                      gatewayFee: controller.getGatewayFee().toString(),
                      gst: controller.getGst(),
                      totalAmount: controller.getTotal().toString(),
                    ),
                    buttons(),
                  ],
                ),
              )
            ],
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

  Widget imageSlider(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);
    return AppContainer(
      showShadow: false,
      width: double.maxFinite,
      height: isMobile ? 230 : 260,
      padding: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          const AppAssetImage(
            name: 'assets/dummy/event_img.png',
            width: double.maxFinite,
            height: double.maxFinite,
            boxFit: BoxFit.cover,
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: AppContainer(
              showShadow: false,
              padding: const EdgeInsets.symmetric(
                horizontal: Sizes.p8,
                vertical: 6,
              ),
              child: AppText(
                '16',
                icon: const Icon(
                  Icons.photo_outlined,
                ),
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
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
    );
  }

  Widget buttons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.fromLTRB(Sizes.p16, 0, Sizes.p16, Sizes.p16),
          child: Row(
            children: [
              Expanded(
                child: AppTxtButton(
                  title: 'Previous',
                  onPressed: () {
                    controller.moveToPreviousPage();
                  },
                ),
              ),
              gapW16,
              Expanded(
                child: AppButton(
                  'Continue',
                  onPressed: () {
                    controller.moveToNextPage();
                  },
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding:
              const EdgeInsets.fromLTRB(Sizes.p16, 0, Sizes.p16, Sizes.p16),
          child: Row(
            children: [
              const Expanded(child: SizedBox.shrink()),
              gapW16,
              Expanded(
                child: AppTxtButton(
                  title: 'Skip',
                  onPressed: () {
                    controller.moveToNextPage();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _checkInCheckOutDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Sizes.p16)),
            clipBehavior: Clip.antiAlias,
            child: const SizedBox(
              width: 420,
              child: Column(
                children: [],
              ),
            ),
          );
        });
  }

  Widget roomList() {
    return ListView.separated(
      itemBuilder: (context, index) {
        return AppContainer(
          showShadow: false,
          padding: EdgeInsets.zero,
          child: ExpansionTile(
            initiallyExpanded: true,
            title: Row(
              children: [
                const Icon(
                  Icons.bedroom_child_outlined,
                  color: AppColors.activeColor,
                ),
                gapW12,
                Expanded(
                  child: AppText(
                    'Room ${index + 1}',
                    textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                ),
              ],
            ),
            tilePadding: const EdgeInsets.symmetric(
              horizontal: Sizes.p16,
              vertical: 0,
            ),
            childrenPadding: const EdgeInsets.symmetric(
              horizontal: Sizes.p16,
              vertical: Sizes.p24,
            ),
            shape: const Border(),
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: Sizes.p12,
                    bottom: Sizes.p16,
                  ),
                  child: AppText(
                    'Enter room details',
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                ),
              ),
              gapH16,
              Row(
                children: [
                  Expanded(
                    child: AppDropdownInput<String>(
                      hintText: 'Select',
                      labelText: 'Choose occupancy',
                      getLabel: (p0) => p0,
                      onChanged: (value) {},
                      value: null,
                      options: ['Single', 'Double'],
                    ),
                  ),
                  gapW16,
                  Expanded(
                    child: AppDropdownInput<String>(
                      hintText: 'Select',
                      labelText: 'No of nights',
                      getLabel: (p0) => p0,
                      onChanged: (value) {},
                      value: null,
                      options: ['Single', 'Double'],
                    ),
                  ),
                ],
              ),
              gapH24,
              Row(
                children: [
                  Expanded(
                    child: AppDatePicker(
                      hintText: 'Check-in',
                      labelText: 'Check-in',
                      controller: TextEditingController(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(
                        const Duration(days: 1000),
                      ),
                    ),
                  ),
                  gapW16,
                  Expanded(
                    child: AppDatePicker(
                      hintText: 'Check-out',
                      labelText: 'Check-out',
                      controller: TextEditingController(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(
                        const Duration(days: 1000),
                      ),
                    ),
                  ),
                ],
              ),
              gapH16,
              Row(
                children: [
                  Expanded(
                    child: AppDropdownInput<String>(
                      hintText: 'No. of guest',
                      labelText: 'No. of guest',
                      getLabel: (value) => value,
                      onChanged: (value) {},
                      value: null,
                      options: ['Single', 'Double'],
                    ),
                  ),
                  gapW16,
                  Expanded(child: SizedBox.shrink())
                ],
              ),
              gapH16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppTxtButton(
                    title: 'Remove',
                    onPressed: () {},
                    isRightIcon: true,
                    icon: const Icon(
                      Icons.remove_circle_outline_outlined,
                      color: AppColors.errorColor,
                      size: Sizes.p20,
                    ),
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.errorColor),
                  ),
                  AppTxtButton(
                    title: 'Save',
                    onPressed: () {},
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              )
            ],
          ),
        );
      },
      separatorBuilder: (_, __) => gapH12,
      itemCount: 2,
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(Sizes.p12),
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
}
