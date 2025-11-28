import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/core/helper/clipboard_helper.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/registrations/controller/admin_registrations_list_controller.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardCommonDetailsWidget extends StatelessWidget {
  DashboardCommonDetailsWidget({super.key});

  final AdminRegistrationListController getController =
      Get.find<AdminRegistrationListController>();

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      borderRadius: Sizes.p8,
      width: 1000,
      child: GetBuilder<AdminRegistrationListController>(builder: (controller) {
        return controller.isLoading.value
            ? const Center(
                child: CommonLoader(),
              )
            : Visibility(
                visible: MediaQuery.of(context).size.width > 1000,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TotalRegistrationWidget(),
                    Expanded(child: _CommonDivider()),
                    TshirtSizeWidget(),
                    Expanded(child: _CommonDivider()),
                    CountriesWidget(),
                    Expanded(child: _CommonDivider()),
                    AttendenceWidget(),
                  ],
                ),
                replacement: Wrap(
                  runSpacing: Sizes.p16,
                  children: [
                    TotalRegistrationWidget(),
                    _CommonDivider(),
                    TshirtSizeWidget(),
                    _CommonDivider(),
                    CountriesWidget(),
                    _CommonDivider(),
                    AttendenceWidget(),
                  ],
                ),
              );
      }),
    );
  }
}

class _CommonDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 100,
      child: VerticalDivider(
        width: 24,
        color: AppColors.dividerColor,
      ),
    );
  }
}

class TotalRegistrationWidget extends StatelessWidget {
  final AdminRegistrationListController getController =
      Get.find<AdminRegistrationListController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdminRegistrationListController>(builder: (controller) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'Total Registrations',
            textStyle: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.txtSecondaryColor),
          ),
          gapH16,
          AppText(
            '${getController.responseModel.value.totalRegistrations}',
            textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH12,
          Wrap(
            spacing: 8,
            children: [
              AppText(
                'Unpaid (${controller.responseModel.value.typeOfRegistrationsCount?.freeRegistrations})',
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.txtDisabledColor,
                      fontSize: Sizes.p12,
                    ),
              ),
              AppText(
                'Paid (${controller.responseModel.value.typeOfRegistrationsCount?.paidRegistrations})',
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.primaryColor,
                      fontSize: Sizes.p12,
                    ),
              ),
              AppText(
                'Checked-In (${controller.responseModel.value.checkedCount})',
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.successColor,
                      fontSize: Sizes.p12,
                    ),
              ),
            ],
          )
        ],
      );
    });
  }
}

class TshirtSizeWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdminRegistrationListController>(builder: (controller) {
      return SizedBox(
        width: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  'T-shirt sizes',
                  textStyle: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.txtSecondaryColor),
                ),
                InkWell(
                  onTap: () {
                    ClipboardHelper.copy(createCopyText(controller));
                  },
                  child: const Icon(Icons.copy),
                ),
              ],
            ),
            gapH16,
            Wrap(
              runSpacing: 8,
              spacing: 8,
              children: List.generate(
                controller.responseModel.value.tshirtsDetails?.length ?? 0,
                (index) => SizeWidget(
                    title: controller
                            .responseModel.value.tshirtsDetails?[index].size ??
                        'N/A',
                    value:
                        '${controller.responseModel.value.tshirtsDetails?[index].value ?? ''}'),
              ),
            )
          ],
        ),
      );
    });
  }

  String createCopyText(AdminRegistrationListController controller) {
    String finalString = '';
    controller.responseModel.value.tshirtsDetails?.forEach((element) {
      finalString = '$finalString${element.size ?? 'N/A'}: ${element.value} ';
    });
    return finalString;
  }
}

class SizeWidget extends StatelessWidget {
  final String title;
  final String value;

  const SizeWidget({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppText(
          title,
          textStyle: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(color: AppColors.txtPrimaryColor),
        ),
        const AppText(' - '),
        AppText(
          value,
          textStyle: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.txtPrimaryColor),
        ),
      ],
    );
  }
}

class CountriesWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'Countries',
            textStyle: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.txtSecondaryColor),
          ),
          gapH16,
          const AppText('13'),
        ],
      ),
    );
  }
}

class AttendenceWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdminRegistrationListController>(builder: (controller) {
      return SizedBox(
        width: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              'Attendance',
              textStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.txtSecondaryColor),
            ),
            gapH16,
            Row(
              children: [
                GenderWidget(
                    title: 'Male',
                    number:
                        '${controller.responseModel.value.genderDetails!.the1 ?? 0}'),
                gapW8,
                GenderWidget(
                    title: 'Female',
                    number:
                        '${controller.responseModel.value.genderDetails!.the2 ?? 0}'),
                gapW8,
                GenderWidget(
                    title: 'Others',
                    number:
                        '${controller.responseModel.value.genderDetails!.the3 ?? 0}'),
              ],
            )
          ],
        ),
      );
    });
  }
}

class GenderWidget extends StatelessWidget {
  final String title;
  final String number;

  const GenderWidget({super.key, required this.title, required this.number});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(title),
        gapH4,
        AppText(number),
      ],
    );
  }
}
