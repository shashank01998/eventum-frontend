import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:eventum_app/src/core/helper/my_excel_helper.dart';
import 'package:eventum_app/src/core/response_model/desk_attendee_response.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/app_bar_title.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_admin/controller/desk_admin_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_admin/widget/ticket_card_widget.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/helper/shared_pref_helper.dart';

class DeskAdminPage extends StatefulWidget {
  DeskAdminPage({super.key});

  @override
  State<DeskAdminPage> createState() => _DeskAdminPageState();
}

class _DeskAdminPageState extends State<DeskAdminPage> {
  final searchController = TextEditingController();
  int _rowsPerPage = PaginatedDataTable.defaultRowsPerPage;
  int _sortColumnIndex = 4;
  bool _sortAscending = false;
  String _searchQuery = '';
  final getController = Get.find<DeskAdminController>();

  void _sort<T>(Comparable<T> Function(AttendeeItem d) getField,
      int columnIndex, bool ascending) {
    getController.attendeeList?.sort((a, b) {
      if (!ascending) {
        final AttendeeItem c = a;
        a = b;
        b = c;
      }
      final Comparable<T> aValue = getField(a);
      final Comparable<T> bValue = getField(b);
      // Corrected check for bool type
      if (aValue is bool && bValue is bool) {
        // Convert bool to int for comparison: false -> 0, true -> 1
        return Comparable.compare(
            aValue == true ? 1 : 0, bValue == true ? 1 : 0);
      } else {
        // Default comparison for other types
        return Comparable.compare(aValue, bValue);
      }
    });
    setState(() {
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
    });
  }

  List<AttendeeItem>? get _filteredAttendeeList {
    if (_searchQuery.isEmpty) {
      return getController.attendeeList ?? [];
    } else {
      return getController.attendeeList?.where((code) {
        return '${code.firstName?.toLowerCase() ?? ''} ${code.lastName?.toLowerCase() ?? ''}'
                .contains(_searchQuery.toLowerCase()) ||
            ((code.attendeeUniqueId?.toLowerCase() ?? '')
                .contains(_searchQuery.toLowerCase())) ||
            ((code.orgName?.toLowerCase() ?? '')
                .contains(_searchQuery.toLowerCase())) ||
            ((code.bookingUniqueCode?.toLowerCase() ?? '')
                .contains(_searchQuery.toLowerCase()));
      }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<DeskAdminController>(builder: (controller) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  AppBar(
                    backgroundColor: Colors.white,
                    //foregroundColor: Colors.grey,
                    surfaceTintColor: Colors.white,
                    elevation: 3,
                    shadowColor: Colors.black26,
                    //  leadingWidth: Responsive.isDesktop(context)?250:null,
                    leading: Visibility(
                      visible: !Responsive.isDesktop(context),
                      child: AppIconButton(
                        icon: const Icon(Icons.menu),
                        onPressed: () {},
                      ),
                    ),
                    centerTitle: false,
                    title: const AppBarTitle(
                      title: 'Desk report',
                      icon: Icons.desk,
                    ),
                    actions: [
                      Visibility(
                        visible: Responsive.isDesktop(context),
                        replacement: AppIconButton(
                          icon: const Icon(Icons.home),
                          onPressed: () {
                            context.go('/');
                          },
                        ),
                        child: AppTxtButton(
                          title: 'Home',
                          onPressed: () {
                            context.go('/');
                          },
                        ),
                      ),
                      Visibility(
                        visible: Responsive.isDesktop(context),
                        replacement: AppIconButton(
                          icon: const Icon(Icons.logout),
                          onPressed: () async {},
                        ),
                        child: AppTxtButton(
                          title: 'Logout',
                          onPressed: () async {
                            await SharedPrefHelper().clear();
                            context.go('/');
                          },
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                          Sizes.p16, Sizes.p16, Sizes.p16, Sizes.p24),
                      child: Column(
                        children: [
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
                              gapW12,
                              SizedBox(
                                width: 200,
                                child: AppDropdownInput<String>(
                                  getLabel: (value) => value,
                                  value: controller.selectedRequest?.reportDate,
                                  onChanged: (value) {
                                    controller.onDateChange(value);
                                  },
                                  labelText: 'Take Report by Day',
                                  hintText: 'Select',
                                  options: controller.requests
                                      .map((e) => e.reportDate)
                                      .toList(),
                                ),
                              ),
                              gapW12,
                              SizedBox(
                                width: 200,
                                child: AppDropdownInput<String>(
                                  getLabel: (value) => value,
                                  value: controller.selectedDesk?.name,
                                  onChanged: (value) {
                                    controller.onDeskChange(value);
                                  },
                                  labelText: 'Take Report by Day',
                                  hintText: 'Select',
                                  options: controller.deskList
                                      .map((e) => e.name)
                                      .toList(),
                                ),
                              ),
                              const Expanded(child: SizedBox.shrink()),
                              /*AppButton(
                                'Download',
                                onPressed: () {
                                  if (_filteredAttendeeList != null) {
                                    MyExcelHelper().createDeskReportExcel(
                                        _filteredAttendeeList!);
                                  }
                                },
                              ),*/
                              gapW4,
                              AppButton(
                                'Refresh',
                                onPressed: () {
                                  controller.onDeskChange(
                                      controller.selectedDesk?.name ?? '');
                                },
                              ),
                            ],
                          ),
                          gapH16,
                          Expanded(
                            child: Visibility(
                              visible: !controller.isLoading,
                              replacement: const Center(
                                child: CommonLoader(),
                              ),
                              child: Visibility(
                                visible:
                                    _filteredAttendeeList?.isNotEmpty ?? false,
                                replacement: const Center(
                                  child: AppText('No list available.'),
                                ),
                                child: PaginatedDataTable2(
                                  minWidth: 1000,
                                  rowsPerPage: _rowsPerPage,
                                  onRowsPerPageChanged: (int? value) {
                                    setState(() {
                                      _rowsPerPage = value!;
                                    });
                                  },
                                  sortColumnIndex: _sortColumnIndex,
                                  sortAscending: _sortAscending,
                                  dataTextStyle: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors.txtPrimaryColor,
                                      ),
                                  columns: [
                                    DataColumn2(
                                      label: const Text('Name'),
                                      onSort: (int columnIndex,
                                              bool ascending) =>
                                          _sort<String>(
                                              (AttendeeItem d) =>
                                                  '${d.firstName ?? ''} ${d.lastName ?? ''}',
                                              columnIndex,
                                              ascending),
                                    ),
                                    DataColumn(
                                      label: const Text('Ticket no'),
                                      onSort:
                                          (int columnIndex, bool ascending) =>
                                              _sort<String>(
                                                  (AttendeeItem d) =>
                                                      d.attendeeUniqueId ?? '',
                                                  columnIndex,
                                                  ascending),
                                    ),
                                    const DataColumn(
                                      label: Text('Days Attended'),
                                    ),
                                    DataColumn(
                                      label: const Text('T-shirt size'),
                                      onSort:
                                          (int columnIndex, bool ascending) =>
                                              _sort<String>(
                                                  (AttendeeItem d) =>
                                                      d.tShirtSize ?? '',
                                                  columnIndex,
                                                  ascending),
                                    ),
                                    const DataColumn(
                                      label: Text('Have T-shirt'),
                                    ),
                                    const DataColumn(label: Text('Dinner')),
                                    DataColumn(
                                      label: const Text('Organization'),
                                      onSort:
                                          (int columnIndex, bool ascending) =>
                                              _sort<String>(
                                                  (AttendeeItem d) =>
                                                      d.orgName ?? '',
                                                  columnIndex,
                                                  ascending),
                                    ),
                                    DataColumn(label: Text('Status')),
                                    DataColumn(
                                      label: const Text('Checked in'),
                                      onSort: (int columnIndex,
                                              bool ascending) =>
                                          _sort<String>(
                                              (AttendeeItem d) =>
                                                  d.checkinStatus.toString(),
                                              columnIndex,
                                              ascending),
                                    ),
                                  ],
                                  source: MyDataTableSource(
                                      list: _filteredAttendeeList ?? [],
                                      controller: controller,
                                      onTap: (index) async {
                                        bool result = await controller.checkIn(
                                            _filteredAttendeeList?[index]
                                                    .attendeeUniqueId ??
                                                '',
                                            _filteredAttendeeList?[index]
                                                    .checkinStatus
                                                    .toString() ??
                                                '',
                                            '${_filteredAttendeeList?[index].firstName ?? ''} ${_filteredAttendeeList?[index].lastName ?? ''}');
                                        if (result) {
                                          if (_filteredAttendeeList?[index]
                                                  .checkinStatus ==
                                              1) {
                                            _filteredAttendeeList?[index]
                                                .checkinStatus = 2;
                                          } else {
                                            _filteredAttendeeList?[index]
                                                .checkinStatus = 1;
                                          }
                                          controller.update();
                                        }
                                      }),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Visibility(
              visible: false,
              child: Container(
                width: 430,
                height: MediaQuery.of(context).size.height,
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        offset: Offset(0, 1),
                        blurRadius: 2,
                        color: Colors.black12)
                  ],
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: Sizes.p16),
                      child: Row(
                        children: [
                          Expanded(
                            child: AppText(
                              'New Verified Attendees',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    color: AppColors.txtPrimaryColor,
                                  ),
                            ),
                          ),
                          AppIconButton(
                            icon: const Icon(Icons.refresh),
                            onPressed: () {},
                          )
                        ],
                      ),
                    ),
                    gapH8,
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        padding:
                            const EdgeInsets.symmetric(horizontal: Sizes.p16),
                        itemBuilder: (context, index) {
                          return const TickerCardWidget(
                            name: "John Doe",
                            location: "Hyderabad",
                            days: "2",
                            dates: "17 & 18 of SEP",
                            ticketNumber: "W2U401CRJI5",
                            size: "L",
                          );
                        },
                        itemCount: 13,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}

class MyDataTableSource extends DataTableSource {
  final List<AttendeeItem> list;
  final DeskAdminController controller;
  final Function(int) onTap;

  MyDataTableSource({
    required this.list,
    required this.controller,
    required this.onTap,
  });

  @override
  DataRow getRow(int index) {
    AttendeeItem item = list[index];
    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(Text('${item.firstName ?? ''} ${item.lastName ?? ''}')),
        DataCell(Text(item.bookingUniqueCode ?? '')),
        DataCell(Text(controller.getDescriptionDateText(
            item.ticketStartDate ?? '', item.ticketEndDate ?? ''))),
        DataCell(Text(item.tShirtSize ?? '')),
        DataCell(
            Text((item.haveTShirt ?? false) ? 'Available' : 'Not applicable')),
        DataCell(Text((item.network ?? false) ? 'Yes' : 'No')),
        DataCell(Text(item.orgName ?? '')),
        DataCell(
          AppText(
            (item.checkinStatus ?? 0) == 0 ? 'Not Done' : 'Checked-In',
            textStyle:
                const TextStyle(fontSize: 12, color: AppColors.greenColor),
            icon: const Icon(
              Icons.check,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
        DataCell(
          SizedBox(
            width: 500,
            child: item.checkinStatus == 2
                ? AppButton(
                    'Received',
                    textStyle: const TextStyle(fontSize: 12),
                    backgroundColor: AppColors.successColor,
                    icon: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 18,
                    ),
                    isLeftIcon: true,
                    minimumSize: const Size(110, 30),
                    onPressed: () {
                      Get.defaultDialog(
                          title: 'Confirmation',
                          middleText: 'Do you want change status?',
                          textConfirm: 'Yes',
                          textCancel: 'No',
                          onConfirm: () {
                            onTap(index);
                            Get.back();
                          },
                          onCancel: () {
                            Get.back();
                          });
                    },
                  )
                : AppTxtButton(
                    title: 'Check In',
                    minimumSize: const Size(110, 30),
                    shape: RoundedRectangleBorder(
                        side: const BorderSide(
                          color: AppColors.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(Sizes.p8)),
                    onPressed: () {
                      onTap(index);
                    },
                  ),
          ),
        ),
      ],
    );
  }

  void _checkIn(int index) {
    // _data[index]['checked_in'] = !_data[index]['checked_in'];
    notifyListeners();
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => list.length;

  @override
  int get selectedRowCount => 0;
}
