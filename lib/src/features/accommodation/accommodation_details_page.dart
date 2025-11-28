import 'package:components/common_widget/app_asset_image.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/component/progress_stepper_widget.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/shopping/shopping_page.dart';
import 'package:eventum_app/src/shared_widget/room_item_widget.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AccommodationDetailsPage extends StatelessWidget {
  const AccommodationDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(
        title: const LogoAppBar(),
        centerTitle: true,
      ),
      body: !isDesktop
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ProgressStepperWidget(
                  title: 'Back to Hotels',
                  step: 'STEP 2/3',
                  pageName: 'Accommodation',
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        imageSlider(context),
                        gapH16,
                        Padding(
                          padding: const EdgeInsets.all(Sizes.p16),
                          child: detailsWidget(context),
                        ),
                        gapH24,
                        Padding(
                          padding: const EdgeInsets.all(Sizes.p16),
                          child: roomList(context),
                        ),
                      ],
                    ),
                  ),
                ),
                BottomPriceWidget(
                  price: '₹3499',
                  item: '4 Item',
                  showSkip: true,
                  onSkipPressed: () {},
                  onProceedPresses: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ShoppingPage(),
                      ),
                    );
                  },
                ),
              ],
            )
          : Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: SizedBox(
                        width: 1200,
                        child: Padding(
                          padding: const EdgeInsets.all(Sizes.p16),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: detailsWidget(context),
                                  ),
                                  gapW16,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        imageSlider(context),
                                        gapH16,
                                        roomList(context),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                BottomPriceWidget(
                  price: '₹3499',
                  item: '4 Item',
                  showSkip: true,
                  onSkipPressed: () {},
                  onProceedPresses: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ShoppingPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
    );
  }

  Widget detailsWidget(BuildContext context) {
    return AppContainer(
      padding: const EdgeInsets.all(Sizes.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            direction: Axis.horizontal,
            runSpacing: Sizes.p8,
            spacing: Sizes.p8,
            children: [
              iconText(
                context,
                'Whitefield, Bengaluru',
                Icons.location_on_outlined,
              ),
              iconText(
                context,
                '2-star hotel',
                Icons.star_outline,
              )
            ],
          ),
          gapH16,
          AppText(
            'The Zuri Whitefield',
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH8,
          AppText(
            'Experience unparalleled luxury at this opulent property offering well-appointed rooms, incredible restaurants, a full-service spa and world-class amenities. The Zuri Whitefield encapsulates the essence of this vibrant city with its young and trendy soul.Experience unparalleled luxury at this opulent property offering well-appointed rooms, incredible restaurants, a full-service spa and world-class amenities.',
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.txtSecondaryColor,
                ),
          ),
          gapH16,
          const Divider(),
          gapH16,
          AppText(
            'What this place offeres',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.txtSecondaryColor,
                ),
          ),
          gapH12,
          Wrap(
            direction: Axis.horizontal,
            runSpacing: Sizes.p8,
            spacing: Sizes.p8,
            children: [
              iconText(
                context,
                'Free breakfast available',
                Icons.free_breakfast_outlined,
              ),
              iconText(
                context,
                'Swimming Pool',
                Icons.pool_outlined,
              )
            ],
          ),
          gapH8,
          const Divider(),
          gapH8,
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  hintText: 'Check In',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextField(
                  hintText: 'Check Out',
                  controller: TextEditingController(),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget imageSlider(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);
    return AppContainer(
      width: isMobile ? double.maxFinite : 600,
      height: isMobile ? 250 : 350,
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

  Widget roomList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'ROOMS AVAILABLE',
          textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
        gapH16,
        ListView.separated(
          itemBuilder: (context, index) {
            return const RoomItemWidget();
          },
          separatorBuilder: (_, __) => gapH12,
          itemCount: 2,
          shrinkWrap: true,
          physics: const ClampingScrollPhysics(),
        )
      ],
    );
  }

  Widget iconText(BuildContext context, String txt, IconData iconData) {
    return AppText(
      txt,
      icon: Icon(
        iconData,
        color: AppColors.txtSecondaryColor,
      ),
      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.txtSecondaryColor,
          ),
    );
  }
}
