import 'dart:async';

import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_chcekbox.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/info_view.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_report/desk_report_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/registrations/controller/admin_registrations_list_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/widget/chip_input_fields.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeskReportConfigurationScreen extends StatefulWidget {
  const DeskReportConfigurationScreen({super.key});

  @override
  _DeskReportConfigurationScreenState createState() =>
      _DeskReportConfigurationScreenState();
}

class _DeskReportConfigurationScreenState
    extends State<DeskReportConfigurationScreen> {
  final deskReportController = Get.find<DeskReportController>();
  final registrationController = Get.find<AdminRegistrationListController>();

  final FocusNode _chipFocusNode = FocusNode();
  List<String> _toppings = <String>[];
  List<String> _suggestions = <String>[];

  @override
  void initState() {
    if (registrationController.deskReportResponse != null &&
        (registrationController.deskReportResponse?.requests.isNotEmpty ??
            false)) {
      deskReportController.dateChange();
    } else {
      deskReportController.generateDeskData();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DeskReportController>(builder: (controller) {
      return Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(1, 1),
                      blurRadius: 4,
                      color: Colors.black12,
                    )
                  ],
                  color: Colors.white,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: AppText(
                        'Desk Report Configuration',
                        textStyle:
                            Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                    ),
                    AppIconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    )
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(Sizes.p16),
                  child: Obx(() {
                    return Visibility(
                      visible: !controller.isLoading.value,
                      replacement: const Center(
                        child: CommonLoader(),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: AppDropdownInput<String>(
                                  getLabel: (value) => value,
                                  value: controller.selectedDay,
                                  onChanged: (value) {
                                    controller.selectedDay = value ?? '';
                                    controller.dateChange();
                                  },
                                  labelText: 'Take Report by Day',
                                  hintText: 'Select',
                                  options: const [
                                    'Registrations on 17th',
                                    'Registrations on 18th',
                                    'Registrations on 19th',
                                    'Registrations on 20th',
                                    'Registrations on 21st',
                                  ],
                                ),
                              ),
                              gapW16,
                              const Expanded(child: SizedBox.shrink())
                            ],
                          ),
                          AppText(
                            'Total Attendees 1500',
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: AppTextFormField(
                                  labelText: 'No. of Registration desks',
                                  hintText: 'Enter here',
                                  controller: controller.numDeskController,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Row(
                                  children: [
                                    AppCheckBox(
                                      value: controller.exclusiveForVIPs,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          controller.exclusiveForVIPs = value!;
                                        });
                                      },
                                      title: '',
                                    ),
                                    AppText(
                                      'Do we need exclusive Desk for VIP\'s?',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                            color: AppColors.txtSecondaryColor,
                                          ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          gapH16,
                          AppText(
                            'Sort the participants by',
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                  fontSize: 16,
                                ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: RadioListTile<String>(
                                  title: AppText(
                                    'Alphabetical',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          color: AppColors.txtPrimaryColor,
                                          fontSize: 16,
                                        ),
                                  ),
                                  value: 'Alphabetical',
                                  groupValue: controller.sortParticipantsBy,
                                  onChanged: (value) {
                                    setState(() {
                                      controller.sortParticipantsBy = value!;
                                    });
                                  },
                                ),
                              ),
                              Expanded(
                                child: RadioListTile<String>(
                                  title: AppText(
                                    'Equally per desk',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          color: AppColors.txtPrimaryColor,
                                          fontSize: 16,
                                        ),
                                  ),
                                  value: 'Equally per desk',
                                  groupValue: controller.sortParticipantsBy,
                                  onChanged: (value) {
                                    setState(() {
                                      controller.sortParticipantsBy = value!;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                          gapH16,
                          getDataTable(),
                          gapH16,
                          getButtons(),
                          gapH24,
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: Sizes.p20, horizontal: Sizes.p16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                AppTxtButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  title: 'Close',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                        color: AppColors.secondaryColor,
                                      ),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(Sizes.p8),
                                      side: const BorderSide(
                                        color: AppColors.secondaryColor,
                                      )),
                                  minimumSize: const Size(110, 40),
                                ),
                                gapW8,
                                AppButton(
                                  'Send',
                                  onPressed:
                                      deskReportController.drId.isNotEmpty
                                          ? () {
                                              deskReportController
                                                  .inviteParticipent();
                                            }
                                          : null,
                                  minimumSize: const Size(110, 40),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ],
          ));
    });
  }

  Widget getDataTable() {
    List<Desk> deskList;
    if (deskReportController.deskDataResponseModel == null) {
      if (deskReportController.viewDeskDetailsResponse != null) {
        deskList = deskReportController.viewDeskDetailsResponse?.deskList ?? [];
      } else {
        return const SizedBox.shrink();
      }
    } else {
      deskList =
          parseDeskData(deskReportController.deskDataResponseModel ?? {});
    }
    return DataTable(
      columns: [
        DataColumn(
          label: columnText('Desks'),
        ),
        DataColumn(label: columnText('Alphabetical')),
        DataColumn(label: columnText('No. of attendees')),
      ],
      headingRowColor: MaterialStateColor.resolveWith((states) {
        return AppColors.tableHeadingColor;
      }),
      rows: deskList.map((desk) {
        return DataRow(cells: [
          DataCell(rowText(desk.name)),
          DataCell(rowSecondText(desk.alphabets)),
          DataCell(rowSecondText(desk.attendees.toString())),
        ]);
      }).toList(),
    );
  }

  Widget getButtons() {
    if (deskReportController.deskDataResponseModel == null &&
        deskReportController.viewDeskDetailsResponse == null) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            gapW8,
            AppButton(
              'Download report',
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                    fontWeight: FontWeight.w500,
                  ),
              isLeftIcon: true,
              icon: const Icon(
                Icons.download,
                color: AppColors.txtPrimaryColor,
                size: 14,
              ),
              onPressed: () {},
              minimumSize: const Size(110, 40),
              backgroundColor: AppColors.dividerColor,
            ),
            gapW8,
            AppTxtButton(
              title: 'Reset',
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.secondaryColor,
                  ),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Sizes.p8),
                  side: const BorderSide(
                    color: AppColors.secondaryColor,
                  )),
              minimumSize: const Size(110, 40),
              onPressed: () {
                deskReportController.generateDeskData();
              },
            ),
            gapW8,
            AppButton(
              'Save',
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                  ),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Sizes.p8),
                  side: const BorderSide(
                    color: AppColors.secondaryColor,
                  )),
              minimumSize: const Size(110, 40),
              onPressed: () {
                deskReportController.save();
              },
            ),
          ],
        ),
        gapH24,
        const Divider(),
        gapH24,
        Row(
          children: [
            AppText(
              'Send Report to Desk Team',
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            gapW4,
            Expanded(
              child: Visibility(
                visible:
                    deskReportController.selectedRequest?.deskUsersInvited ??
                        false,
                child: InfoView(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Sizes.p4, vertical: Sizes.p4),
                  leadingIcon: const Icon(
                    Icons.warning_amber_sharp,
                    color: Color(0xFFED6C02),
                    size: Sizes.p20,
                  ),
                  titleTxt: AppText(
                    'The report was  sent on ${deskReportController.selectedRequest?.deskUsersInvitedOn}',
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warningTxt,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        fontFamily: 'Roboto'),
                  ),
                  bgColor: AppColors.warningBg,
                ),
              ),
            )
          ],
        ),
        gapH8,
        ChipsInput<String>(
          values: _toppings,
          hint: 'Enter here',
          label: 'Add Desk Team Email Ids',
          strutStyle: const StrutStyle(fontSize: 15),
          onChanged: _onChanged,
          onSubmitted: _onSubmitted,
          chipBuilder: _chipBuilder,
          onTextChanged: _onSearchChanged,
        ),
        gapH24,
        Align(
          alignment: Alignment.centerRight,
          child: AppButton(
            'Send',
            textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Sizes.p8),
                side: const BorderSide(
                  color: AppColors.secondaryColor,
                )),
            minimumSize: const Size(110, 40),
            onPressed: deskReportController.drId.isNotEmpty
                ? () {
                    deskReportController.invite(_toppings);
                  }
                : null,
          ),
        ),
        gapH24,
        const Divider(),
        gapH24,
        Row(
          children: [
            AppText(
              'Send Desk Codes to all the Attendees',
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            gapW4,
            Expanded(
              child: Visibility(
                visible:
                    deskReportController.selectedRequest?.participantsInvited ??
                        false,
                child: InfoView(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Sizes.p4, vertical: Sizes.p4),
                  leadingIcon: const Icon(
                    Icons.warning_amber_sharp,
                    color: Color(0xFFED6C02),
                    size: Sizes.p16,
                  ),
                  titleTxt: AppText(
                    'The report was  sent on ${deskReportController.selectedRequest?.participantsInvitedOn}',
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warningTxt,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        fontFamily: 'Roboto'),
                  ),
                  bgColor: AppColors.warningBg,
                ),
              ),
            )
          ],
        ),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.warning_amber_sharp,
              color: Color(0xFFED6C02),
              size: Sizes.p20,
            ),
            AppText(
              'Selecting this option will send an email to all the attendees.',
              textStyle: TextStyle(
                color: AppColors.warningTxt,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            )
          ],
        )
      ],
    );
  }

  List<Desk> parseDeskData(Map<String, dynamic> jsonData) {
    List<Desk> desks = [];


    // Add VIP Desk data if available
    if (jsonData['deskview'].containsKey('vip_desk')) {
      desks.add(Desk(
        name: "VIP Registration Desk",
        alphabets: "All",
        attendees: jsonData['deskview']['vip_desk'],
      ));
    }else if(jsonData.containsKey('vip_desk')){
      desks.add(Desk(
        name: "VIP Registration Desk",
        alphabets: "All",
        attendees: jsonData['vip_desk'],
      ));
    }

    // Loop through all desk entries dynamically
    jsonData['deskview'].forEach((key, value) {
      if (key != 'vip_desk') {
        // Skip VIP desk as it's already added
        String deskNumber =
            key.replaceAll(RegExp(r'[^0-9]'), ''); // Extract the desk number
        String alphabetRange = '';
        try {
           alphabetRange =
                      "${value['from'].toUpperCase()} - ${value['to'].toUpperCase()}";
        } catch (e) {
          print(e);
          alphabetRange =
          "${value['from']} - ${value['to']}";
        }

        desks.add(Desk(
          name: "Registration Desk $deskNumber",
          alphabets: alphabetRange,
          attendees: value['total'],
        ));
      }
    });

    return desks;
  }

  Widget columnText(String text) {
    return AppText(
      text,
      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.txtPrimaryColor,
          ),
    );
  }

  Widget rowText(String text) {
    return AppText(
      text,
      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.primaryColor,
          ),
    );
  }

  Widget rowSecondText(String text) {
    return AppText(
      text,
      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
    );
  }

  Future<void> _onSearchChanged(String value) async {
    final List<String> results = await _suggestionCallback(value);
    setState(() {
      _suggestions = results
          .where((String topping) => !_toppings.contains(topping))
          .toList();
    });
  }

  Widget _chipBuilder(BuildContext context, String topping) {
    return ToppingInputChip(
      topping: topping,
      onDeleted: _onChipDeleted,
      onSelected: _onChipTapped,
    );
  }

  void _onChipTapped(String topping) {}

  void _onChipDeleted(String topping) {
    setState(() {
      _toppings.remove(topping);
      _suggestions = <String>[];
    });
  }

  void _onSubmitted(String text) {
    if (text.trim().isNotEmpty) {
      setState(() {
        _toppings = <String>[..._toppings, text.trim()];
      });
    } else {
      _chipFocusNode.unfocus();
      setState(() {
        _toppings = <String>[];
      });
    }
  }

  void _onChanged(List<String> data) {
    setState(() {
      _toppings = data;
    });
  }

  FutureOr<List<String>> _suggestionCallback(String text) {
    return const <String>[];
  }
}

class Desk {
  final String name;
  final String alphabets;
  final int attendees;
  final int? deskReportId;

  Desk({
    this.deskReportId,
    required this.name,
    required this.alphabets,
    required this.attendees,
  });
}
