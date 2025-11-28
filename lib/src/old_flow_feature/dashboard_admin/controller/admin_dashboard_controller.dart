import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/debug_print_helper.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/dashboard_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/dashboard_response_model.dart';
import 'package:eventum_app/src/core/response_model/generated_ticket_response_model.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:get/get.dart';

class AdminDashboardController extends GetxController {
  RxBool isLoading = false.obs;
  final apiServices = Get.put(ApiServices());
  Rx<DashboardResponseModel>? dashboardResponseModel =
      DashboardResponseModel().obs;
  Rx<GeneratedTicketResponseModel> generatedTicketResponseModel =
      GeneratedTicketResponseModel().obs;
  Rx<DashboardDetailsResponseModel> dashboardDetailsResponseModel =
      DashboardDetailsResponseModel().obs;
  RxBool showTicket = false.obs;
  RxBool isLogin = false.obs;

  String? firstName;

  @override
  void onInit() {
    getEvent();
    getDashboardDetails();
    super.onInit();
  }

  void getUserDetails() async {
    firstName = await SharedPrefHelper().getData(SharedPrefHelper.name);
  }

  void getEvent() async {
    showTicket(false);
    try {
      isLoading(true);
      String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
      // token = 'eyJhbGciOiJIUzI1NiIsImlhdCI6MTcxNjUzMjc3MiwiZXhwIjoxNzE2NTM0NTcyfQ.eyJ1c2VyX2lkIjoxMDMzfQ.eZTwWd4aVgK-LJzyqxSdTvmZ9z3iAOs_dR4eZBZNAFg';
      if (token == null || token.isEmpty) {
        isLogin(false);
        router.goNamed(AppRoute.auth.name);
        SnackBarHelper().showSnackBar('Please login.');
      }
      isLogin(true);
      DashboardResponseModel dashboardResponseModel =
          await apiServices.getUserEvent(token!);
      this.dashboardResponseModel?.value = dashboardResponseModel;
      update();
    } catch (e) {
      SnackBarHelper().showSnackBar('Something went wrong. Please try again.');
    } finally {
      isLoading(false);
    }
  }

  void getTicket(String bookingCode) async {
    isLoading(true);
    showTicket(true);
    try {
      generatedTicketResponseModel.value =
          await apiServices.getGeneratedTicket(bookingCode);
    } catch (e) {
      SnackBarHelper().showSnackBar('Something went wrong. Please try again.');
    } finally {
      isLoading(false);
    }
  }

  void getDashboardDetails() async {
    //https://uxindia.zensark.com//api/organizer/event-summary/3
    isLoading(true);
    String token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    try {
      dashboardDetailsResponseModel.value =
          await apiServices.getDashboardDetails('3', token);
      update();
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
