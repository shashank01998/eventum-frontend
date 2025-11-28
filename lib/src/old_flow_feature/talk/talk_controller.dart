import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/response_model/talk_list_response.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class TalkController extends GetxController {
  var isLoading = true.obs;
  RxBool isPrimarySpeaker = false.obs;
  RxList<TalkList> talks = <TalkList>[].obs;
  final apiServices = Get.put(ApiServices());

  @override
  void onInit() {
    super.onInit();
    fetchTalks();
  }

  Future<void> fetchTalks() async {
    // Simulate API delay
    try {
      List<TalkList> items = await apiServices.getTalkList('3');
      talks.value =
          items.where((talk) => talk.talkType == 'Startup Pitch').toList();
      isPrimarySpeaker.value = talks
              .firstWhere((value) => value.primarySpeaker ?? false)
              .primarySpeaker ??
          false;
    } on UnauthenticatedException {
      // we already redirected to login
    } on ApiException catch (err) {
      // handle other API errors
      print(err);
    } catch (err) {
      // handle network or unexpected errors
      print(err);
    }
    isLoading(false);
  }

  void deleteTalk(int id) {
    // call delete API then update list
    //  talks.removeWhere((t) => t.id == id);
  }
}

// Model for a Talk (replace with your real model as needed)
class Talk {
  final int id;
  final String title;
  final int speakerCount;
  final String format;
  final DateTime submissionDate;
  final String status;

  Talk({
    required this.id,
    required this.title,
    required this.speakerCount,
    required this.format,
    required this.submissionDate,
    required this.status,
  });
}
