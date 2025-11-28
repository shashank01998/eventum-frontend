import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/response_model/generated_ticket_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

class TicketMobileWidget extends StatefulWidget {
  const TicketMobileWidget({super.key, required this.generatedTicketResponseModel});
  final GeneratedTicketResponseModel generatedTicketResponseModel;

  @override
  State<TicketMobileWidget> createState() => TicketMobileWidgetPageState();
}

class TicketMobileWidgetPageState extends State<TicketMobileWidget> {
 final controller = Get.find<EventDetailsController>();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 450,
        color: AppColors.bgGreyColor,
        child: SingleChildScrollView(
          child: Column(
            children: [
              gapH16,
              AppText(
                widget.generatedTicketResponseModel.bookingDetails?.eventDetails?.ticketTicketName??'',
                textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.txtSecondaryColor,
                    ),
              ),
              gapH12,
              SizedBox(
                width: 150,
                child: Center(
                  child: QrImageView(
                    data:
                      '${Config.websiteUrl}/generateticket/${widget.generatedTicketResponseModel.bookingDetails?.ticketNumber ?? ''}',
                    size: 100.0,
                    backgroundColor: Colors.white,
                  ),
                ),
              ),
              gapH12,
              AppText(
                'TICKET NO:',
                textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.txtSecondaryColor,
                    ),
              ),
              AppText(
                widget.generatedTicketResponseModel.bookingDetails?.ticketNumber??'',
                textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.txtSecondaryColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              gapH48,
              AppContainer(
               // showShadow: false,
                borderRadius: 0,
                child: Column(
                  children: [
                    passWidget(),
                  ],
                ),
              ),
              gapH4,
              AppContainer(
                borderRadius: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        const Icon(Icons.restaurant_menu, size: 24),
                        const SizedBox(height: 4),
                        AppText(
                          '  N/A  ',
                          textStyle:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.txtPrimaryColor,
                                  ),
                        ),
                      ],
                    ),
                    gapW64,
                    Column(
                      children: [
                        const Icon(Icons.checkroom, size: 24),
                        const SizedBox(height: 4),
                        AppText(
                          widget.generatedTicketResponseModel.bookingDetails!.attendeesDetails?[0].tShirtSize??'',
                          textStyle:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.txtPrimaryColor,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              gapH4,
              AppContainer(
                //showShadow: false,
                borderRadius: 0,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                'Conference Helpline',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                    ),
                              ),
                              AppText(
                                '+91 8096204373',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: AppColors.txtPrimaryColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                'Email',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                    ),
                              ),
                              AppText(
                                'uxindia@umo.design',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: AppColors.txtPrimaryColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    gapH24,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppText(
                          'UXINDIA25: INTERNATIONAL CONF ON UX DESIGN',
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.txtSecondaryColor,
                                  ),
                        ),
                        gapH8,
                        AppText(
                          'Bengaluru, KA',
                          icon: const Icon(
                            Icons.location_on,
                            size: 16,
                            color: AppColors.activeColor,
                          ),
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.txtSecondaryColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                        ),
                      ],
                    ),
                    gapH24,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppText('Organised By:'),
                        Image.asset(
                          'assets/icons/umo_logo_bottom.png',
                          height: 30,
                          width: 100,
                        ),
                      ],
                    ),
                    gapH24,
                  ],
                ),
              ),
              //gapH48,
            ],
          ),
        ),
      ),
    );
  }

  Widget passWidget() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                'Booking Id',
                textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                      fontWeight: FontWeight.w400,
                    ),
              ),
              gapH4,
              AppText(
                widget.generatedTicketResponseModel.bookingDetails?.ticketNumber??'',
                textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
              gapH12,
              AppText(
                'Participants',
                textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                      fontWeight: FontWeight.w400,
                    ),
              ),
              gapH8,
              ListView.builder(
                itemBuilder: (context, index) {
                  return AppText(
                    widget.generatedTicketResponseModel.bookingDetails?.attendeesDetails?[index].firstName??'',
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  );
                },
                itemCount: widget.generatedTicketResponseModel.bookingDetails?.attendeesDetails?.length??0,
                shrinkWrap: true,
                physics: const ClampingScrollPhysics(),
              ),
              gapH8,
            ],
          ),
        ),
        Column(
          children: [
            const CommonDayWidget(dayCount: 2),
            gapH12,
            AppText(
              controller.getTicketDateStr(widget.generatedTicketResponseModel.bookingDetails?.eventDetails?.ticketValidFrom??DateTime.now(), widget.generatedTicketResponseModel.bookingDetails?.eventDetails?.ticketValidTill??DateTime.now()),
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
            )
          ],
        )
      ],
    );
  }
}
