import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:eventum_app/src/old_flow_feature/talk/talk_controller.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class TalkPage extends StatefulWidget {
  const TalkPage({super.key});

  @override
  State<TalkPage> createState() => _TalkPageState();
}

class _TalkPageState extends State<TalkPage> {
  final talkController = Get.find<TalkController>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TalkController());
    return LayoutBuilder(
      builder: (context, constraints) {
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Sizes.p16,
            vertical: Sizes.p16,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: constraints.maxWidth,
              minHeight: constraints.maxHeight,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Breadcrumb
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    AppText(
                      'Design Pitch',
                      textStyle:
                          Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                  ],
                ),
                gapH24,
                // Reminder card
                Obx(() {
                  return Visibility(
                    visible: controller.talks.isNotEmpty,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6A00F4), Color(0xFF9E00FF)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  'Your form has been successfully submitted.',
                                  textStyle: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 8),
                                AppText(
                                  'If there are any changes, please make them before the deadline to ensure they are reviewed on time.',
                                  textStyle: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                gapH32,
                // List view header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Submissions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    AppButton(
                      'Add new',
                      icon: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                      isLeftIcon: true,
                      onPressed: () {
                        context
                            .goNamed(AppRoute.designPitchDashboardPage.name);
                      },
                    ),
                  ],
                ),
                gapH16,
                // Table or loading
                Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return Expanded(
                    child: Container(
                      padding: EdgeInsets.zero,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border:
                              Border.all(color: AppColors.greyColor, width: 1)),
                      child: Visibility(
                        visible: controller.talks.isNotEmpty,
                        replacement: const AppText('Add your first design pitch.'),
                        child: DataTable2(
                          headingRowColor: MaterialStateProperty.resolveWith(
                              (states) => AppColors.tableHeadingColor),
                          minWidth: 700,
                          horizontalMargin: 10,
                          columnSpacing: 10,
                          headingTextStyle:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.txtPrimaryColor,
                                  ),
                          dataTextStyle:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.txtPrimaryColor,
                                  ),
                          columns: [
                            DataColumn2(
                              label: columnText(
                                'Startup Name',
                              ),
                              size: ColumnSize.L,
                            ),
                            DataColumn2(label: columnText('Stage of idea')),
                            DataColumn2(label: columnText('Status')),
                            DataColumn2(label: columnText('Submission Date')),
                          ],
                          rows: controller.talks.map((talk) {
                            /*final date = DateFormat('MMM d, yyyy, h:mm a')
                                .format(talk.da);*/
                            final statusColor =
                                talk.status.toLowerCase() == 'submitted'
                                    ? const Color(0x0A2E7D32)
                                    : const Color(0x0AD32F2F);
                            final statusTextColor =
                                talk.status.toLowerCase() == 'submitted'
                                    ? AppColors.successColor
                                    : AppColors.errorColor;

                            return DataRow(cells: [
                              DataCell(
                                  AppText(
                                    talk.title,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: AppColors.primaryColor,
                                        ),
                                  ), onTap: () {
                                context.goNamed(
                                    AppRoute.designPitchDashboardPage.name,
                                    queryParameters: {
                                      'talk_id': talk.talkId.toString()
                                    });
                              }),
                              DataCell(Text(talk.format)),
                              DataCell(Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: statusColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  talk.status,
                                  style: TextStyle(
                                    color: statusTextColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13,
                                  ),
                                ),
                              )),
                              DataCell(Text(DateFormat('MMM dd, yyyy, hh:mm a')
                                  .format(talk.submissionDate))),
                            ]);
                          }).toList(),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget columnText(String title) {
    return AppText(
      title,
      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
    );
  }
}
