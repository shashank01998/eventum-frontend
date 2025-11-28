import 'dart:convert';
import 'dart:html' as html;
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/component/booking_attendee_details_widget.dart';
import 'package:components/common_widget/component/booking_confirmerd_widget.dart';
import 'package:components/common_widget/component/booking_details_widget.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:eventum_app/src/old_flow_feature/common_app_bar.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

class BookingConfirmationPage extends StatefulWidget {
  const BookingConfirmationPage({super.key, required this.bookingUniqueCode});

  final String bookingUniqueCode;

  @override
  State<BookingConfirmationPage> createState() =>
      _BookingConfirmationPageState();
}

class _BookingConfirmationPageState extends State<BookingConfirmationPage> {
  final eventDetailsController =
      Get.put<EventDetailsController>(EventDetailsController());
  WidgetsToImageController imageController = WidgetsToImageController();
  GlobalKey globalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    callGetTicket();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: CommonAppBar(
        appBar: AppBar(),
        index: 0,
        showIndicator: false,
        onLeadingTap: () {
          LaunchUrlHelper.launch(Config.logoRedirectUrl);
        },
        onLoginClick: (bool isLogin) {
          if (isLogin) {
            context.goNamed(AppRoute.dashboardPage.name);
          } else {
            context.goNamed(AppRoute.auth.name);
          }
        },
      ),
      body: GetBuilder<EventDetailsController>(builder: (controller) {
        return controller.generatedTicketLoading
            ? const Center(child: CommonLoader())
            : Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(Sizes.p24),
                  child: SizedBox(
                    width: 650,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        RepaintBoundary(
                          key: globalKey,
                          child: Container(
                            color: AppColors.bgGreyColor,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                BookingConfirmedWidget(
                                  svgAssets: 'assets/icons/confirm.svg',
                                  email: eventDetailsController
                                          .generatedTicketResponseModel
                                          ?.bookingDetails
                                          ?.attendeesDetails
                                          ?.first
                                          .emailId ??
                                      'N/A',
                                ),
                                gapH16,
                                AppContainer(
                                  showShadow: false,
                                  child: Column(
                                    children: [
                                      BookingDetailsWidget(
                                        imageUrl:
                                            'assets/dummy/hotel_dummy_ic.png',
                                        title:
                                            'UXINDIA 2025: International Conference on User Experience Design',
                                        date: eventDetailsController
                                            .getDescriptionDateTextStr(
                                          controller
                                                  .generatedTicketResponseModel!
                                                  .bookingDetails
                                                  ?.eventDetails
                                                  ?.ticketValidFrom ??
                                              DateTime.now(),
                                          controller
                                                  .generatedTicketResponseModel!
                                                  .bookingDetails
                                                  ?.eventDetails
                                                  ?.ticketValidTill ??
                                              DateTime.now(),
                                        ),
                                        location: controller
                                                .generatedTicketResponseModel
                                                ?.bookingDetails
                                                ?.eventDetails
                                                ?.eventLocation ??
                                            '',
                                      ),
                                      const Divider(),
                                      gapH12,
                                      ListView.separated(
                                        itemBuilder: (context, index) {
                                          return BookingAttendeeDetailsWidget(
                                            title: 'Attendee ${index + 1}',
                                            email: controller
                                                    .generatedTicketResponseModel!
                                                    .bookingDetails!
                                                    .attendeesDetails![index]
                                                    .emailId ??
                                                '',
                                            imageUrl: '',
                                            name:
                                                '${controller.generatedTicketResponseModel!.bookingDetails!.attendeesDetails![index].firstName ?? ''} ${controller.generatedTicketResponseModel!.bookingDetails!.attendeesDetails![index].lastName ?? ''}',
                                            ticketNo: controller
                                                    .generatedTicketResponseModel!
                                                    .bookingDetails!
                                                    .attendeesDetails![index]
                                                    .ticketId ??
                                                'N/A',
                                            ticketType: controller
                                                    .generatedTicketResponseModel!
                                                    .bookingDetails!
                                                    .eventDetails
                                                    ?.ticketTicketName ??
                                                'Standard Pass',
                                            qrData:
                                                '${Config.websiteUrl}/generateticket/${controller.generatedTicketResponseModel!.bookingDetails?.ticketNumber ?? ''}',
                                          );
                                        },
                                        separatorBuilder: (_, __) =>
                                            const Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Divider(),
                                            gapH12,
                                          ],
                                        ),
                                        shrinkWrap: true,
                                        physics: const ClampingScrollPhysics(),
                                        itemCount: controller
                                                .generatedTicketResponseModel
                                                ?.bookingDetails
                                                ?.attendeesDetails
                                                ?.length ??
                                            0,
                                      ),
                                    ],
                                  ),
                                ),
                                // gapH24,
                                //  AppContainer(
                                //   showShadow: false,
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       Row(
                                //         children: [
                                //           AppContainer(
                                //             showShadow: false,
                                //             padding: EdgeInsets.zero,
                                //             child: Image.asset(
                                //                 'assets/dummy/hotel_img.png'),
                                //           ),
                                //           gapW12,
                                //           Expanded(
                                //             child: Column(
                                //               crossAxisAlignment:
                                //                   CrossAxisAlignment.start,
                                //               children: [
                                //                 AppText(
                                //                   'Standard Twin Room',
                                //                   textStyle: Theme.of(context)
                                //                       .textTheme
                                //                       .bodyLarge
                                //                       ?.copyWith(
                                //                         color:
                                //                             AppColors.txtPrimaryColor,
                                //                       ),
                                //                 ),
                                //                 gapH8,
                                //                 AppText(
                                //                   'Accommodation',
                                //                   textStyle: Theme.of(context)
                                //                       .textTheme
                                //                       .bodySmall
                                //                       ?.copyWith(
                                //                         color:
                                //                             AppColors.txtSecondaryColor,
                                //                       ),
                                //                 )
                                //               ],
                                //             ),
                                //           ),
                                //         ],
                                //       ),
                                //       gapH12,
                                //       AppText(
                                //         'The Zuri Whitefield · Bengaluru, KA',
                                //         textStyle: Theme.of(context)
                                //             .textTheme
                                //             .bodyLarge
                                //             ?.copyWith(
                                //               color: AppColors.txtPrimaryColor,
                                //             ),
                                //       ),
                                //       Row(
                                //         children: [
                                //           AppText(
                                //             'Qty:',
                                //             textStyle: Theme.of(context)
                                //                 .textTheme
                                //                 .labelLarge
                                //                 ?.copyWith(
                                //                   color: AppColors.txtSecondaryColor,
                                //                 ),
                                //           ),
                                //           AppText(
                                //             '1',
                                //             textStyle: Theme.of(context)
                                //                 .textTheme
                                //                 .labelLarge
                                //                 ?.copyWith(
                                //                   color: AppColors.txtSecondaryColor,
                                //                 ),
                                //           ),
                                //         ],
                                //       ),
                                //       gapH4,
                                //       const Divider(),
                                //       gapH12,
                                //       const BookingAttendeeDetailsWidget(
                                //         title: 'Attendee 2',
                                //         name: 'Jenny Doe',
                                //         email: 'jendoe92@gmail.com',
                                //         imageUrl: '',
                                //         ticketNo: 'SH2873PAI',
                                //         ticketType: '',
                                //       )
                                //     ],
                                //   ),
                                // ),
                                gapH16,
                              ],
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Visibility(
                              visible: false,
                              child: AppTxtButton(
                                title: 'Resend email',
                                onPressed: () {},
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      fontSize: 15,
                                      color: AppColors.primaryColor,
                                    ),
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(
                                      color: AppColors.primaryColor,
                                      width: 0.5),
                                  borderRadius:
                                      BorderRadius.circular(Sizes.p12),
                                ),
                                minimumSize: Size(192, 50),
                              ),
                            ),
                            AppButton(
                              'Download image',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    fontSize: 15,
                                    color: Colors.white,
                                  ),
                              onPressed: () async {
                                // _capturePng();
                                downloadFile(
                                    '${Config.pdfUrl.replaceAll("#", "")}${controller.generatedTicketResponseModel?.bookingDetails?.ticketNumber ?? ''}_TICKET');
                              },
                              isLeftIcon: true,
                              icon: const Icon(
                                Icons.file_download_outlined,
                                color: Colors.white,
                              ),
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                    color: AppColors.primaryColor, width: 0.5),
                                borderRadius: BorderRadius.circular(Sizes.p12),
                              ),
                              minimumSize: const Size(192, 50),
                            )
                          ],
                        ),
                        gapH24,
                        gapH64,
                      ],
                    ),
                  ),
                ),
              );
      }),
    );
  }

  Future<void> _capturePng() async {
    RenderRepaintBoundary boundary =
        globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    ui.Image image = await boundary.toImage();
    ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    Uint8List pngBytes = byteData!.buffer.asUint8List();
    print(pngBytes);
    final _base64 = base64Encode(pngBytes!);
    final anchor = html.AnchorElement(
        href: 'data:application/octet-stream;base64,$_base64')
      ..download = "image.png"
      ..target = 'blank';

    html.document.body!.append(anchor);
    anchor.click();
    anchor.remove();
  }

  void downloadFile(String url) {
    LaunchUrlHelper.launch(url);
  }

  void callGetTicket() async {
    await eventDetailsController.getGeneratedTicket(widget.bookingUniqueCode);
    if (eventDetailsController.generatedTicketResponseModel == null ||
        !(eventDetailsController.generatedTicketResponseModel?.status ??
            false)) {
      Get.deleteAll(force: true);
      initServices();
      context.go('/');
    }
  }
}
