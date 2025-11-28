import 'package:components/common_widget/app_text.dart';
import 'package:components/theme/app_colors.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/notification_list_widget.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/controller/admin_dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RightSlider extends StatelessWidget {
  const RightSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      width: 280,
      child: Container(
        // padding: const EdgeInsets.all(Sizes.p16),
        color: Colors.white,
        child: SingleChildScrollView(
          child: GetBuilder<AdminDashboardController>(builder: (controller) {
            return Column(
              children: [
                //  NotificationListWidget(),
                AttendanceByCityWidget(),
                CountriesWidget(),
                GenderRatioWidget()
              ],
            );
          }),
        ),
      ),
    );
  }
}

class AttendanceByCityWidget extends StatelessWidget {
  final dashboardController = Get.find<AdminDashboardController>();

  AttendanceByCityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, int>>? groupedCities = dashboardController
            .dashboardDetailsResponseModel.value.eventDetails?.groupedCities ??
        [];
    return SizedBox(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: AppText(
                    'Attendance by City',
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_outlined)
              ],
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: AppText(
                      groupedCities[index].keys.first == 'null'?'N/A':groupedCities[index].keys.first,
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontSize: 12,
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                    trailing: AppText(
                      '${groupedCities[index].values.first}',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontSize: 12,
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                    dense: false,
                    visualDensity:
                        const VisualDensity(horizontal: 0, vertical: -4),
                  );
                },
                itemCount: groupedCities.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CountriesWidget extends StatelessWidget {
  final dashboardController = Get.find<AdminDashboardController>();

  CountriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, int>>? groupedCountries = dashboardController
            .dashboardDetailsResponseModel
            .value
            .eventDetails
            ?.groupedCountries ??
        [];
    return SizedBox(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: AppText(
                    'Countries',
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                ),
                AppText(
                  'Users',
                  textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                )
              ],
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: AppText(
                      groupedCountries[index].keys.first == 'null'?'N/A':groupedCountries[index].keys.first,
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontSize: 12,
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                    trailing: AppText(
                      '${groupedCountries[index].values.first}',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontSize: 12,
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                    dense: false,
                    visualDensity:
                        const VisualDensity(horizontal: 0, vertical: -4),
                  );
                },
                itemCount: groupedCountries.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GenderRatioWidget extends StatelessWidget {
  final dashboardController = Get.find<AdminDashboardController>();

  @override
  Widget build(BuildContext context) {
    List<Map<String, int>>? groupedGender = dashboardController
            .dashboardDetailsResponseModel.value.eventDetails?.groupedGender ??
        [];

    return SizedBox(
      height: 300,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppText(
              'Gender Ratio',
              textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                  ),
            ),
            gapH24,
            Wrap(
              spacing: Sizes.p32,
              runSpacing: Sizes.p16,
              children: List.generate(groupedGender.length, (index) {
                return GenderDataWidget(
                  title: getTitle(groupedGender[index].keys.first),
                  value: '${groupedGender[index].values.first}',
                );
              }),
            )
          ],
        ),
      ),
    );
  }

  String getTitle(String value){
    if(value == '1'){
      return 'Male';
    }else if(value == '2'){
      return 'Female';
    }
    return 'Others';
  }
}

class GenderDataWidget extends StatelessWidget {
  final String title, value;

  const GenderDataWidget({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          value,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontSize: 12,
                color: AppColors.txtPrimaryColor,
              ),
        ),
        AppText(
          title,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontSize: 12,
                color: AppColors.txtPrimaryColor,
              ),
        ),
      ],
    );
  }
}
