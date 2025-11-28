import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/component/booking_confirmerd_widget.dart';
import 'package:components/common_widget/component/booking_details_widget.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/profile/profile_page.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BookingConfirmationPage extends StatelessWidget {
  const BookingConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Sizes.p16),
          child: SizedBox(
            width: 650,
            child: Column(
              children: [
                const BookingConfirmedWidget(
                  svgAssets: 'assets/icons/Confirm.svg',
                  email: '',
                ),
                gapH16,
                 AppContainer(
                  child: Column(
                    children: [
                      BookingDetailsWidget(
                        title:
                            'UXINDIA 2025: International Conference on User Experience Design',
                        imageUrl: '',
                        date: '',
                        location: '',
                      ),
                      Divider(),
                      BookingDetailsWidget(
                        title:
                            'UXINDIA 2025: International Conference on User Experience Design',
                        imageUrl: '',
                        date: '',
                        location: '',
                      ),
                      Divider(),
                      gapH16,
                      BookingDetailsWidget(
                        title:
                            'UXINDIA 2025: International Conference on User Experience Design',
                        imageUrl: '',
                        date: '',
                        location: '',
                      ),
                    ],
                  ),
                ),
                gapH24,
                AppButton(
                  'Download Image',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfilePage(),
                      ),
                    );
                  },
                ),
                gapH24
              ],
            ),
          ),
        ),
      ),
    );
  }
}
