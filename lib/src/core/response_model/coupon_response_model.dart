// To parse this JSON data, do
//
//     final couponResponseModel = couponResponseModelFromJson(jsonString);

import 'dart:convert';

CouponResponseModel couponResponseModelFromJson(String str) => CouponResponseModel.fromJson(json.decode(str));

String couponResponseModelToJson(CouponResponseModel data) => json.encode(data.toJson());

class CouponResponseModel {
  String? message;
  List<String>? data;
  int? code;
  bool? status;

  CouponResponseModel({
    this.message,
    this.data,
    this.code,
    this.status,
  });

  factory CouponResponseModel.fromJson(Map<String, dynamic> json) => CouponResponseModel(
    message: json["message"],
    data: json["data"] == null ? [] : List<String>.from(json["data"]!.map((x) => x)),
    code: json["code"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
    "code": code,
    "status": status,
  };
}
