import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final apiServices = Get.put(ApiServices());
  RxBool isLoading = false.obs;
  final emailCtr = TextEditingController();
  Future<bool> sendEmail(String email) async {
    try {
      isLoading(true);
      var res = await apiServices.forgotPassword(email);
      if (res.status ?? false) {
        emailCtr.clear();
        SnackBarHelper()
            .showSnackBar('Reset email sent, please check your mail box.');

      } else if (res.code == 403) {
        SnackBarHelper().showSnackBar('Email not found.');
      } else {
        SnackBarHelper()
            .showSnackBar('Something went wrong. Please try again.');
      }
      isLoading(false);
      return res.status ?? false;
    } catch (e) {
      SnackBarHelper().showSnackBar('Something went wrong. Please try again.');
    } finally {
      isLoading(false);
    }
    return false;
  }

  Future<bool> resetPassword(String password, String token) async {
    try {
      isLoading(true);
      var res = await apiServices.resetPassword(password, token);
      if (res.status ?? false) {
        SnackBarHelper().showSnackBar('Use your new password to login.');
      } else {
        SnackBarHelper()
            .showSnackBar('Something went wrong. Please try again.');
      }
      isLoading(false);
      return res.status ?? false;
    } catch (e) {
      SnackBarHelper().showSnackBar('Something went wrong. Please try again.');
    } finally {
      isLoading(false);
    }
    return false;
  }

  @override
  void dispose() {
    emailCtr.dispose();
    super.dispose();
  }
}
