import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/routing/auth_helper_controller.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool signUpSuccess = false.obs;
  final apiServices = Get.put(ApiServices());

  // Login Function
  Future<bool> login(String email, String password) async {
    //TODO: remove below line
    // router.goNamed(AppRoute.createOrganizationPage.name);//testing only
    isLoading(true);
    try {
      final response = await apiServices.login(email, password);
      if (response.status ?? false) {
        final authCtrl = Get.find<AuthHelperController>();
        authCtrl.isLogin.value = true;
        //var data = response.body;
        // Handle successful login, e.g., save token, navigate to another page
        SnackBarHelper().showSnackBar('Login Success');
        SharedPrefHelper().set(SharedPrefHelper.token, response.token);
        SharedPrefHelper().set(SharedPrefHelper.name, response.firstName);
        SharedPrefHelper().set(SharedPrefHelper.uId, response.uid);
        SharedPrefHelper().set(SharedPrefHelper.userType, response.userType);
        isLoading(false);

        if (response.userType == 3) {
          /// speaker user
          router.goNamed(AppRoute.dashboardPage.name);
        } else if (response.userType == 3) {
          /// normal user
          router.goNamed(AppRoute.dashboardPage.name);
        } else if (response.userType == 2) {
          /// organization user
          router.goNamed(AppRoute.discountListPage.name);
          // router.goNamed(AppRoute.adminDashboardPage.name);
        } else if (response.userType == 1) {
          /// admin user
          router.goNamed(AppRoute.adminDashboardPage.name);
        } else if (response.userType == 5) {
          //temp for testing now 09-09-2024
          /// desk admin user
          router.goNamed(AppRoute.deskAdminPage.name);
        }
        return true;
      } else if (response.message == 'email_not_verified') {
        SnackBarHelper().showSnackBar('Please verify email before login.');
      } else {
        isLoading(false);
        SnackBarHelper().showSnackBar(
            (response.message != null) ? response.message! : 'Login failed.');
        return false;
      }
    } catch (e) {
      SnackBarHelper().showSnackBar('Something went wrong. Please try again.');
    } finally {
      isLoading(false);
    }
    return false;
  }

  // Signup Function
  Future<bool> signup(
      String firstName, String lastName, String email, String password) async {
    isLoading(true);
    try {
      final response =
          await apiServices.signup(firstName, lastName, email, password);
      if (response.statusCode == 201 || response.statusCode == 200) {
        var data = response.body;
        // Handle successful signup, e.g., save token, navigate to another page
        SnackBarHelper().showSnackBar(
            'Signup successful! We\'ve sent you a verification email. Please check your inbox and verify your email address to continue.');
        return true;
      } else if (response.statusCode == 409) {
        SnackBarHelper().showSnackBar('Email already exist.');
        return false;
      } else {
        var errorData = response.body;
        SnackBarHelper().showSnackBar('Signup Failed');
        return false;
      }
    } catch (e) {
      SnackBarHelper().showSnackBar('Something went wrong. Please try again.');
    } finally {
      isLoading(false);
    }
    return false;
  }

  void verifyEmail(String? token) async {
    if (token?.isNotEmpty ?? false) {
      final response = await apiServices.verifyEmail(token);
      SnackBarHelper().showSnackBar('Email verified, Login now.');
    }
  }

  void verifySpeakerInvitation(String? token, String? eventId) async {
    if ((token?.isNotEmpty ?? false) && (eventId?.isNotEmpty ?? false)) {
      await apiServices.confirmSpeakerInvitation(token ?? '', eventId ?? '');
    }
  }

  void verifyCoSpeakerInvitation(String? token, String? talkId) async {
    if ((token?.isNotEmpty ?? false) && (talkId?.isNotEmpty ?? false)) {
      await apiServices.confirmCoSpeakerInvitation(token ?? '', talkId ?? '');
    }
  }
}
