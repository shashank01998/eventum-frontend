import 'package:flutter/material.dart';

extension DateTimeExtension on DateTime {
  DateTime setTimeOfDay(TimeOfDay time) {
    print(time);
    return DateTime(year, month, day, time.hour, time.minute).toUtc();
  }
}
