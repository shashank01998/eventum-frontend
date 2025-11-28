import 'package:get/get.dart';

class NavigationController extends GetxController {
  var selectedPage = 0.obs;

  void selectPage(int page) {
    selectedPage.value = page;
  }
}