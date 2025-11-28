import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/response_model/desk_attendee_response.dart';
import 'package:eventum_app/src/core/response_model/desk_report_response.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_report/deskt_report_page.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DeskAdminController extends GetxController {
  final apiServices = Get.put(ApiServices());
  DeskReportResponse? deskReportResponse;
  List<AttendeeItem>? attendeeList;
  List<Request> requests = [];
  List<Desk> deskList = [];
  bool isLoading = false;

  Request? selectedRequest;
  Desk? selectedDesk;

  @override
  void onInit() {
    super.onInit();
    getDeskReportByEventId();
  }

  Future<void> getDeskReportByEventId() async {
    try {
      isLoading = true;
      update();
      String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
      deskReportResponse =
          await apiServices.getDeskReportByEventId('3', token!);
      if (deskReportResponse?.status == 200) {
        requests = deskReportResponse?.requests ?? [];
      } else if (deskReportResponse?.status == 401) {
        await SharedPrefHelper().clear();
        Get.to('/');
      }
    } catch (e) {
      print(e);
    }
    isLoading = false;
    update();
  }

  void getDeskList() {}

  void getUserList() {}

  void onDateChange(String? value) {
    selectedRequest =
        requests.firstWhereOrNull((element) => element.reportDate == value);
    if (selectedRequest != null) {
      deskList = selectedRequest?.deskList ?? [];
      selectedDesk = null;
    }
    update();
  }

  void onDeskChange(String? deskName) async {
    selectedDesk = selectedRequest?.deskList
        .firstWhereOrNull((element) => element.name == deskName);
    isLoading = true;
    update();
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    DeskAttendeeResponse deskAttendeeResponse =
        await apiServices.getDeskAttendeeByDeskReportId(
            selectedDesk?.deskReportId.toString() ?? '', token!);
    if (deskAttendeeResponse.status == 200) {
      attendeeList = deskAttendeeResponse.list;
    }
    isLoading = false;
    update();
  }

  Future<bool> checkIn(
      String ticketUniqueId, String status, String name) async {
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    bool isCheckIn = false;
    try {
      isLoading = true;
      update();
      if (status == '1') {
        status = '2';
      } else {
        status = '1';
      }
      int result = await apiServices.checkIn(ticketUniqueId, status, token!);
      if (result == 200) {
        showInfoDialog('Success', '$name Check-In successfully.');
        isCheckIn = true;
      } else {
        showInfoDialog('Error', 'Something went wrong.');
      }
    } catch (e) {
      print(e);
    }

    isLoading = false;
    update();
    return isCheckIn;
  }

  showInfoDialog(String title, String message) {
    Get.defaultDialog(
        title: title,
        middleText: message,
        textConfirm: 'OK',
        onConfirm: () {
          Get.back();
        });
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
