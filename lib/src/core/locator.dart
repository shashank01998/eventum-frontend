import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/navigation_controller.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/login/controller/auth_controller.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/reset_password/controller/forgot_password_controller.dart';
import 'package:eventum_app/src/old_flow_feature/checkedin_verification/checkedin_verification_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/controller/dashboard_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/controller/admin_dashboard_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/create_discount_code/controller/create_discount_code_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_admin/controller/desk_admin_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_report/desk_report_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/discount_list/controller/discount_list_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/registrations/controller/admin_registrations_list_controller.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/old_flow_feature/talk/talk_controller.dart';
import 'package:get/instance_manager.dart';

// import '../old_flow_feature/speaker_dashboard/controller/speaker_dashboard_controller.dart';
// import '../old_flow_feature/startup_pitch_form/startup_pitch_form_controller.dart';
import '../routing/auth_helper_controller.dart';

Future<void> initServices() async {
  Get.put(EventDetailsController(), permanent: true);
  Get.put(ApiServices(), permanent: true);
  Get.put(AuthController(), permanent: true);
  Get.put(AuthHelperController(), permanent: true);
  Get.put(AuthChangeNotifier(), permanent: true);
  Get.put(ForgotPasswordController(), permanent: true);
  Get.lazyPut(() => DashboardController());
  Get.lazyPut(() => AdminDashboardController());
  Get.lazyPut(() => CreateDiscountCodeController());
  Get.lazyPut(() => DiscountListController());
  Get.lazyPut(() => NavigationController());
  Get.lazyPut(() => AdminRegistrationListController());
  Get.lazyPut(() => DeskReportController());
  Get.lazyPut(() => DeskAdminController());
  Get.lazyPut(() => TalkController());
  // Get.lazyPut(() => SpeakerDashboardController());
  // Get.lazyPut(() => StartupPitchFormController());
}
