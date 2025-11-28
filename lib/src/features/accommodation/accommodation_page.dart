import 'package:components/common_widget/accommodation_item.dart';
import 'package:components/common_widget/bottom_price_widget.dart';
import 'package:components/common_widget/component/progress_stepper_widget.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/features/accommodation/accommodation_details_page.dart';
import 'package:eventum_app/src/features/shopping/shopping_page.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:flutter/material.dart';

class AccommodationPage extends StatelessWidget {
  const AccommodationPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Sizes.p16,
              vertical: Sizes.p12,
            ),
            child: ProgressStepperWidget(
              title: 'CHOOSE AN ACCOMMODATION',
              step: 'STEP 2 / 3',
              pageName: 'Accommodation',
            ),
          ),
          Expanded(
            child: isDesktop
                ? GridView.builder(
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4, // number of items in each row
                            mainAxisSpacing: 8.0, // spacing between rows
                            crossAxisSpacing: 8.0, // spacing between columns
                            childAspectRatio: 2 / 2),
                    padding: const EdgeInsets.all(Sizes.p16),
                    // padding around the grid
                    itemCount: 9,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                            const AccommodationDetailsPage(),
                          ),
                        ),
                        child: const AccommodationItem(
                          imageUrl:
                              'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                        ),
                      );
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                const AccommodationDetailsPage(),
                          ),
                        ),
                        child: const AccommodationItem(
                          imageUrl:
                              'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => gapH24,
                    shrinkWrap: true,
                    itemCount: 3,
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
}
