// To parse this JSON data, do
//
//     final registrationDashboardResponseModel = registrationDashboardResponseModelFromJson(jsonString);

import 'dart:convert';

RegistrationDashboardResponseModel registrationDashboardResponseModelFromJson(
        String str) =>
    RegistrationDashboardResponseModel.fromJson(json.decode(str));

String registrationDashboardResponseModelToJson(
        RegistrationDashboardResponseModel data) =>
    json.encode(data.toJson());

class RegistrationDashboardResponseModel {
  String? message;
  int? totalRegistrations;
  int? checkedCount;
  int? uncheckedCount;
  List<TshirtsDetail>? tshirtsDetails;
  TypeOfRegistrationsCount? typeOfRegistrationsCount;
  GenderDetails? genderDetails;
  List<Registration>? registrations;
  int? code;

  RegistrationDashboardResponseModel({
    this.checkedCount,
    this.uncheckedCount,
    this.message,
    this.totalRegistrations,
    this.tshirtsDetails,
    this.typeOfRegistrationsCount,
    this.genderDetails,
    this.registrations,
    this.code,
  });

  factory RegistrationDashboardResponseModel.fromJson(
          Map<String, dynamic> json) =>
      RegistrationDashboardResponseModel(
        uncheckedCount: json["unchecked_count"],
        checkedCount: json["checked_count"],
        message: json["message"],
        totalRegistrations: json["total_registrations"],
        tshirtsDetails: json["tshirts_details"] == null
            ? []
            : List<TshirtsDetail>.from(
                json["tshirts_details"]!.map((x) => TshirtsDetail.fromJson(x))),
        typeOfRegistrationsCount: json["type_of_registrations_count"] == null
            ? null
            : TypeOfRegistrationsCount.fromJson(
                json["type_of_registrations_count"]),
        genderDetails: json["gender_details"] == null
            ? null
            : GenderDetails.fromJson(json["gender_details"]),
        registrations: json["registrations"] == null
            ? []
            : List<Registration>.from(
                json["registrations"]!.map((x) => Registration.fromJson(x))),
        code: json["code"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "total_registrations": totalRegistrations,
        "tshirts_details": tshirtsDetails == null
            ? []
            : List<dynamic>.from(tshirtsDetails!.map((x) => x.toJson())),
        "type_of_registrations_count": typeOfRegistrationsCount?.toJson(),
        "gender_details": genderDetails?.toJson(),
        "registrations": registrations == null
            ? []
            : List<dynamic>.from(registrations!.map((x) => x.toJson())),
        "code": code,
      };
}

class GenderDetails {
  int? the1;
  int? the2;
  int? the3;

  GenderDetails({
    this.the1,
    this.the2,
    this.the3,
  });

  factory GenderDetails.fromJson(Map<String, dynamic> json) => GenderDetails(
        the1: json["1"],
        the2: json["2"],
        the3: json["3"],
      );

  Map<String, dynamic> toJson() => {
        "1": the1,
        "2": the2,
        "3": the3,
      };
}

class Registration {
  String? eventName;
  String? packageName;
  String? ticketName;
  int? bookingId;
  String? bookingUniqueCode;
  int? participantId;
  String? firstName;
  String? tShirtSize;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? address;
  String? designation;
  String? yearsOfExperience;
  String? orgName;
  DateTime? bookingDate;
  DateTime? startDate;
  DateTime? endDate;
  String? billforOrganization;
  String? billOrganizationName;
  String? gStNumber;
  String? invoiceId;
  String? ticketCode;
  int? gender;
  String? country;
  double? amount;
  dynamic couponCode;
  String? city;
  String? industry;
  String? eventDates;
  int? addOnId;
  bool isSelected;

  Registration({
    this.eventName,
    this.packageName,
    this.ticketName,
    this.bookingId,
    this.bookingUniqueCode,
    this.participantId,
    this.firstName,
    this.tShirtSize,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.address,
    this.designation,
    this.yearsOfExperience,
    this.orgName,
    this.bookingDate,
    this.billforOrganization,
    this.billOrganizationName,
    this.gStNumber,
    this.invoiceId,
    this.ticketCode,
    this.gender,
    this.country,
    this.amount,
    this.couponCode,
    this.city,
    this.industry,
    this.eventDates,
    this.addOnId,
    this.startDate,
    this.endDate,
    this.isSelected = false,
  });

  factory Registration.fromJson(Map<String, dynamic> json) => Registration(
        eventName: json["eventName"],
        packageName: json["packageName"],
        ticketName: json["ticketName"],
        bookingId: json["booking_id"],
        bookingUniqueCode: json["booking_unique_code"],
        participantId: json["participant_id"],
        firstName: json["firstName"],
        tShirtSize: json["tShirtSize"],
        lastName: json["lastName"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        address: json["address"],
        designation: json["designation"],
        yearsOfExperience: json["yearsOfExperience"],
        orgName: json["org_name"],
        bookingDate: json["bookingDate"] == null
            ? null
            : DateTime.parse(json["bookingDate"]),
        startDate: json["startDate"] == null
            ? null
            : DateTime.parse(json["startDate"]),
        endDate:
            json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
        billforOrganization: json["billforOrganization"],
        billOrganizationName: json["billOrganizationName"],
        gStNumber: json["gSTNumber"],
        invoiceId: json["invoice_id"],
        ticketCode: json["ticket_code"],
        gender: json["gender"],
        country: json["country"],
        amount: json["amount"]?.toDouble(),
        couponCode: json["coupon_code"],
        city: json["city"],
        industry: json["industry"],
        eventDates: json["eventDates"],
        addOnId: json["addOnId"],
      );

  Map<String, dynamic> toJson() => {
        "eventName": eventName,
        "packageName": packageName,
        "ticketName": ticketName,
        "booking_id": bookingId,
        "booking_unique_code": bookingUniqueCode,
        "participant_id": participantId,
        "firstName": firstName,
        "tShirtSize": tShirtSize,
        "lastName": lastName,
        "email": email,
        "phoneNumber": phoneNumber,
        "address": address,
        "designation": designation,
        "yearsOfExperience": yearsOfExperience,
        "org_name": orgName,
        "bookingDate": bookingDate?.toIso8601String(),
        "billforOrganization": billforOrganization,
        "billOrganizationName": billOrganizationName,
        "gSTNumber": gStNumber,
        "invoice_id": invoiceId,
        "ticket_code": ticketCode,
        "gender": gender,
        "country": country,
        "amount": amount,
        "coupon_code": couponCode,
        "city": city,
        "industry": industry,
        "eventDates": eventDates,
        "addOnId": addOnId,
      };
}

class TshirtsDetail {
  String? size;
  int? value;

  TshirtsDetail({
    this.size,
    this.value,
  });

  factory TshirtsDetail.fromJson(Map<String, dynamic> json) => TshirtsDetail(
        size: json["size"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "size": size,
        "value": value,
      };
}

class TypeOfRegistrationsCount {
  int? freeRegistrations;
  int? paidRegistrations;

  TypeOfRegistrationsCount({
    this.freeRegistrations,
    this.paidRegistrations,
  });

  factory TypeOfRegistrationsCount.fromJson(Map<String, dynamic> json) =>
      TypeOfRegistrationsCount(
        freeRegistrations: json["free_registrations"],
        paidRegistrations: json["paid_registrations"],
      );

  Map<String, dynamic> toJson() => {
        "free_registrations": freeRegistrations,
        "paid_registrations": paidRegistrations,
      };
}
