import 'package:eventum_app/src/core/response_model/desk_attendee_response.dart';
import 'package:eventum_app/src/core/response_model/registration_dashboard_response_model.dart';
import 'package:excel/excel.dart';
import 'package:intl/intl.dart';

class MyExcelHelper {
  void createRegistrationsExcel(List<Registration> list) {
    // automatically creates 1 empty sheet: Sheet1
    var excel = Excel.createExcel();
    excel.rename('Sheet1', 'Desk1');
    Sheet sheetObject = excel['Desk1'];

    List<CellValue> dataList = [
      TextCellValue('AttendeeName'),
       TextCellValue('PhoneNumber'),
       TextCellValue('Email'),
       TextCellValue('BookingUniqueCode'),
      TextCellValue('RegistrationDate'),
       TextCellValue('TicketNo'),
       TextCellValue('Organization'),
       TextCellValue('YearsOfExperience'),
       TextCellValue('Coupon Code'),
       TextCellValue('Invoice Id'),
       TextCellValue('T-shirt Size'),
       TextCellValue('Days attending'),
       TextCellValue('Networking Dinner'),
       TextCellValue('Amount'),
       TextCellValue('City'),
       TextCellValue('Country'),
       TextCellValue('GST Number'),
       TextCellValue('GST Name'),
       TextCellValue('GST address'),
       TextCellValue('PackageName'),
    ];
    /*
 *
 * Defines thin borders on the left and right of the cell, red thin border on the top
 * and blue medium border on the bottom.
 *
 */
    CellStyle cellStyle = CellStyle(
        leftBorder: Border(borderStyle: BorderStyle.Thin),
        rightBorder: Border(borderStyle: BorderStyle.Thin),
        topBorder: Border(
            borderStyle: BorderStyle.Thin, borderColorHex: ExcelColor.red),
        bottomBorder: Border(
            borderStyle: BorderStyle.Medium, borderColorHex: ExcelColor.blue),
        backgroundColorHex: ExcelColor.green50);

    sheetObject.setColumnAutoFit(0);
    sheetObject.setColumnAutoFit(1);
    sheetObject.setColumnAutoFit(2);
    sheetObject.setColumnAutoFit(3);
    sheetObject.setColumnAutoFit(4);
    sheetObject.setColumnAutoFit(5);
    sheetObject.setColumnAutoFit(6);
    sheetObject.setColumnAutoFit(7);
    sheetObject.setColumnAutoFit(8);
    sheetObject.setColumnAutoFit(9);
    sheetObject.setColumnAutoFit(10);
    sheetObject.setColumnAutoFit(11);
    sheetObject.setColumnAutoFit(12);
    sheetObject.setColumnAutoFit(13);
    sheetObject.setColumnAutoFit(14);
    sheetObject.setColumnAutoFit(15);
    sheetObject.setColumnAutoFit(16);
    sheetObject.setColumnAutoFit(17);
    sheetObject.setColumnAutoFit(18);
    sheetObject.setColumnAutoFit(19);
    sheetObject.setColumnAutoFit(20);
   // sheetObject.setDefaultRowHeight(30);
    sheetObject.setRowHeight(0,30);

    sheetObject.insertRowIterables(dataList, 0);

    for (int i = 0; i < 19; i++) {
      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
          .cellStyle = cellStyle;
    }

    list.sort((a, b) => b.bookingDate?.compareTo(a.bookingDate ?? DateTime.now()) ?? 0);
    for (int i = 0; i < list.length; i++) {
      List<CellValue> dataList1 = [
         TextCellValue('${list[i].firstName} ${list[i].lastName??''}'),
        TextCellValue('${list[i].phoneNumber}'),
        TextCellValue('${list[i].email}'),
        TextCellValue('${list[i].ticketCode}'),
        TextCellValue('${list[i].bookingDate?.toIso8601String()}'),
        TextCellValue('${list[i].bookingUniqueCode}'),
        TextCellValue(list[i].orgName??'N/A'),
        TextCellValue(list[i].yearsOfExperience??'N/A'),
         TextCellValue('${list[i].couponCode??'N/A'}'),
         TextCellValue('${list[i].invoiceId}'),
         TextCellValue(list[i].tShirtSize??'N/A'),
         TextCellValue('${list[i].eventDates}'),
         TextCellValue((list[i].addOnId??0) != 0?'Yes':'No'),
        TextCellValue('${list[i].amount}'),
        TextCellValue('${list[i].city}'),
        TextCellValue('${list[i].country}'),
        TextCellValue('${list[i].gStNumber}'),
        TextCellValue('${list[i].billOrganizationName}'),
        TextCellValue('${list[i].packageName}'),
      ];
     // dataList1[0] = TextCellValue('Deepak${i + 1}');
      sheetObject.insertRowIterables(dataList1, i + 1);
    }

// when you are in flutter web then save() downloads the excel file.

// Call function save() to download the file
    var fileBytes = excel.save(fileName: 'registration_data.xlsx');
  }

  void createDeskReportExcel(List<AttendeeItem> list) {
    // automatically creates 1 empty sheet: Sheet1
    var excel = Excel.createExcel();
    excel.rename('Sheet1', 'Desk1');
    Sheet sheetObject = excel['Desk1'];

    List<CellValue> dataList = [
      TextCellValue('AttendeeName'),
      TextCellValue('TicketNumber'),
      TextCellValue('DayAttend'),
      TextCellValue('T-ShirtSize'),
      TextCellValue('HaveT-Shirt'),
      TextCellValue('Dinner'),
      TextCellValue('Organization'),
      TextCellValue('Status'),
    ];
    /*
 *
 * Defines thin borders on the left and right of the cell, red thin border on the top
 * and blue medium border on the bottom.
 *
 */
    CellStyle cellStyle = CellStyle(
        leftBorder: Border(borderStyle: BorderStyle.Thin),
        rightBorder: Border(borderStyle: BorderStyle.Thin),
        topBorder: Border(
            borderStyle: BorderStyle.Thin, borderColorHex: ExcelColor.red),
        bottomBorder: Border(
            borderStyle: BorderStyle.Medium, borderColorHex: ExcelColor.blue),
        backgroundColorHex: ExcelColor.green50);

    sheetObject.setColumnAutoFit(0);
    sheetObject.setColumnAutoFit(1);
    sheetObject.setColumnAutoFit(2);
    sheetObject.setColumnAutoFit(3);
    sheetObject.setColumnAutoFit(4);
    sheetObject.setColumnAutoFit(5);
    sheetObject.setColumnAutoFit(6);
    sheetObject.setColumnAutoFit(7);
    // sheetObject.setDefaultRowHeight(30);
    sheetObject.setRowHeight(0,30);

    sheetObject.insertRowIterables(dataList, 0);

    for (int i = 0; i < 16; i++) {
      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
          .cellStyle = cellStyle;
    }

    list.sort((a, b) => a.firstName?.compareTo(b.firstName??'') ?? 0);
    for (int i = 0; i < list.length; i++) {
      List<CellValue> dataList1 = [
        TextCellValue('${list[i].firstName} ${list[i].lastName??''}'),
        TextCellValue('${list[i].bookingUniqueCode}'),
        TextCellValue(getDescriptionDateText(list[i].ticketStartDate??'', list[i].ticketEndDate??'')),
        TextCellValue('${list[i].tShirtSize}'),
        TextCellValue((list[i].haveTShirt ?? false) ? 'Available' : 'Not applicable'),
        TextCellValue('${list[i].network}'),
        TextCellValue(list[i].orgName??'N/A'),
        TextCellValue((list[i].checkinStatus??0) == 0 ? 'Not Done' : 'Checked-In'),
      ];
      // dataList1[0] = TextCellValue('Deepak${i + 1}');
      sheetObject.insertRowIterables(dataList1, i + 1);
    }

// when you are in flutter web then save() downloads the excel file.

// Call function save() to download the file
    var fileBytes = excel.save(fileName: 'desk_report_data.xlsx');
  }

  String getDescriptionDateText(String startDateStr, String endDateStr) {
    try {
      DateFormat dateFormat = DateFormat('EEE, dd MMM yyyy');
      DateTime startDate = dateFormat.parse(startDateStr);
      DateTime endDate = dateFormat.parse(endDateStr);
      Duration difference = endDate.difference(startDate);
      int days = difference.inDays + 1;
      String dsc = '';
      switch (days) {
        case 1:
          dsc =
          '${formatDateWithSuffix(startDate)} ${DateFormat('MMM').format(startDate).toUpperCase()}';
          break;
        case 2:
          dsc =
          '${formatDateWithSuffix(startDate)} and ${formatDateWithSuffix(endDate)} of ${DateFormat('MMM').format(endDate).toUpperCase()}';
          break;
        case 3:
          dsc =
          '${formatDateWithSuffix(startDate)}, ${formatDateWithSuffix(startDate.add(const Duration(days: 1)))} and ${formatDateWithSuffix(endDate)} of ${DateFormat('MMM').format(endDate).toUpperCase()}';
          break;
        default:
          dsc =
          '${formatDateWithSuffix(startDate)} - ${formatDateWithSuffix(endDate)} of ${DateFormat('MMM').format(endDate).toUpperCase()}';
          break;
      }
      return dsc;
    } catch (e) {
      print(e);
      return 'N/A';
    }
  }

  String formatDateWithSuffix(DateTime date) {
    final day = date.day;
    final suffix = day >= 11 && day <= 13
        ? 'th'
        : {1: 'st', 2: 'nd', 3: 'rd'}.containsKey(day % 10)
        ? {1: 'st', 2: 'nd', 3: 'rd'}[day % 10]
        : 'th';
    return "${date.day}$suffix";
  }
}
