// To parse this JSON data, do
//
//     final discountListResponseModel = discountListResponseModelFromJson(jsonString);

import 'dart:convert';

DiscountListResponseModel discountListResponseModelFromJson(String str) =>
    DiscountListResponseModel.fromJson(json.decode(str));

String discountListResponseModelToJson(DiscountListResponseModel data) =>
    json.encode(data.toJson());

class DiscountListResponseModel {
  List<Coupon>? coupons;
  int? code;

  DiscountListResponseModel({
    this.coupons,
    this.code,
  });

  factory DiscountListResponseModel.fromJson(Map<String, dynamic> json) =>
      DiscountListResponseModel(
        coupons: json["coupons"] == null
            ? []
            : List<Coupon>.from(
                json["coupons"]!.map((x) => Coupon.fromJson(x))),
        code: json["code"],
      );

  Map<String, dynamic> toJson() => {
        "coupons": coupons == null
            ? []
            : List<dynamic>.from(coupons!.map((x) => x.toJson())),
        "code": code,
      };
}

class Coupon {
  int? status;
  int? usagePerCoupon;
  int? ticketId;
  String? couponCode;
  String? generatedWith;
  DateTime? updated;
  int? usagePerUser;
  int? applyFor;
  String? couponTitle;
  int? couponId;
  DateTime? validFrom;
  Package? package;
  int? couponType;
  int? updatedBy;
  int? createdBy;
  int? usageCount;
  List<CouponUsageDetail>? couponUsageDetails;
  Event? event;
  DateTime? created;
  Ticket? ticket;
  int? valueFlat;
  int? valuePercentage;
  DateTime? validTill;
  bool isSelected;

  Coupon({
    this.status,
    this.usagePerCoupon,
    this.ticketId,
    this.couponCode,
    this.generatedWith,
    this.updated,
    this.usagePerUser,
    this.applyFor,
    this.couponTitle,
    this.couponId,
    this.validFrom,
    this.package,
    this.couponType,
    this.updatedBy,
    this.createdBy,
    this.usageCount,
    this.couponUsageDetails,
    this.event,
    this.created,
    this.ticket,
    this.valueFlat,
    this.valuePercentage,
    this.validTill,
    this.isSelected = false,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) => Coupon(
        status: json["status"],
        usagePerCoupon: json["usage_per_coupon"],
        ticketId: json["ticket_id"],
        couponCode: json["coupon_code"],
        generatedWith: json["generated_with"],
        updated:
            json["updated"] == null ? null : DateTime.parse(json["updated"]),
        usagePerUser: json["usage_per_user"],
        applyFor: json["apply_for"],
        couponTitle: json["coupon_title"],
        couponId: json["coupon_id"],
        validFrom: json["valid_from"] == null
            ? null
            : DateTime.parse(json["valid_from"]),
        package:
            json["package"] == null ? null : Package.fromJson(json["package"]),
        couponType: json["coupon_type"],
        updatedBy: json["updated_by"],
        createdBy: json["created_by"],
        usageCount: json["usage_count"],
        couponUsageDetails: json["coupon_usage_details"] == null
            ? []
            : List<CouponUsageDetail>.from(json["coupon_usage_details"]!
                .map((x) => CouponUsageDetail.fromJson(x))),
        event: json["event"] == null ? null : Event.fromJson(json["event"]),
        created:
            json["created"] == null ? null : DateTime.parse(json["created"]),
        ticket: json["ticket"] == null ? null : Ticket.fromJson(json["ticket"]),
        valueFlat: json["value_flat"],
        valuePercentage: json["value_percentage"],
        validTill: json["valid_till"] == null
            ? null
            : DateTime.parse(json["valid_till"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "usage_per_coupon": usagePerCoupon,
        "ticket_id": ticketId,
        "coupon_code": couponCode,
        "generated_with": generatedWith,
        "updated": updated?.toIso8601String(),
        "usage_per_user": usagePerUser,
        "apply_for": applyFor,
        "coupon_title": couponTitle,
        "coupon_id": couponId,
        "valid_from": validFrom?.toIso8601String(),
        "package": package?.toJson(),
        "coupon_type": couponType,
        "updated_by": updatedBy,
        "created_by": createdBy,
        "usage_count": usageCount,
        "coupon_usage_details": couponUsageDetails == null
            ? []
            : List<dynamic>.from(couponUsageDetails!.map((x) => x.toJson())),
        "event": event?.toJson(),
        "created": created?.toIso8601String(),
        "ticket": ticket?.toJson(),
        "value_flat": valueFlat,
        "value_percentage": valuePercentage,
        "valid_till": validTill?.toIso8601String(),
      };
}

class CouponUsageDetail {
  UsedByDetails? usedByDetails;
  double? couponValue;
  DateTime? created;

  CouponUsageDetail({
    this.usedByDetails,
    this.couponValue,
    this.created,
  });

  factory CouponUsageDetail.fromJson(Map<String, dynamic> json) =>
      CouponUsageDetail(
        usedByDetails: json["used_by_details"] == null
            ? null
            : UsedByDetails.fromJson(json["used_by_details"]),
        couponValue: double.tryParse(json["coupon_value"].toString())??json["coupon_value"],
        created:
            json["created"] == null ? null : DateTime.parse(json["created"]),
      );

  Map<String, dynamic> toJson() => {
        "used_by_details": usedByDetails?.toJson(),
        "coupon_value": couponValue,
        "created": created?.toIso8601String(),
      };
}

class UsedByDetails {
  dynamic lastName;
  int? userId;
  String? firstName;

  UsedByDetails({
    this.lastName,
    this.userId,
    this.firstName,
  });

  factory UsedByDetails.fromJson(Map<String, dynamic> json) => UsedByDetails(
        lastName: json["last_name"],
        userId: json["user_id"],
        firstName: json["first_name"],
      );

  Map<String, dynamic> toJson() => {
        "last_name": lastName,
        "user_id": userId,
        "first_name": firstName,
      };
}

class Event {
  String? eventName;
  int? eventId;

  Event({
    this.eventName,
    this.eventId,
  });

  factory Event.fromJson(Map<String, dynamic> json) => Event(
        eventName: json["event_name"],
        eventId: json["event_id"],
      );

  Map<String, dynamic> toJson() => {
        "event_name": eventName,
        "event_id": eventId,
      };
}

class Package {
  int? packageId;
  String? packageName;

  Package({
    this.packageId,
    this.packageName,
  });

  factory Package.fromJson(Map<String, dynamic> json) => Package(
        packageId: json["package_id"],
        packageName: json["package_name"],
      );

  Map<String, dynamic> toJson() => {
        "package_id": packageId,
        "package_name": packageName,
      };
}

class Ticket {
  String? ticketName;
  int? ticketId;

  Ticket({
    this.ticketName,
    this.ticketId,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
        ticketName: json["ticket_name"],
        ticketId: json["ticket_id"],
      );

  Map<String, dynamic> toJson() => {
        "ticket_name": ticketName,
        "ticket_id": ticketId,
      };
}
