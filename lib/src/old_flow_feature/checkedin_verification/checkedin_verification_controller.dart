import 'dart:convert';

import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/response_model/participent_validate_model.dart';
import 'package:get/get.dart';

class CheckedinVerificationController extends GetxController {
  final apiServices = Get.find<ApiServices>();
  bool isLoading = false;
  ParticientValidateModel? particientValidateModel;

  validateCode(String text) async {
    var request = {"searchBy": 2, "searchWord": "MqkBO8WP6Q8", "event_id": 3};
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    isLoading = true;
    update();
    particientValidateModel = await apiServices.validateCode(
      '3',
      text,
    );
    isLoading = false;
    update();
  }
}
