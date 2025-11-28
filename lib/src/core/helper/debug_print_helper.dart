import 'package:flutter/foundation.dart';

class DebugPrintHelper {
  static String _prefix = "DEBUG: ";

  // Method to print debug messages
  static void debugPrint(String message) {
    if (kDebugMode) {
      print(_prefix + message);
    }
  }

  // Method to set the prefix for debug messages
  static void setPrefix(String prefix) {
    _prefix = prefix;
  }
}
