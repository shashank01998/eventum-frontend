import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/component/progress_stepper_widget.dart';
import 'package:components/common_widget/component/ticket_widget.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/features/attendee_details/attendee_details_page.dart';
import 'package:eventum_app/src/features/event_details/email_otp_dialog.dart';
import 'package:eventum_app/src/features/event_details/welcome_dialog.dart';
//import 'package:eventum_app/src/old_flow_feature/attandee_details/attendee_details_page.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TicketListPage extends StatelessWidget {
  const TicketListPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(
        title: const LogoAppBar(),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Sizes.p16,
              vertical: Sizes.p12,
            ),
            child: ProgressStepperWidget(
              title: 'SELECT YOUR TICKETS',
              step: 'STEP 1 / 3',
              pageName: 'Tickets',
            ),
          ),
          Expanded(
            child: !isMobile
                ? SingleChildScrollView(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: const EdgeInsets.all(Sizes.p8),
                            child: TicketWidget(
                              ticketTypeIconSvgAssets:
                                  'assets/icons/event_type.svg',
                              isMostPopular: index == 0,
                              width: 300,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(Sizes.p16),
                    itemBuilder: (context, index) {
                      return TicketWidget(
                        ticketTypeIconSvgAssets: 'assets/icons/event_type.svg',
                        isMostPopular: index == 0,
                      );
                    },
                    separatorBuilder: (_, __) => gapH12,
                    itemCount: 3,
                  ),
          ),
          BottomPriceWidget(
            price: '\$1600',
            item: '1 item',
            onProceedPresses: () => showWelcomeDialog(context),
          )
        ],
      ),
    );
  }

  showWelcomeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context_) {
        return Dialog(
          backgroundColor: Colors.white,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Sizes.p16),
          ),
          child: SizedBox(
            width: 400,
            child: WelcomeDialog(
              onContinuePressed: () {
                showConfirmationDialog(context);
              },
            ),
          ),
        );
      },
    );
  }

  showConfirmationDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.white,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Sizes.p16),
            ),
            child: SizedBox(
              width: 400,
              child: EmailOtpDialog(
                onVerifyPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const AttendeeDetailsPage()),
                  );
                },
              ),
            ),
          );
        });
  }
}
