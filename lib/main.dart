import 'package:eventum_app/src/app.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:flutter/material.dart';
import 'package:url_strategy/url_strategy.dart';

void main() async{
  await initServices();
  //setPathUrlStrategy();
  runApp(const MyApp());
}