// To parse this JSON data, do
//
//     final deskAttendeeResponse = deskAttendeeResponseFromJson(jsonString);

import 'dart:convert';

DeskAttendeeResponse deskAttendeeResponseFromJson(String str) =>
    DeskAttendeeResponse.fromJson(json.decode(str));

String deskAttendeeResponseToJson(DeskAttendeeResponse data) =>
    json.encode(data.toJson());

class DeskAttendeeResponse {
  String? message;
  int? status;
  List<AttendeeItem>? list;

  DeskAttendeeResponse({
    this.message,
    this.status,
    this.list,
  });

  factory DeskAttendeeResponse.fromJson(Map<String, dynamic> json) =>
      DeskAttendeeResponse(
        message: json["message"],
        status: json["status"],
        list: json["data"] != null ? attendeeItemFromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
      };
}

List<AttendeeItem> attendeeItemFromJson(String str) => List<AttendeeItem>.from(
    json.decode(str).map((x) => AttendeeItem.fromJson(x)));

String attendeeItemToJson(List<AttendeeItem> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AttendeeItem {
  String? attendeeUniqueId;
  String? bookingUniqueCode;
  int? checkinStatus;
  dynamic checkinTime;
  String? firstName;
  dynamic lastName;
  bool? network;
  bool? haveTShirt;
  String? orgName;
  String? tShirtSize;
  String? ticketEndDate;
  String? ticketStartDate;

  AttendeeItem({
    this.attendeeUniqueId,
    this.bookingUniqueCode,
    this.checkinStatus,
    this.checkinTime,
    this.firstName,
    this.lastName,
    this.network,
    this.orgName,
    this.tShirtSize,
    this.ticketEndDate,
    this.ticketStartDate,
    this.haveTShirt,
  });

  factory AttendeeItem.fromJson(Map<String, dynamic> json) => AttendeeItem(
        attendeeUniqueId: json["attendee_unique_id"],
        bookingUniqueCode: json["booking_unique_code"],
        checkinStatus: json["checkin_status"],
        checkinTime: json["checkin_time"],
    haveTShirt: json["haveTShirt"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        network: json["network"],
        orgName: json["org_name"],
        tShirtSize: json["tShirtSize"],
        ticketEndDate: json["ticket_end_date"],
        ticketStartDate: json["ticket_start_date"],
      );

  Map<String, dynamic> toJson() => {
        "attendee_unique_id": attendeeUniqueId,
        "booking_unique_code": bookingUniqueCode,
        "checkin_status": checkinStatus,
        "checkin_time": checkinTime,
        "first_name": firstName,
        "last_name": lastName,
        "network": network,
        "org_name": orgName,
        "tShirtSize": tShirtSize,
        "ticket_end_date": ticketEndDate,
        "ticket_start_date": ticketStartDate,
      };
}
