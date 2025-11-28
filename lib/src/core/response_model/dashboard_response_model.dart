// To parse this JSON data, do
//
//     final dashboardResponseModel = dashboardResponseModelFromJson(jsonString);

import 'dart:convert';

DashboardResponseModel dashboardResponseModelFromJson(String str) =>
    DashboardResponseModel.fromJson(json.decode(str));

String dashboardResponseModelToJson(DashboardResponseModel data) =>
    json.encode(data.toJson());

class DashboardResponseModel {
  bool? status;
  int? code;
  String? message;
  List<Ticket>? tickets;
  String? email;
  String? name;
  String? mobile;

  DashboardResponseModel({
    this.status,
    this.code,
    this.message,
    this.tickets,
    this.email,
    this.name,
    this.mobile,
  });

  factory DashboardResponseModel.fromJson(Map<String, dynamic> json) =>
      DashboardResponseModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        tickets: json["tickets"] == null
            ? []
            : List<Ticket>.from(
                json["tickets"]!.map((x) => Ticket.fromJson(x))),
        email: json["email"],
        name: json["name"],
        mobile: json["mobile"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "tickets": tickets == null
            ? []
            : List<dynamic>.from(tickets!.map((x) => x.toJson())),
        "email": email,
        "name": name,
        "mobile": mobile,
      };
}

class Ticket {
  String? eventName;
  String? eventWebsite;
  DateTime? endDatetime;
  String? eventCustomUrl;
  int? eventStatus;
  int? eventId;
  String? contactNumber;
  DateTime? startDatetime;
  String? eventImage;
  String? timezone;
  String? organizedBy;
  String? contactEmail;
  String? location;
  int? bookingId;
  String? bookingUniqueCode;

  Ticket({
    this.eventName,
    this.eventWebsite,
    this.endDatetime,
    this.eventCustomUrl,
    this.eventStatus,
    this.eventId,
    this.contactNumber,
    this.startDatetime,
    this.eventImage,
    this.timezone,
    this.organizedBy,
    this.contactEmail,
    this.location,
    this.bookingId,
    this.bookingUniqueCode,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
        eventName: json["event_name"],
        eventWebsite: json["event_website"],
        endDatetime: json["end_datetime"] == null
            ? null
            : DateTime.parse(json["end_datetime"]),
        eventCustomUrl: json["event_custom_url"],
        eventStatus: json["event_status"],
        eventId: json["event_id"],
        contactNumber: json["contact_number"],
        startDatetime: json["start_datetime"] == null
            ? null
            : DateTime.parse(json["start_datetime"]),
        eventImage: json["event_image"],
        timezone: json["timezone"],
        organizedBy: json["organized_by"],
        contactEmail: json["contact_email"],
        location: json["location"],
        bookingId: json["booking_id"],
        bookingUniqueCode: json["booking_unique_code"],
      );

  Map<String, dynamic> toJson() => {
        "event_name": eventName,
        "event_website": eventWebsite,
        "end_datetime": endDatetime?.toIso8601String(),
        "event_custom_url": eventCustomUrl,
        "event_status": eventStatus,
        "event_id": eventId,
        "contact_number": contactNumber,
        "start_datetime": startDatetime?.toIso8601String(),
        "event_image": eventImage,
        "timezone": timezone,
        "organized_by": organizedBy,
        "contact_email": contactEmail,
        "location": location,
        "booking_id": bookingId,
        "booking_unique_code": bookingUniqueCode,
      };
}
