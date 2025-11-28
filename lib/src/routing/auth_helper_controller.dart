import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

// 1) Suppose you have an AuthController like this:
class AuthHelperController extends GetxController {
  // RxBool that tracks login state:
  RxBool isLogin = false.obs;

// ...other fields and methods...
}

// 2) Create a ChangeNotifier that listens to isLogin and forwards notifications:
class AuthChangeNotifier extends ChangeNotifier {
  final AuthHelperController _auth = Get.find<AuthHelperController>();

  AuthChangeNotifier() {
    // Whenever isLogin changes, call notifyListeners()
    ever(_auth.isLogin, (_) => notifyListeners());
  }

  bool get loggedIn => _auth.isLogin.value;
}
