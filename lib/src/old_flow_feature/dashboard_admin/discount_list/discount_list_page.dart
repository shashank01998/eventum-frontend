import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:eventum_app/src/core/response_model/discount_list_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/discount_list/controller/discount_list_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/discount_list/widget/date_status_widget.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class DiscountListPage extends StatefulWidget {
  const DiscountListPage({super.key});

  @override
  State<DiscountListPage> createState() => _DiscountListPageState();
}

class _DiscountListPageState extends State<DiscountListPage> {
  String _searchQuery = '';
  final _searchCtr = TextEditingController();
  //final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
   // _scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  void dispose() {
 //   _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        gapH24,
        _buildTopBar(),
        gapH32,
        _buildSecondBar(),
        Expanded(
          child: DiscountCodesTable(searchQuery: _searchQuery),
        ),
        gapH16,
      ],
    );
  }

  Widget _buildTopBar() {
    return SizedBox(
      width: 1000,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              'Discount codes',
              textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.txtPrimaryColor,
                  ),
            ),
            const Expanded(child: SizedBox.shrink()),
            const SizedBox(width: 16),
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {
                // Handle notification action
              },
            ),
            gapW8,
            AppButton(
              '+ Add Discount',
              onPressed: () {
                context.goNamed(AppRoute.createDiscountCodePage.name);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondBar() {
    return SizedBox(
      width: 1000,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
        child: Row(
          children: [
            Visibility(
              visible: false,
              child: AppTxtButton(
                title: 'Delete',
                icon: const Icon(
                  Icons.delete,
                  color: Color(0xFF707070),
                ),
                onPressed: () {},
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
                isLeftIcon: true,
              ),
            ),
            const Expanded(child: SizedBox.shrink()),
            SizedBox(
              width: 300,
              child: AppTextField(
                hintText: 'Search',
                controller: _searchCtr,
                suffixIcon: const Icon(Icons.search),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value ?? '';
                  });
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DiscountCodesTable extends StatefulWidget {
  const DiscountCodesTable({super.key, required this.searchQuery});

  final String searchQuery;

  @override
  DiscountCodesTableState createState() => DiscountCodesTableState();
}

class DiscountCodesTableState extends State<DiscountCodesTable> {
  final controller = Get.find<DiscountListController>();
  int _rowsPerPage = PaginatedDataTable.defaultRowsPerPage;
  int _sortColumnIndex = 0;
  bool _sortAscending = true;
  bool _selectAll = false;

  void _sort<T>(Comparable<T> Function(Coupon d) getField, int columnIndex,
      bool ascending) {
    controller.discountListResponseModel.value.coupons?.sort((a, b) {
      if (!ascending) {
        final Coupon c = a;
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

  List<Coupon>? get _filteredDiscountCodes {
    if (widget.searchQuery.isEmpty) {
      return controller.discountListResponseModel.value.coupons ?? [];
    } else {
      return controller.discountListResponseModel.value.coupons?.where((code) {
        return code.couponCode!
                .toLowerCase()
                .contains(widget.searchQuery.toLowerCase()) /*||*/
            /*code.type.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            code.usage.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            code.expiryDate.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            code.status.toLowerCase().contains(_searchQuery.toLowerCase())*/
            ;
      }).toList();
    }
  }

  void _onRowSelected(bool? value, int index) {
    setState(() {
      _filteredDiscountCodes?[index].isSelected = value!;
      _selectAll = _filteredDiscountCodes!.every((code) => code.isSelected);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1000,
      child: Padding(
        padding: const EdgeInsets.only(
            left: Sizes.p16, right: Sizes.p16, top: Sizes.p16),
        child: Obx(
          () {
            if (controller.isLoading.value) {
              return const Center(
                child: CommonLoader(),
              );
            }
            if (controller.discountListResponseModel.value.code != 200) {
              return const Center(
                child: AppText('Something went wrong. Try again.'),
              );
            }
            return PaginatedDataTable2(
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
              rowsPerPage: _rowsPerPage,
              onRowsPerPageChanged: (int? value) {
                setState(() {
                  _rowsPerPage = value!;
                });
              },
              sortColumnIndex: _sortColumnIndex,
              sortAscending: _sortAscending,
              columns: [
                DataColumn2(
                  label: const Row(
                    children: [
                      AppText('Code Name'),
                    ],
                  ),
                  onSort: (int columnIndex, bool ascending) => _sort<String>(
                      (Coupon d) => d.couponCode ?? '', columnIndex, ascending),
                ),
                const DataColumn2(label: AppText('Type')),
                const DataColumn2(label: AppText('Usage')),
                DataColumn2(
                  label: const AppText('Expiry Date'),
                  onSort: (int columnIndex, bool ascending) => _sort<DateTime>(
                      (Coupon d) => d.validTill ?? DateTime.now(),
                      columnIndex,
                      ascending),
                ),
                const DataColumn2(label: AppText('Status')),
              ],
              source: DiscountCodeDataSource(
                  _filteredDiscountCodes ?? [], _onRowSelected),
            );
          },
        ),
      ),
    );
  }

/*List<DataRow2>? _buildRows(
      DiscountListResponseModel discountListResponseModel) {
    return discountListResponseModel.coupons?.map((row) {
      return DataRow2(
        selected: row.isSelected,
        cells: [
          DataCell(
            Row(
              children: [
                Checkbox(
                  value: row.isSelected,
                  onChanged: (bool? value) {
                    setState(() {
                      row.isSelected = value!;
                      if (!(value)) {
                        allSelected = false;
                      }
                    });
                  },
                ),
                AppText(row.couponCode ?? ''),
              ],
            ),
          ),
          DataCell(AppText(row.couponType == 1
              ? '${row.valueFlat ?? 0}'
              : '${row.valuePercentage ?? 0}%')),
          DataCell(
            AppText(
                '${row.couponUsageDetails?.length}/${row.usagePerCoupon ?? 1}'),
          ),
          DataCell(AppText(DateFormat('dd/MM/yyyy')
              .format(row.validTill ?? DateTime.now()))),
          DataCell(DateStatusWidget(
            date: row.validTill ?? DateTime.now(),
          )),
        ],
      );
    }).toList();
  }*/
}

class DiscountCodeDataSource extends DataTableSource {
  final List<Coupon> _discountCodes;
  final Function(bool?, int) onRowSelected;

  DiscountCodeDataSource(this._discountCodes, this.onRowSelected);

  @override
  DataRow getRow(int index) {
    assert(index >= 0);
    if (index >= _discountCodes.length) return null!;
    final Coupon row = _discountCodes[index];
    return DataRow.byIndex(
        index: index,
        selected: row.isSelected,
        onSelectChanged: (bool? value) {
          onRowSelected(value, index);
          notifyListeners();
        },
        cells: <DataCell>[
          DataCell(
            AppText(row.couponCode ?? ''),
          ),
          DataCell(AppText(row.couponType == 1
              ? '${row.valueFlat ?? 0}'
              : '${row.valuePercentage ?? 0}%')),
          DataCell(
            AppText(
                '${row.couponUsageDetails?.length}/${row.usagePerCoupon ?? 1}'),
          ),
          DataCell(AppText(DateFormat('dd/MM/yyyy')
              .format(row.validTill ?? DateTime.now()))),
          DataCell(DateStatusWidget(
            date: row.validTill ?? DateTime.now(),
          )),
        ]);
  }

  @override
  int get rowCount => _discountCodes.length;

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => 0;
}
