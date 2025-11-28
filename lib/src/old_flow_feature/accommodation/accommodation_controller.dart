import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/response_model/hotel_details_response_model.dart';
import 'package:get/get.dart';

class MyController extends GetxController {
  final apiServices = Get.put(ApiServices());
  Rx<HotelDetailsResponseModel> hotelDetailsResponseModel =
      HotelDetailsResponseModel().obs;
  Rx<RxStatus> status = RxStatus.loading().obs;

  void getHotelDetails() async {
    try {
      status.value = RxStatus.loading();
      hotelDetailsResponseModel.value = await apiServices.getHoteDetails();
      if (hotelDetailsResponseModel.value.status ?? false) {
        status.value = RxStatus.success();
      } else {
        status.value = RxStatus.error('Something went wrong.');
      }
    } catch (e) {
      status.value = RxStatus.error(e.toString());
    }
  }

  String getRoomNameFromType(String type) {
    switch (type) {
      case '1':
        return 'Single Room';
      case '2':
        return 'Double Room';
      // case 'triple':
      //   return 'Triple Room';
      // case 'quad':
      //   return 'Quad Room';
      // case 'queen':
      //   return 'Queen Room';
      // case 'king':
      //   return 'King Room';
      default:
        return 'Single Room';
    }
  }
}
