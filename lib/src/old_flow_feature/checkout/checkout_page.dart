import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/component/order_price_summary.dart';
import 'package:components/common_widget/info_view.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/extension/format_price_extension.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:eventum_app/src/core/response_model/create_payment_respnose_model.dart';
import 'package:eventum_app/src/core/response_model/validate_coupon_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/shared_widget/conference_pass_widget.dart';
import 'package:eventum_app/src/shared_widget/network_dinner_checkout_widget.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:razorpay_web/razorpay_web.dart';

class CheckoutPage extends StatefulWidget {
  CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final controller = Get.find<EventDetailsController>();

  bool isDesktop = true;

  final couponCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      body: GetBuilder<EventDetailsController>(
        builder: (controller) {
          return isDesktop ? desktopWidget(context) : mobileWidget(context);
        },
      ),
    );
  }

  Widget desktopWidget(BuildContext context) {
    return Column(
      children: [
        Center(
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
                            'CHECKOUT',
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                          ),
                        ),
                        AppContainer(
                          showShadow: false,
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.p24,
                                  vertical: Sizes.p16,
                                ),
                                child: ConferencePassWidget(
                                  padding: EdgeInsets.zero,
                                  title:
                                      controller.selectedTicket?.ticketName ??
                                          '',
                                  date: controller.getDescriptionDateText(
                                      controller.selectedTicket!),
                                  day: controller.getDaysToShow(
                                      ticket: controller.selectedTicket),
                                  gstPrice: (controller
                                          .getGst(
                                              price: (controller.selectedTicket
                                                          ?.price ??
                                                      1)
                                                  .toDouble())
                                          .formatPrice())
                                      .toString(),
                                  price: (controller.selectedTicket?.price ?? 0)
                                      .toDouble()
                                      .formatPrice(),
                                  dropDownValue: (controller.selectedTicket
                                              ?.selectedTicketCount ??
                                          1)
                                      .toString(),
                                ),
                              ),
                              Divider(),
                              Visibility(
                                visible: controller.getNetworkingQty() != 0,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: Sizes.p24,
                                    vertical: Sizes.p16,
                                  ),
                                  child: NetworkDinnerCheckoutWidget(
                                    qty: controller.getNetworkingQty(),
                                    price: controller.addOns.first.price
                                        .toDouble()
                                        .formatPrice(),
                                    abbr:
                                        '+ ${controller.getGst(price: (controller.addOns.first.price ?? 1).toDouble()).formatPrice()}',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                          ),
                        ),
                        AppContainer(
                          showShadow: false,
                          padding: EdgeInsets.zero,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              couponWidget(),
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
                                subTotal:
                                    controller.getSubtotal().formatPrice(),
                                gatewayFee:
                                    controller.getGatewayFee().formatPrice(),
                                gst: controller.getGst(),
                                totalAmount:
                                    controller.getTotal().formatPrice(),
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
                                            child: AppButton(
                                              'Go to checkout',
                                              onPressed: () =>
                                                  onCheckOutClick(),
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
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget mobileWidget(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Sizes.p8, vertical: Sizes.p8),
                child: AppText(
                  'CHECKOUT',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtSecondaryColor,
                      ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(Sizes.p12),
                child: AppContainer(
                  showShadow: false,
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      ConferencePassWidget(
                        title: controller.selectedTicket?.ticketName ?? '',
                        date: controller
                            .getDescriptionDateText(controller.selectedTicket!),
                        day: controller.getDaysToShow(
                            ticket: controller.selectedTicket),
                        gstPrice:
                            (controller.getGst().formatPrice()).toString(),
                        price: (controller.selectedTicket?.price ?? 0)
                            .toDouble()
                            .formatPrice(),
                        dropDownValue:
                            (controller.selectedTicket?.selectedTicketCount ??
                                    1)
                                .toString(),
                      ),
                      /* Divider(),
                      ConferencePassWidget(),
                      Divider(),
                      ConferencePassWidget(),*/
                    ],
                  ),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Sizes.p8, vertical: Sizes.p8),
                child: AppText(
                  'ORDER SUMMARY',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtSecondaryColor,
                      ),
                ),
              ),
              AppContainer(
                padding: EdgeInsets.zero,
                showShadow: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    couponWidget(),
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
                      discountPercentage: '10',
                      discountAmount: controller.couponResponseModel == null
                          ? ''
                          : controller.couponResponseModel?.totalDiscounted == 0
                              ? ''
                              : controller.couponResponseModel?.totalDiscounted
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
                                  child: AppButton(
                                    'Go to checkout',
                                    onPressed: () => onCheckOutClick(),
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
        ],
      ),
    );
  }

  Widget couponWidget() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Sizes.p24,
            vertical: Sizes.p16,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: AppTextField(
                  hintText: 'Enter code',
                  labelText: 'Discount code',
                  controller: couponCtr,
                  onChanged: (value) {
                    if (value?.isEmpty ?? false) {
                      controller.removeCoupon();
                    }
                  },
                ),
              ),
              gapW16,
              applyCouponBtn(),
            ],
          ),
        ),
        couponErrorSuccessWidget(),
      ],
    );
  }

  Widget applyCouponBtn() {
    return InkWell(
      onTap: () async {
        if (controller.couponResponseModel != null) {
          controller.removeCoupon();
          couponCtr.clear();
        } else {
          String couponCode = couponCtr.text.trim();
          if (couponCode.isNotEmpty) {
            ValidateCouponResponseModel? response =
                await controller.validateCouponCode(couponCode);
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: Sizes.p12, vertical: Sizes.p8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Sizes.p8),
          color: controller.couponResponseModel != null
              ? AppColors.errorColor
              : AppColors.primaryColor,
        ),
        child: controller.isValidatingCoupon
            ? const CommonLoader(
                color: Colors.white,
              )
            : Icon(
                controller.couponResponseModel != null
                    ? Icons.close
                    : Icons.arrow_forward,
                color: Colors.white,
              ),
      ),
    );
  }

  Widget success() {
    return InfoView(
      leadingIcon: const Icon(
        Icons.info_outline,
        color: Colors.white,
        size: Sizes.p20,
      ),
      titleTxt: AppText(
        'The discount code only applies to the conference ticket.',
        textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
      ),
      /*trailing: const Icon(
                                    Icons.info_outline,
                                    color: Colors.white,
                                    size: Sizes.p20,
                                  ),*/
      bgColor: AppColors.infoColor,
    );
  }

  Widget error() {
    return InfoView(
      leadingIcon: const Icon(
        Icons.info_outline,
        color: AppColors.errorColor,
        size: Sizes.p20,
      ),
      titleTxt: AppText(
        'Code is invalid. Try a different code',
        textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.errorTxtColor,
              fontWeight: FontWeight.w500,
            ),
      ),
      bgColor: AppColors.errorBgColor,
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

  void proceedToGateWay(CreatePaymentResponseModel responseModel) {
    Razorpay razorpay = Razorpay();
    razorpay.clear();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    print('payment key ${Config.paymentKey}');
    print('responseModel.userContact, ${responseModel.userContact}');
    var options = {
      'key': Config.paymentKey,
      'amount': responseModel.amount,
      'name': 'UXINDIA 2025',
      'order_id': responseModel.paymentId,
      'description': 'Fine T-Shirt',
      'prefill': {
        'contact': responseModel.userContact,
        'email': responseModel.userEmail
      },
      'notes': {
        'address': responseModel.bookingUniqueCode,
      },
    };
    razorpay.open(options);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    // Do something when payment succeeds
    // Navigator.of(context).push(
    //     MaterialPageRoute(
    //       builder: (context) => BookingConfirmationPage(),
    //     ),
    //     (route) => false);
    String bookingUniqueCode =
        controller.getStartedResponseModel?.bookingUniqueCode ?? '';
    Get.deleteAll(force: true);
    await initServices();
    context.go('/generateticket/$bookingUniqueCode');
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Do something when payment fails
    showDialog(
      context: context,
      builder: (context) {
        return SizedBox(
          width: 600,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Sizes.p8)),
            contentPadding: const EdgeInsets.all(Sizes.p16),
            titlePadding: const EdgeInsets.all(Sizes.p16),
            title: Row(
              children: [
                Expanded(
                  child: AppText(
                    'Payment failure',
                    textStyle: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                AppIconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )
              ],
            ),
            content: SizedBox(
              width: 400,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    'ERROR CODE : ${response.code}',
                    textStyle: Theme.of(context).textTheme.labelLarge,
                  ),
                  gapH8,
                  AppText(
                    response.message ?? '',
                    textStyle: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
            ),
            // AppText('Payment failure : ${response.code} ${response.message}'),
          ),
        );
      },
    );

    /// SnackBarHelper().showSnackBar('Payment failure :${response.code} ${response.message}');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Do something when an external wallet was selected
  }

  Widget couponErrorSuccessWidget() {
    return Visibility(
      visible: controller.couponResponseModel != null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
        child: (controller.couponResponseModel?.status ?? false)
            ? success()
            : error(),
      ),
    );
  }

  void onCheckOutClick() async {
    var bookingUniqueCode =
        controller.getStartedResponseModel?.bookingUniqueCode;
    controller.showCreatePaymentLoading = true;
    controller.update();
    CreatePaymentResponseModel? createPaymentResponse =
        await controller.createPaymentApiCall();
    /* CreatePaymentResponseModel? createPaymentResponse =
        CreatePaymentResponseModel(
            code: 201,
            amount: 10,
            bookingUniqueCode: 'resr',
            message: 'free_payment_success',
            paymentId: null,
            paymentUrl: null,
            status: '',
            userContact: null,
            userEmail: null);*/
    controller.showCreatePaymentLoading = false;
    controller.update();
    if (createPaymentResponse != null && (createPaymentResponse.code == 200)) {
      if (createPaymentResponse.message == 'free_payment_success') {
        String bookingUniqueCode =
            createPaymentResponse.bookingUniqueCode ?? '';
        Get.deleteAll(force: true);
        await initServices();
        context.go('/generateticket/$bookingUniqueCode');
      } else {
        proceedToGateWay(createPaymentResponse);
      }
    } else if (createPaymentResponse != null &&
        (createPaymentResponse.code == 201)) {
      if (createPaymentResponse.message == 'free_payment_success') {
        String bookingUniqueCode =
            createPaymentResponse.bookingUniqueCode ?? '';
        Get.deleteAll(force: true);
        await initServices();
        context.go('/generateticket/$bookingUniqueCode');
      }
    } else {
      SnackBarHelper()
          .showSnackBar('Something went wrong. Please try after sometime.');
    }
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
