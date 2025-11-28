import 'dart:convert';

import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/extension/date_time_extension.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/coupon_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/discount_list/controller/discount_list_controller.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateDiscountCodeController extends GetxController {
  Rx<DiscountCodeModel> discountCodeModel =
      DiscountCodeModel(selectedTicket: []).obs;
  RxBool isLoading = false.obs;
  final _apiService = Get.put(ApiServices());
  CouponResponseModel? couponResponseModel;

  void generateCode(List<Map<String, dynamic>> vipList) async {
    try {
      isLoading(true);
      String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
      // token = 'eyJhbGciOiJIUzI1NiIsImlhdCI6MTcxNjUzMjc3MiwiZXhwIjoxNzE2NTM0NTcyfQ.eyJ1c2VyX2lkIjoxMDMzfQ.eZTwWd4aVgK-LJzyqxSdTvmZ9z3iAOs_dR4eZBZNAFg';
      if (token == null || token.isEmpty) {
        // isLogin(false);
        router.goNamed(AppRoute.auth.name);
        SnackBarHelper().showSnackBar('Please login.');
      }
      List<String> vipStringList = [];
      for (var element in vipList) {
        if (element['selected']) {
          vipStringList.add(element['title']);
        }
      }
      couponResponseModel = await _apiService.createCoupon(
        jsonEncode(discountCodeModel.value.toMap()
          ..addAll(
            {
              'vip_delegate': vipStringList,
            },
          )),
        token!,
      );
      if (couponResponseModel?.status ?? false) {
        SnackBarHelper().showSnackBar('Discount code created.');
        router.goNamed(AppRoute.discountListPage.name);
        Get.find<DiscountListController>().getDiscountList();
      } else {
        SnackBarHelper().showSnackBar(couponResponseModel?.message ?? '');
      }
      update();
    } catch (e) {
      debugPrint(e.toString());
      SnackBarHelper().showSnackBar('Something went wrong, try again later.');
    } finally {
      isLoading(false);
    }
  }
}

class DiscountCodeModel {
  bool generateUniqueCode;
  String? discountCodeName;
  String? discountDescription;
  String? discountType;
  int? discountValue;
  double? discountAmount;
  int? uniqueCode;
  int? usageLimit;
  DateTime? startDate;
  TimeOfDay? startTime;
  DateTime? endDate;
  TimeOfDay? endTime;
  List<int> selectedTicket;
  int? eventId;
  int? packageId;
  String? usagePerCoupon;

  DiscountCodeModel({
    this.generateUniqueCode = false,
    this.discountCodeName,
    this.discountDescription,
    this.discountType,
    this.discountValue,
    this.discountAmount,
    this.uniqueCode,
    this.usageLimit,
    this.startDate,
    this.startTime,
    this.endDate,
    this.endTime,
    required this.selectedTicket,
    this.eventId,
    this.packageId,
    this.usagePerCoupon,
  });

  //{"is_unique_codes":false,"coupon_code":null,"coupon_title":null,"coupon_type":2,"number_of_unique_codes":null,"usage_limit":null,"valid_from":null,"valid_till":null,"selectedTicket":[22],"event_id":3,"package_id":7,"usage_per_coupon":1,"value_percentage":null}
  Map<String, dynamic> toMap() {
    String? validFrom =
        startDate?.setTimeOfDay(startTime ?? TimeOfDay.now()).toIso8601String();
    String? validTill =
        endDate?.setTimeOfDay(endTime ?? TimeOfDay.now()).toIso8601String();
    return {
      'is_unique_codes': generateUniqueCode,
      'coupon_code': discountCodeName,
      'coupon_title': discountDescription,
      'coupon_type': discountValue,
      'number_of_unique_codes': uniqueCode,
      'usage_limit': usageLimit,
      'valid_from': validFrom,
      'valid_till': validTill,
      'apply_on_tickets': selectedTicket,
      'event_id': eventId,
      'package_id': packageId,
      'usage_per_coupon': 1,
    }..addAll(
        discountValue == 1
            ? {'value_flat': discountAmount}
            : {'value_percentage': discountAmount},
      );
  }
}
