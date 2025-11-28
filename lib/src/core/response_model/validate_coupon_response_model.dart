// To parse this JSON data, do
//
//     final validateCouponResponseModel = validateCouponResponseModelFromJson(jsonString);

import 'dart:convert';

ValidateCouponResponseModel validateCouponResponseModelFromJson(String str) =>
    ValidateCouponResponseModel.fromJson(json.decode(str));

String validateCouponResponseModelToJson(ValidateCouponResponseModel data) =>
    json.encode(data.toJson());

class ValidateCouponResponseModel {
  String? message;
  int? code;
  bool? status;
  double? totalDiscounted;
  int? payOny;

  ValidateCouponResponseModel({
    this.message,
    this.code,
    this.status,
    this.totalDiscounted,
    this.payOny,
  });

  factory ValidateCouponResponseModel.fromJson(Map<String, dynamic> json) =>
      ValidateCouponResponseModel(
        message: json["message"],
        code: json["code"],
        status: json["status"],
        totalDiscounted: double.parse('${json["total_discounted"] ?? '0'}'),
        payOny: json["pay_ony"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "code": code,
        "status": status,
        "total_discounted": totalDiscounted,
        "pay_ony": payOny,
      };
}
