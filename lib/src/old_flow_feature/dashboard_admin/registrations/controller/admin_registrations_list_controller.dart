import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/response_model/desk_report_response.dart';
import 'package:eventum_app/src/core/response_model/registration_dashboard_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_report/desk_report_controller.dart';
import 'package:get/get.dart';

class AdminRegistrationListController extends GetxController {
  RxBool isLoading = false.obs;
  final apiServices = Get.put(ApiServices());
  Rx<RegistrationDashboardResponseModel> responseModel =
      RegistrationDashboardResponseModel().obs;
  DeskReportResponse? deskReportResponse;

  void getRegisteredUserList(String eventId, {bool sort = true}) async {
    isLoading(true);
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    responseModel.value =
        await apiServices.getRegisteredUserDashboardDetails(eventId, token!);

    if (sort) {
      _sort<DateTime>(
          (Registration d) => d.bookingDate ?? DateTime.now(), 4, false);
    }
    await getDeskReportByEventId();
    isLoading(false);
    update();
  }

  void _sort<T>(Comparable<T> Function(Registration d) getField,
      int columnIndex, bool ascending) {
    responseModel.value.registrations?.sort((a, b) {
      if (!ascending) {
        final Registration c = a;
        a = b;
        b = c;
      }
      final Comparable<T> aValue = getField(a);
      final Comparable<T> bValue = getField(b);
      return Comparable.compare(aValue, bValue);
    });
  }

  Future<void> getDeskReportByEventId() async {
    try {
      String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
      deskReportResponse =
          await apiServices.getDeskReportByEventId('3', token!);
    } catch (e) {
      print(e);
    }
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

  void delete(String ticketId) async {
    isLoading(true);
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    bool result = await apiServices.deleteParticipent(ticketId, token!);
    isLoading(false);
    update();
    getRegisteredUserList('3');
  }
}
