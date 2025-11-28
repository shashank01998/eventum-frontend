// To parse this JSON data, do
//
//     final getStartedResponseModel = getStartedResponseModelFromJson(jsonString);

import 'dart:convert';

GetStartedResponseModel getStartedResponseModelFromJson(String str) =>
    GetStartedResponseModel.fromJson(json.decode(str));

String getStartedResponseModelToJson(GetStartedResponseModel data) =>
    json.encode(data.toJson());

class GetStartedResponseModel {
  String? message;
  int? bookingId;
  String? bookingUniqueCode;
  int? bookingStatus;
  bool? isBillForOrg;
  dynamic billingOrgName;
  dynamic billingAddress;
  dynamic billingGstNumber;
  List<AttendeesDetail> attendeesDetails;
  bool? status;
  int? code;

  GetStartedResponseModel({
    required this.message,
    required this.bookingId,
    required this.bookingUniqueCode,
    required this.bookingStatus,
    required this.isBillForOrg,
    required this.billingOrgName,
    required this.billingAddress,
    required this.billingGstNumber,
    required this.attendeesDetails,
    required this.status,
    required this.code,
  });

  factory GetStartedResponseModel.fromJson(Map<String, dynamic> json) =>
      GetStartedResponseModel(
        message: json["message"],
        bookingId: json["booking_id"],
        bookingUniqueCode: json["booking_unique_code"],
        bookingStatus: json["booking_status"],
        isBillForOrg: json["is_bill_for_org"],
        billingOrgName: json["billing_org_name"],
        billingAddress: json["billing_address"],
        billingGstNumber: json["billing_gst_number"],
        attendeesDetails: List<AttendeesDetail>.from(
            json["attendees_details"].map((x) => AttendeesDetail.fromJson(x))),
        status: json["status"],
        code: json["code"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "booking_id": bookingId,
        "booking_unique_code": bookingUniqueCode,
        "booking_status": bookingStatus,
        "is_bill_for_org": isBillForOrg,
        "billing_org_name": billingOrgName,
        "billing_address": billingAddress,
        "billing_gst_number": billingGstNumber,
        "attendees_details":
            List<dynamic>.from(attendeesDetails.map((x) => x.toJson())),
        "status": status,
        "code": code,
      };
}

class AttendeesDetail {
  String? userId;
  String? attendeeId;
  String? firstName;
  String? orgName;
  String? industry;
  String? designation;
  String? yearsOfExperience;
  String? gender;
  String? emailId;
  String? phoneNumber;
  String? address;
  String? isPrimaryGuest;
  dynamic dateOfBirth;

  AttendeesDetail({
    required this.userId,
    required this.attendeeId,
    required this.firstName,
    required this.orgName,
    required this.industry,
    required this.designation,
    required this.yearsOfExperience,
    required this.gender,
    required this.emailId,
    required this.phoneNumber,
    required this.address,
    required this.isPrimaryGuest,
    required this.dateOfBirth,
  });

  factory AttendeesDetail.fromJson(Map<String, dynamic> json) =>
      AttendeesDetail(
        userId: json["user_id"].toString(),
        attendeeId: json["attendee_id"].toString(),
        firstName: json["first_name"].toString(),
        orgName: json["org_name"].toString(),
        industry: json["industry"].toString(),
        designation: json["designation"].toString(),
        yearsOfExperience: json["years_of_experience"].toString(),
        gender: json["gender"].toString(),
        emailId: json["email_id"].toString(),
        phoneNumber: json["phone_number"].toString(),
        address: json["address"].toString(),
        isPrimaryGuest: json["is_primary_guest"].toString(),
        dateOfBirth: json["date_of_birth"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "attendee_id": attendeeId,
        "first_name": firstName,
        "org_name": orgName,
        "industry": industry,
        "designation": designation,
        "years_of_experience": yearsOfExperience,
        "gender": gender,
        "email_id": emailId,
        "phone_number": phoneNumber,
        "address": address,
        "is_primary_guest": isPrimaryGuest,
        "date_of_birth": dateOfBirth,
      };
}
