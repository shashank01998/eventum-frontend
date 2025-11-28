// To parse this JSON data, do
//
//     final generatedTicketResponseModel = generatedTicketResponseModelFromJson(jsonString);

import 'dart:convert';

GeneratedTicketResponseModel generatedTicketResponseModelFromJson(String str) => GeneratedTicketResponseModel.fromJson(json.decode(str));

String generatedTicketResponseModelToJson(GeneratedTicketResponseModel data) => json.encode(data.toJson());

class GeneratedTicketResponseModel {
  BookingDetails? bookingDetails;
  bool? status;
  int? code;

  GeneratedTicketResponseModel({
    this.bookingDetails,
    this.status,
    this.code,
  });

  factory GeneratedTicketResponseModel.fromJson(Map<String, dynamic> json) => GeneratedTicketResponseModel(
    bookingDetails: json["booking_details"] == null ? null : BookingDetails.fromJson(json["booking_details"]),
    status: json["status"],
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "booking_details": bookingDetails?.toJson(),
    "status": status,
    "code": code,
  };
}

class BookingDetails {
  EventDetails? eventDetails;
  List<AttendeesDetail>? attendeesDetails;
  List<dynamic>? hotelBookingDetails;
  String? ticketNumber;

  BookingDetails({
    this.eventDetails,
    this.attendeesDetails,
    this.hotelBookingDetails,
    this.ticketNumber,
  });

  factory BookingDetails.fromJson(Map<String, dynamic> json) => BookingDetails(
    eventDetails: json["event_details"] == null ? null : EventDetails.fromJson(json["event_details"]),
    attendeesDetails: json["attendees_details"] == null ? [] : List<AttendeesDetail>.from(json["attendees_details"]!.map((x) => AttendeesDetail.fromJson(x))),
    hotelBookingDetails: json["hotel_booking_details"] == null ? [] : List<dynamic>.from(json["hotel_booking_details"]!.map((x) => x)),
    ticketNumber: json["booking_id"],
  );

  Map<String, dynamic> toJson() => {
    "event_details": eventDetails?.toJson(),
    "attendees_details": attendeesDetails == null ? [] : List<dynamic>.from(attendeesDetails!.map((x) => x.toJson())),
    "hotel_booking_details": hotelBookingDetails == null ? [] : List<dynamic>.from(hotelBookingDetails!.map((x) => x)),
    "booking_id": ticketNumber,
  };
}

class AttendeesDetail {
  int? userId;
  String? firstName;
  String? lastName;
  String? emailId;
  String? phoneNumber;
  String? address;
  int? userType;
  int? userStatus;
  dynamic userDp;
  DateTime? created;
  int? gender;
  String? orgName;
  String? industry;
  String? designation;
  String? yearsOfExperience;
  String? tShirtSize;
  dynamic dateOfBirth;
  int? attendeeStatus;
  String? ticketId;
  bool? isAddOnNetworking;

  AttendeesDetail({
    this.userId,
    this.firstName,
    this.lastName,
    this.emailId,
    this.phoneNumber,
    this.address,
    this.userType,
    this.userStatus,
    this.userDp,
    this.created,
    this.gender,
    this.orgName,
    this.industry,
    this.designation,
    this.yearsOfExperience,
    this.tShirtSize,
    this.dateOfBirth,
    this.attendeeStatus,
    this.ticketId,
    this.isAddOnNetworking,
  });

  factory AttendeesDetail.fromJson(Map<String, dynamic> json) => AttendeesDetail(
    userId: json["user_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    emailId: json["email_id"],
    phoneNumber: json["phone_number"],
    address: json["address"],
    userType: json["user_type"],
    userStatus: json["user_status"],
    userDp: json["user_dp"],
    created: json["created"] == null ? null : DateTime.parse(json["created"]),
    gender: json["gender"],
    orgName: json["org_name"],
    industry: json["industry"],
    designation: json["designation"],
    yearsOfExperience: json["years_of_experience"],
    tShirtSize: json["tShirtSize"],
    dateOfBirth: json["date_of_birth"],
    attendeeStatus: json["attendee_status"],
    ticketId: json["ticket_id"],
    isAddOnNetworking: json["is_add_on_networking"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "first_name": firstName,
    "last_name": lastName,
    "email_id": emailId,
    "phone_number": phoneNumber,
    "address": address,
    "user_type": userType,
    "user_status": userStatus,
    "user_dp": userDp,
    "created": created?.toIso8601String(),
    "gender": gender,
    "org_name": orgName,
    "industry": industry,
    "designation": designation,
    "years_of_experience": yearsOfExperience,
    "tShirtSize": tShirtSize,
    "date_of_birth": dateOfBirth,
    "attendee_status": attendeeStatus,
    "ticket_id": ticketId,
    "is_add_on_networking": isAddOnNetworking,
  };
}

class EventDetails {
  int? eventId;
  String? eventName;
  String? eventDescription;
  String? eventLocation;
  DateTime? eventStartDatetime;
  DateTime? eventEndDatetime;
  String? eventWebsite;
  String? organizedBy;
  String? contactEmail;
  String? contactNumber;
  String? ticketDescription;
  DateTime? ticketValidFrom;
  DateTime? ticketValidTill;
  String? ticketTicketName;
  String? ticketAlphabet;
  String? packageName;
  DateTime? eventPackageStartDate;
  DateTime? eventPackageEndDate;

  EventDetails({
    this.eventId,
    this.eventName,
    this.eventDescription,
    this.eventLocation,
    this.eventStartDatetime,
    this.eventEndDatetime,
    this.eventWebsite,
    this.organizedBy,
    this.contactEmail,
    this.contactNumber,
    this.ticketDescription,
    this.ticketValidFrom,
    this.ticketValidTill,
    this.ticketTicketName,
    this.ticketAlphabet,
    this.packageName,
    this.eventPackageStartDate,
    this.eventPackageEndDate,
  });

  factory EventDetails.fromJson(Map<String, dynamic> json) => EventDetails(
    eventId: json["event_id"],
    eventName: json["event_name"],
    eventDescription: json["event_description"],
    eventLocation: json["event_location"],
    eventStartDatetime: json["event_start_datetime"] == null ? null : DateTime.parse(json["event_start_datetime"]),
    eventEndDatetime: json["event_end_datetime"] == null ? null : DateTime.parse(json["event_end_datetime"]),
    eventWebsite: json["event_website"],
    organizedBy: json["organized_by"],
    contactEmail: json["contact_email"],
    contactNumber: json["contact_number"],
    ticketDescription: json["ticket_description"],
    ticketValidFrom: json["ticket_valid_from"] == null ? null : DateTime.parse(json["ticket_valid_from"]),
    ticketValidTill: json["ticket_valid_till"] == null ? null : DateTime.parse(json["ticket_valid_till"]),
    ticketTicketName: json["ticket_ticket_name"],
    ticketAlphabet: json["ticket_alphabet"],
    packageName: json["package_name"],
    eventPackageStartDate: json["event_package_start_date"] == null ? null : DateTime.parse(json["event_package_start_date"]),
    eventPackageEndDate: json["event_package_end_date"] == null ? null : DateTime.parse(json["event_package_end_date"]),
  );

  Map<String, dynamic> toJson() => {
    "event_id": eventId,
    "event_name": eventName,
    "event_description": eventDescription,
    "event_location": eventLocation,
    "event_start_datetime": eventStartDatetime?.toIso8601String(),
    "event_end_datetime": eventEndDatetime?.toIso8601String(),
    "event_website": eventWebsite,
    "organized_by": organizedBy,
    "contact_email": contactEmail,
    "contact_number": contactNumber,
    "ticket_description": ticketDescription,
    "ticket_valid_from": ticketValidFrom?.toIso8601String(),
    "ticket_valid_till": ticketValidTill?.toIso8601String(),
    "ticket_ticket_name": ticketTicketName,
    "ticket_alphabet": ticketAlphabet,
    "package_name": packageName,
    "event_package_start_date": "${eventPackageStartDate!.year.toString().padLeft(4, '0')}-${eventPackageStartDate!.month.toString().padLeft(2, '0')}-${eventPackageStartDate!.day.toString().padLeft(2, '0')}",
    "event_package_end_date": "${eventPackageEndDate!.year.toString().padLeft(4, '0')}-${eventPackageEndDate!.month.toString().padLeft(2, '0')}-${eventPackageEndDate!.day.toString().padLeft(2, '0')}",
  };
}
