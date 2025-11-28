import 'package:components/common_widget/app_chcekbox.dart';
import 'package:components/common_widget/app_date_picket.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_time_picker.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:eventum_app/src/core/helper/clipboard_helper.dart';
import 'package:eventum_app/src/core/extension/date_time_extension.dart';
import 'package:eventum_app/src/core/extension/email_extension.dart';
import 'package:eventum_app/src/core/extension/format_price_extension.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/event_details_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/create_discount_code/controller/create_discount_code_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/create_discount_code/widget/bottom_buttons.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/create_discount_code/widget/table_header_txt_widget.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CreateDiscountCodePage extends StatefulWidget {
  const CreateDiscountCodePage({super.key});

  @override
  State<CreateDiscountCodePage> createState() => _CreateDiscountCodePageState();
}

class _CreateDiscountCodePageState extends State<CreateDiscountCodePage> {
  final discountCodeCtr = TextEditingController();

  final discountTxtCtr = TextEditingController();

  final discountAmountCtr = TextEditingController();

  final uniqueCodeCtr = TextEditingController();

  final usageLimitCtr = TextEditingController();

  final startDateCtr = TextEditingController();

  final startTimeCtr = TextEditingController();

  final endDateCtr = TextEditingController();

  final endTimeCtr = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final eventController = Get.find<EventDetailsController>();
  List<Map<String, dynamic>> vipList = [];

  void generateVipList() {
    vipList = [
      {'selected': false, 'title': 'VIP Delegate'},
      {'selected': false, 'title': 'Sponsor'},
      {'selected': false, 'title': 'Speaker'},
      {'selected': false, 'title': 'Organizing Team'},
      {'selected': false, 'title': 'Media'},
      {'selected': false, 'title': 'Volunteer'},
    ];
  }

  @override
  void initState() {
    generateVipList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateDiscountCodeController>();
    return SingleChildScrollView(
      child: Center(
        child: SizedBox(
          width: 600,
          child: Obx(
            () => Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  gapH64,
                  Align(
                    alignment: Alignment.center,
                    child: AppText(
                      'Create new Discount code',
                      textStyle:
                          Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                  ),
                  gapH24,
                  Padding(
                    padding: const EdgeInsets.only(left: Sizes.p12),
                    child: AppText(
                      'DISCOUNT CODE DETAILS',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                  ),
                  gapH24,
                  AppTextFormField(
                    hintText: 'Enter here',
                    labelText: 'Discount code name',
                    controller: discountCodeCtr,
                    suffixIcon: AppIconButton(
                      onPressed: () {
                        ClipboardHelper.copy('https://uxi24.goeventum.com/');
                      },
                      icon: const Icon(
                        Icons.content_copy_outlined,
                        color: AppColors.greyIconColor,
                      ),
                    ),
                    validator: (value) => validateDiscountCode(value),
                  ),
                  gapH24,
                  AppTextFormField(
                    hintText: 'Enter here',
                    labelText: 'Discount text',
                    controller: discountTxtCtr,
                    validator: (value) => validateDescription(value),
                  ),
                  gapH32,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Theme(
                        data: ThemeData(
                          useMaterial3: false,
                        ),
                        child: Switch(
                          value: controller
                              .discountCodeModel.value.generateUniqueCode,
                          onChanged: (value) {
                            controller.discountCodeModel.value
                                .generateUniqueCode = value;
                            usageLimitCtr.clear();
                            uniqueCodeCtr.clear();
                            controller.discountCodeModel.refresh();
                          },
                        ),
                      ),
                      AppText(
                        'Generate a Unique code for every user.',
                        textStyle:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      )
                    ],
                  ),
                  gapH32,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppDropdownInput<String>(
                          hintText: 'Select',
                          labelText: 'Discount type',
                          getLabel: (value) => value,
                          value:
                              controller.discountCodeModel.value.discountType,
                          onChanged: (value) {
                            controller.discountCodeModel.value.discountValue =
                                value == 'Discount %' ? 2 : 1;
                            controller.discountCodeModel.value.discountType =
                                value;
                            controller.discountCodeModel.refresh();
                          },
                          options: const ['Discount %', 'Discount Value'],
                          validator: (value) => validateDiscountType(value),
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: AppTextFormField(
                          hintText: 'Enter here',
                          labelText: 'Discount amount',
                          controller: discountAmountCtr,
                          validator: (value) => validateDiscountAmount(value),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}')),
                          ],
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Visibility(
                        visible: controller
                            .discountCodeModel.value.generateUniqueCode,
                        child: Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTextFormField(
                                hintText: 'Enter here',
                                labelText: 'Unique codes',
                                controller: uniqueCodeCtr,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: (value) => validateUniqueCode(value),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: Sizes.p12, top: Sizes.p4),
                                child: AppText(
                                  'No.of unique codes',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: AppColors.txtSecondaryColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Visibility(
                        visible: !controller
                            .discountCodeModel.value.generateUniqueCode,
                        child: Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTextFormField(
                                hintText: '',
                                labelText: 'Usage limit',
                                controller: usageLimitCtr,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: (value) => validateUsageLimit(value),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: Sizes.p12, top: Sizes.p4),
                                child: AppText(
                                  'No. of times this code can be used',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: AppColors.txtSecondaryColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: PopupMenuButton(
                          color: Colors.white,
                          surfaceTintColor: Colors.white,
                          elevation: 10,
                          itemBuilder: (BuildContext context) {
                            return List.generate(
                              vipList.length,
                              (index) => PopupMenuItem(
                                child: StatefulBuilder(
                                  builder: (context, setState) {
                                    return CheckboxListTile(
                                      value: vipList[index]['selected'],
                                      onChanged: (value) {
                                        setState(() {
                                          vipList[index]['selected'] = value;
                                        });
                                      },
                                      controlAffinity:
                                          ListTileControlAffinity.leading,
                                      title: AppText(vipList[index]['title']),
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                          onCanceled: () {
                            setState(() {});
                          },
                          child: AppTextFormField(
                            hintText: vipList
                                    .where((element) => element['selected'])
                                    .toList()
                                    .map((e) => e['title'])
                                    .toList()
                                    .isNotEmpty
                                ? vipList
                                    .where((element) => element['selected'])
                                    .toList()
                                    .map((e) => e['title'])
                                    .toList()
                                    .toString()
                                : 'Select VIP',
                            labelText: 'Select VIP',
                            controller: TextEditingController(),
                            enabled: false,
                            onTap: () {},
                            suffixIcon: const Icon(Icons.arrow_drop_down),
                          ),
                        ),
                      ),
                    ],
                  ),
                  gapH32,
                  AppText(
                    'DISCOUNT VALIDITY TIME',
                    textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppDatePicker(
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 365)),
                          hintText: 'MM/dd/YYYY',
                          labelText: 'Start date',
                          controller: startDateCtr,
                          validator: (value) => validateStartDate(value),
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: AppTimePicker(
                          hintText: 'HH:mm',
                          labelText: 'Start time',
                          controller: startTimeCtr,
                          validator: (value) => validateStartTime(value),
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppDatePicker(
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 365)),
                          hintText: 'MM/dd/YYYY',
                          labelText: 'Expiry date',
                          controller: endDateCtr,
                          validator: (value) => validateEndDate(value),
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: AppTimePicker(
                          hintText: 'HH:mm',
                          labelText: 'Expiry time',
                          controller: endTimeCtr,
                          validator: (value) => validateEndTime(value),
                        ),
                      ),
                    ],
                  ),
                  /* gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Theme(
                        data: ThemeData(
                          useMaterial3: false,
                        ),
                        child: Switch(
                          value: false,
                          onChanged: (value) {},
                        ),
                      ),
                      AppText(
                        'Enable Affiliate',
                        textStyle:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      )
                    ],
                  ),
                  gapH32,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Email address',
                          hintText: 'your@email.com',
                          controller: TextEditingController(),
                          //    validator: (value) => controller.validateEmail(value),
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Mobile number',
                          hintText: '000-000-0000',
                          controller: TextEditingController(),
                          keyboardType: TextInputType.phone,
                          // inputFormatters: [
                          //   PhoneInputFormatter(
                          //     defaultCountryCode: 'IN',
                          //   )
                          // ],
                          // validator: (value) =>
                          //     controller.validatePhoneNumber(value),
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'First name',
                          hintText: 'Enter name',
                          controller: TextEditingController(),
                          // validator: (value) => controller.validateFirstName(value),
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Last name',
                          hintText: 'Enter name',
                          controller: TextEditingController(),
                          // validator: (value) => controller.validateLastName(value),
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Commission Type',
                          hintText: 'Enter here',
                          controller: TextEditingController(),
                          // validator: (value) => controller.validateFirstName(value),
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Value',
                          hintText: 'Enter name',
                          controller: TextEditingController(),
                          // validator: (value) => controller.validateLastName(value),
                        ),
                      ),
                    ],
                  ),*/
                  gapH32,
                  AppText(
                    'APPLY DISCOUNT TO TICKET TYPES',
                    textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                  gapH24,
                  SizedBox(
                    height: 400,
                    child: DataTable2(
                      minWidth: 500,
                      showCheckboxColumn: true,
                      showHeadingCheckBox: true,
                      isVerticalScrollBarVisible: true,
                      headingRowColor: MaterialStateProperty.resolveWith(
                          (states) => AppColors.bgGreyColor),
                      headingTextStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: AppColors.errorColor,
                                fontWeight: FontWeight.w500,
                              ),
                      border: TableBorder.symmetric(
                        outside: const BorderSide(color: AppColors.borderColor),
                      ),
                      horizontalMargin: Sizes.p4,
                      isHorizontalScrollBarVisible: true,
                      // headingRowColor: ,
                      columns: [
                        DataColumn2(
                          label: Row(
                            children: [
                              AppCheckBox(
                                title: '',
                                value: false,
                                onChanged: (value) {},
                              ),
                              const TableHeaderTxtWidget('Select'),
                            ],
                          ),
                        ),
                        const DataColumn2(
                          label: SizedBox(
                            width: double.maxFinite,
                            child: TableHeaderTxtWidget('Original price'),
                          ),
                        ),
                        const DataColumn2(
                          label: SizedBox(
                              width: double.maxFinite,
                              child: TableHeaderTxtWidget('For customer')),
                        ),
                        DataColumn2(
                          label: const SizedBox(
                            width: double.maxFinite,
                            child: TableHeaderTxtWidget('After Discount'),
                          ).paddingOnly(
                            right: Sizes.p8,
                          ),
                        ),
                      ],
                      rows: List.generate(
                        eventController.eventDetailsResponseModel
                                ?.eventPackageTickets[0].tickets.length ??
                            0,
                        (index) {
                          Ticket? ticket = eventController
                              .eventDetailsResponseModel
                              ?.eventPackageTickets[0]
                              .tickets[index];
                          return DataRow(
                            cells: [
                              DataCell(Row(
                                children: [
                                  AppCheckBox(
                                    title: '',
                                    value: controller
                                        .discountCodeModel.value.selectedTicket
                                        .contains(ticket?.ticketId),
                                    onChanged: (value) {
                                      if (value ?? false) {
                                        controller.discountCodeModel.value
                                            .selectedTicket
                                            .add(ticket?.ticketId ?? 0);
                                      } else {
                                        controller.discountCodeModel.value
                                            .selectedTicket
                                            .remove(ticket?.ticketId ?? 0);
                                      }
                                      controller.discountCodeModel.refresh();
                                    },
                                  ),
                                  Expanded(
                                    child: AppText(
                                      ticket?.ticketName ?? '',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(letterSpacing: 0),
                                    ),
                                  ),
                                ],
                              )),
                              DataCell(
                                SizedBox(
                                  width: double.maxFinite,
                                  child: AppText(
                                    eventController
                                        .getActualPriceToShow(ticket!)
                                        .formatPrice(),
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: double.maxFinite,
                                  child: AppText(
                                    eventController
                                        .getPriceToShow(ticket)
                                        .formatPrice(),
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: double.maxFinite,
                                  child: AppText(
                                    calculateDiscount(ticket!),
                                    textAlign: TextAlign.end,
                                  ),
                                ).paddingOnly(
                                  right: Sizes.p8,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                  gapH24,
                  Visibility(
                    visible: !controller.isLoading.value,
                    replacement: const Center(
                      child: CommonLoader(),
                    ),
                    child: BottomButtonsWidget(
                      onCancelTap: () {
                        router.goNamed(AppRoute.discountListPage.name);
                      },
                      onSaveTap: () {
                        onClickGenerate(controller);
                      },
                    ),
                  ),
                  gapH64,
                  gapH32,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String calculateDiscount(Ticket ticket) {
    final controller = Get.find<CreateDiscountCodeController>();
    String discountAmount = discountAmountCtr.text.trim();
    if (discountAmount.isNotEmpty) {
      int amountInt = int.parse(discountAmount);
      if (controller.discountCodeModel.value.discountType == 'Discount %') {
        double result =
            (eventController.getPriceToShow(ticket).roundToDouble()) *
                (amountInt / 100);
        return '₹${((eventController.getPriceToShow(ticket).roundToDouble()) - result).toStringAsFixed(2)}';
      } else if (controller.discountCodeModel.value.discountType ==
          'Discount Value') {
        double result =
            (eventController.getPriceToShow(ticket).roundToDouble()) -
                (amountInt);
        return '₹${result.toStringAsFixed(2)}';
      }
    }
    return '';
  }

  void onClickGenerate(CreateDiscountCodeController controller) {
    if (_formKey.currentState?.validate() ?? false) {
      if (controller.discountCodeModel.value.selectedTicket.isNotEmpty) {
        controller.discountCodeModel.value.discountAmount =
            double.tryParse(discountAmountCtr.text.trim()) ?? 0;
        controller.discountCodeModel.value.discountCodeName =
            discountCodeCtr.text.trim();
        controller.discountCodeModel.value.discountDescription =
            discountTxtCtr.text.trim();
        if (uniqueCodeCtr.text.trim().isNotEmpty) {
          controller.discountCodeModel.value.uniqueCode =
              int.parse(uniqueCodeCtr.text.trim());
        }
        if (usageLimitCtr.text.trim().isNotEmpty) {
          controller.discountCodeModel.value.usageLimit =
              int.parse(usageLimitCtr.text.trim());
        }

        DateTime startDate =
            DateFormat('MM/dd/yyyy').parse(startDateCtr.text.trim());
        DateTime endDate =
            DateFormat('MM/dd/yyyy').parse(endDateCtr.text.trim());

        DateTime validFrom =
            startDate.setTimeOfDay(startTimeCtr.text.trim().toTimeOfDay());
        DateTime validTill =
            endDate.setTimeOfDay(endTimeCtr.text.trim().toTimeOfDay());

        if (validFrom.isAfter(validTill)) {
          SnackBarHelper()
              .showSnackBar('End date should be greater than start date.');
          return;
        } else if (validFrom.isAtSameMomentAs(validTill)) {
          SnackBarHelper().showSnackBar('Start date & End date is same.');
          return;
        }

        controller.discountCodeModel.value.startDate =
            DateFormat('MM/dd/yyyy').parse(startDateCtr.text.trim());
        controller.discountCodeModel.value.endDate =
            DateFormat('MM/dd/yyyy').parse(endDateCtr.text.trim());

        controller.discountCodeModel.value.startTime =
            startTimeCtr.text.trim().toTimeOfDay();
        controller.discountCodeModel.value.endTime =
            endTimeCtr.text.trim().toTimeOfDay();
        controller.generateCode(vipList);
      } else {
        SnackBarHelper().showSnackBar('Select ticket to apply.');
      }
    } else {
      SnackBarHelper().showSnackBar('Validation failed.');
    }
  }

  String? validateDiscountType(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select discount type.';
    }
    return null;
  }

  String? validateDiscountCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter discount code.';
    } else if (value.length < 3) {
      return 'Invalid code.';
    }
    return null;
  }

  String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter description.';
    } else if (value.length < 3) {
      return 'Invalid description.';
    }
    return null;
  }

  String? validateDiscountAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter discount value.';
    }
    return null;
  }

  String? validateUniqueCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter code.';
    }
    return null;
  }

  String? validateUsageLimit(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter usage limit.';
    }
    return null;
  }

  String? validateStartDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter start date.';
    }
    return null;
  }

  String? validateStartTime(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter start time.';
    }
    return null;
  }

  String? validateEndDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter end date.';
    }
    return null;
  }

  String? validateEndTime(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter end time.';
    }
    return null;
  }
}
