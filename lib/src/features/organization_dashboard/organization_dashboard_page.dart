import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/features/event_setup/event_create_page.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrganizationDashboardPage extends StatefulWidget {
  const OrganizationDashboardPage({super.key});

  @override
  State<OrganizationDashboardPage> createState() =>
      _OrganizationDashboardPageState();
}

class _OrganizationDashboardPageState extends State<OrganizationDashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          LefDrawer(),
          gapW32,
          Expanded(
            child: Column(
              children: [
                gapH16,
                Row(
                  children: [
                    Expanded(
                      child: AppText('Events 1'),
                    ),
                    AppTxtButton(
                      title: 'Filter',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(),
                      onPressed: () {},
                      isLeftIcon: true,
                      icon: Icon(
                        Icons.filter_list_sharp,
                        color: AppColors.activeColor,
                      ),
                    ),
                    gapW8,
                    SizedBox(
                      width: 250,
                      child: AppTextField(
                        hintText: 'Find an event...',
                        labelText: '',
                        suffixIcon: const Icon(Icons.search),
                        controller: TextEditingController(),
                        onChanged: (value) {},
                      ),
                    ),
                    gapW8,
                    AppButton(
                      'New Event',
                      onPressed: () {
                        context.goNamed(AppRoute.eventCreatePage.name);
                      },
                      icon: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                      isLeftIcon: true,
                    ),
                  ],
                ),
                gapH24,
                Expanded(
                  child: dataTable(),
                ),
                gapH24,
              ],
            ),
          ),
          gapW32,
        ],
      ),
    );
  }

  Widget dataTable() {
    return PaginatedDataTable2(
      columns: [
        DataColumn2(
          label: const Text('Event Type'),
        ),
        const DataColumn2(label: Text('Date')),
        const DataColumn2(label: Text('Status')),
        const DataColumn2(label: Text('Actoin'), fixedWidth: 100),
      ],
      headingRowColor: MaterialStateProperty.resolveWith(
          (states) => AppColors.dayBgGreyColor),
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
      source: _DataSource(['']),
      rowsPerPage: 10,
      onRowsPerPageChanged: (int? value) {},
    );
  }
}

class _DataSource extends DataTableSource {
  final List<String> list;

  _DataSource(
    this.list,
  );

  @override
  DataRow getRow(int index) {
    assert(index >= 0);
    if (index >= list.length) return null!;
    final String item = list[index];
    return DataRow.byIndex(
      index: index,
      color: MaterialStateProperty.resolveWith((states) => Colors.white),
      cells: [
        DataCell(Text('UXINDIN25')),
        DataCell(Text('17th Sep - 21st Sep\' 25')),
        DataCell(Text('Scheduled')),
        DataCell(
          PopupMenuButton(
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  padding: EdgeInsets.zero,
                  child: AppTxtButton(
                    title: 'Duplicate',
                    onPressed: () {},
                    isLeftIcon: true,
                    icon: Icon(Icons.copy),
                  ),
                ),
                PopupMenuItem(
                  padding: EdgeInsets.zero,
                  child: AppTxtButton(
                    title: 'Archive',
                    onPressed: () {},
                    isLeftIcon: true,
                    icon: Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                    ),
                  ),
                ),
              ];
            },
            surfaceTintColor: Colors.white,
            color: Colors.white,
            offset: const Offset(80, 25),
            elevation: 20,
            child: Icon(Icons.more_vert),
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
