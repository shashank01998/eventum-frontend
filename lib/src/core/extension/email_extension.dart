import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }

  TimeOfDay toTimeOfDay() {
    try {
      // Try to parse as 12-hour format
      final DateFormat dateFormat12 = DateFormat.jm();
      final DateTime dateTime12 = dateFormat12.parse(this);
      return TimeOfDay(hour: dateTime12.hour, minute: dateTime12.minute);
    } catch (e) {
      print(e);
      // If fails, try to parse as 24-hour format
      final DateFormat dateFormat24 = DateFormat.Hm();
      final DateTime dateTime24 = dateFormat24.parse(this);
      return TimeOfDay(hour: dateTime24.hour, minute: dateTime24.minute);
    }
  }
}
