import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:eventum_app/src/core/helper/my_excel_helper.dart';
import 'package:eventum_app/src/core/response_model/registration_dashboard_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/attandee_details/attendee_details_page.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_report/deskt_report_page.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/registrations/controller/admin_registrations_list_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/registrations/widget/dashboard_common_details_widget.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../attendee_details/attendee_details_page.dart';

class RegistrationsListPage extends StatefulWidget {
  RegistrationsListPage({super.key});

  @override
  State<RegistrationsListPage> createState() => _RegistrationsListPageState();
}

class _RegistrationsListPageState extends State<RegistrationsListPage> {
  final ScrollController _scrollController = ScrollController();
  final searchController = TextEditingController();
  final AdminRegistrationListController getController =
      Get.find<AdminRegistrationListController>();
  int _rowsPerPage = PaginatedDataTable.defaultRowsPerPage;
  int _sortColumnIndex = 4;
  bool _sortAscending = false;
  String _searchQuery = '';

  void _sort<T>(Comparable<T> Function(Registration d) getField,
      int columnIndex, bool ascending) {
    getController.responseModel.value.registrations?.sort((a, b) {
      if (!ascending) {
        final Registration c = a;
        a = b;
        b = c;
      }
      final Comparable<T> aValue = getField(a);
      final Comparable<T> bValue = getField(b);
      return Comparable.compare(aValue, bValue);
    });
    setState(() {
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
    });
  }

  List<Registration>? get _filteredRegistrations {
    if (_searchQuery.isEmpty) {
      return getController.responseModel.value.registrations ?? [];
    } else {
      return getController.responseModel.value.registrations?.where((code) {
        return '${code.firstName?.toLowerCase() ?? ''} ${code.lastName?.toLowerCase() ?? ''}'
                .contains(_searchQuery.toLowerCase()) ||
            (code.yearsOfExperience?.toLowerCase() ?? '')
                .contains(_searchQuery.toLowerCase());
      }).toList();
    }
  }

  void _onRowSelected(bool? value, int index) {
    setState(() {
      _filteredRegistrations?[index].isSelected = value!;
      _filteredRegistrations!.every((code) => code.isSelected);
    });
  }

  @override
  void initState() {
    super.initState();
    getController.getRegisteredUserList('3');
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdminRegistrationListController>(builder: (controller) {
      return Center(
        child: SizedBox(
          width: 1000,
          child: Padding(
            padding: const EdgeInsets.all(Sizes.p16),
            child: Column(
              children: [
                DashboardCommonDetailsWidget(),
                gapH20,
                Row(
                  children: [
                    SizedBox(
                      width: 250,
                      child: AppTextField(
                        hintText: 'Enter here...',
                        labelText: 'Search',
                        suffixIcon: const Icon(Icons.search),
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value ?? '';
                          });
                        },
                      ),
                    ),
                    const Expanded(child: SizedBox.shrink()),
                    AppTxtButton(
                      title: 'Desk report',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: AppColors.txtSecondaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                      onPressed: () {
                        _showDeskReportDialog(context);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Sizes.p8),
                        side: const BorderSide(
                          color: AppColors.borderColor,
                        ),
                      ),
                    ),
                    gapW8,
                    AppTxtButton(
                      title: 'Generate reports',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: AppColors.txtSecondaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                      icon: const Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.txtSecondaryColor,
                      ),
                      isRightIcon: true,
                      onPressed: () {
                        //_showDeskReportDialog(context);
                        // MyExcelHelper().createRegistrationsExcel(_filteredRegistrations??[]);
                      },
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(Sizes.p8),
                          side: const BorderSide(
                            color: AppColors.borderColor,
                          )),
                    ),
                    gapW4,
                    AppTxtButton(
                      title: 'Download',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: AppColors.txtSecondaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                      icon: const Icon(
                        Icons.download,
                        color: AppColors.txtPrimaryColor,
                      ),
                      isLeftIcon: true,
                      onPressed: () {
                        MyExcelHelper().createRegistrationsExcel(
                            _filteredRegistrations ?? []);
                      },
                    )
                  ],
                ),
                gapH20,
                Expanded(
                  child: Obx(() {
                    if (getController.isLoading.value) {
                      return const Center(
                        child: CommonLoader(),
                      );
                    }
                    if (getController.responseModel.value.code != 200) {
                      return const Center(
                        child: AppText('Something went wrong. Try again.'),
                      );
                    }
                    return dataTable();
                  }),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  PaginatedDataTable2 dataTable() {
    return PaginatedDataTable2(
      columns: [
        DataColumn2(
          label: const Text('Name'),
          onSort: (int columnIndex, bool ascending) => _sort<String>(
              (Registration d) => d.firstName ?? '', columnIndex, ascending),
        ),
        const DataColumn2(label: Text('Organization')),
        const DataColumn2(label: Text('Coupon code')),
        DataColumn2(
          label: const Text('Invoice No'),
          onSort: (int columnIndex, bool ascending) => _sort<String>(
              (Registration d) => d.invoiceId ?? '', columnIndex, ascending),
        ),
        DataColumn2(
          label: const Text('Registration date'),
          onSort: (int columnIndex, bool ascending) => _sort<DateTime>(
              (Registration d) => d.bookingDate ?? DateTime.now(),
              columnIndex,
              ascending),
        ),
        const DataColumn2(label: Text('Amount paid')),
        const DataColumn2(label: Text('Action')),
      ],
      headingRowColor: MaterialStateProperty.resolveWith(
          (states) => AppColors.tableHeadingColor),
      minWidth: 700,
      horizontalMargin: 10,
      columnSpacing: 10,
      headingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.txtPrimaryColor,
          ),
      dataTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      source: _DataSource(_filteredRegistrations ?? [], _onRowSelected,
          onTapName: (Registration item) {
        _showAttendeeDetailsDialog(context, item);
      }, onTapDelete: (Registration item) {
        Get.defaultDialog(
          title: 'Confirmation',
          middleText:
              'Are you sure, you want to delete this.\n\nAction cant undo.\n\n',
          textConfirm: 'Yes',
          textCancel: 'No',
          onConfirm: () {
            getController.delete(item.ticketCode ?? '');
            Get.back();
          },
          onCancel: () {
            Get.back();
          },
        );
      }),
      rowsPerPage: _rowsPerPage,
      onRowsPerPageChanged: (int? value) {
        setState(() {
          _rowsPerPage = value!;
        });
      },
      sortColumnIndex: _sortColumnIndex,
      sortAscending: _sortAscending,
      showCheckboxColumn: true,
    );
  }

  void _showDeskReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Align(
          alignment: Alignment.centerRight,
          child: ConstrainedBox(
            constraints: BoxConstraints(
                maxWidth: 650,
                maxHeight: MediaQuery.of(context).size.height * 0.97),
            child: Dialog(
              insetPadding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Sizes.p12),
              ),
              clipBehavior: Clip.antiAlias,
              child: SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height,
                child: const DeskReportConfigurationScreen(),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showAttendeeDetailsDialog(
      BuildContext context, Registration registration) {
    showDialog(
      context: context,
      builder: (context) {
        return Align(
          alignment: Alignment.centerRight,
          child: ConstrainedBox(
            constraints: BoxConstraints(
                maxWidth: 520,
                maxHeight: MediaQuery.of(context).size.height * 0.9),
            child: Dialog(
              insetPadding: const EdgeInsets.all(Sizes.p16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Sizes.p12),
              ),
              clipBehavior: Clip.antiAlias,
              child: SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.9,
                child: AttendeeDetailsDialog(item: registration),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DataSource extends DataTableSource {
  final List<Registration> list;
  final Function(Registration item) onTapName;
  final Function(Registration item) onTapDelete;
  final Function(bool?, int) onRowSelected;

  _DataSource(
    this.list,
    this.onRowSelected, {
    required this.onTapName,
    required this.onTapDelete,
  });

  @override
  DataRow getRow(int index) {
    assert(index >= 0);
    if (index >= list.length) return null!;
    final Registration item = list[index];
    return DataRow.byIndex(
      index: index,
      selected: item.isSelected,
      onSelectChanged: (bool? value) {
        onRowSelected(value, index);
        notifyListeners();
      },
      cells: [
        DataCell(Text('${item.firstName} ${item.lastName ?? ''}'), onTap: () {
          onTapName(item);
        }),
        DataCell(Text(item.orgName ?? '')),
        DataCell(Text(item.couponCode ?? 'N/A')),
        DataCell(Text(item.invoiceId ?? '')),
        DataCell(Text(DateFormat('dd-MM-yyyy')
            .format(item.bookingDate ?? DateTime.now()))),
        DataCell(Text('₹${item.amount}')),
        DataCell(
          AppTxtButton(
            title: 'Delete',
            onPressed: () {
              onTapDelete(item);
            },
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => list.length;

  @override
  int get selectedRowCount => 0;
}
