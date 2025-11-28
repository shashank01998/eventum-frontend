import 'package:get/get.dart';

class SnackBarHelper {
  void showSnackBar(String title) {
    Get.showSnackbar(GetSnackBar(
      title: 'Alert',
      message: title,
      duration: const Duration(milliseconds: 2000),
    ));
  }
}
