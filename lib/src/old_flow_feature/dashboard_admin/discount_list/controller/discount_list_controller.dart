import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/response_model/discount_list_response_model.dart';
import 'package:get/get.dart';

class DiscountListController extends GetxController {
  final _api = Get.put(ApiServices());
  RxBool isLoading = false.obs;
  Rx<DiscountListResponseModel> discountListResponseModel =
      DiscountListResponseModel().obs;

  @override
  void onInit() {
    getDiscountList();
    super.onInit();
  }

  void getDiscountList() async {
    isLoading(true);
    String token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    try {
      discountListResponseModel.value = await _api.getDiscountList('3', token);
      discountListResponseModel.value.coupons = discountListResponseModel.value.coupons?.reversed.toList();
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  String checkDateStatus(DateTime date) {
    DateTime currentDate = DateTime.now();

    if (date.isBefore(currentDate)) {
      return "Expired";
    } else {
      return "Active";
    }
  }
}
