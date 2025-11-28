import 'package:components/common_widget/adon_list_item.dart';
import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/component/attendee_card_item.dart';
import 'package:components/common_widget/component/progress_stepper_widget.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/accommodation/accommodation_page.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AttendeeDetailsPage extends StatelessWidget {
  const AttendeeDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(),
      body: isDesktop
          ? Center(
              child: SizedBox(
                width: 1200,
                child: Column(
                  children: [
                    const Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(Sizes.p24),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: AttendeeCardItem(
                                headerSvg: 'assets/icons/attendee_head.svg',
                              ),
                            ),
                            gapW16,
                            SizedBox(
                              width: 400,
                              child: Column(
                                children: [
                                  AdOnListItem(
                                    adOnAssets: 'assets/icons/adon.svg',
                                  ),
                                  gapH16,
                                  AdOnListItem(
                                    adOnAssets: 'assets/icons/adon.svg',
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    BottomPriceWidget(
                      price: '\$1600',
                      item: '1 item',
                      onProceedPresses: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AccommodationPage(),
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),
            )
          : Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Sizes.p16,
                    vertical: Sizes.p12,
                  ),
                  child: ProgressStepperWidget(
                    title: 'ENTER ATTENDEE DETAILS',
                    step: 'STEP 1 / 3',
                    pageName: 'Tickets',
                  ),
                ),
                const Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(Sizes.p16),
                      child: AttendeeCardItem(
                        headerSvg: 'assets/icons/attendee_head.svg',
                      ),
                    ),
                  ),
                ),
                BottomPriceWidget(
                  price: '\$1600',
                  item: '1 item',
                  onProceedPresses: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AccommodationPage(),
                      ),
                    );
                  },
                )
              ],
            ),
    );
  }
}
