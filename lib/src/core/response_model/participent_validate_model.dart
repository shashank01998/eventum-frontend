// To parse this JSON data, do
//
//     final particientValidateModel = particientValidateModelFromJson(jsonString);

import 'dart:convert';

ParticientValidateModel particientValidateModelFromJson(String str) => ParticientValidateModel.fromJson(json.decode(str));

String particientValidateModelToJson(ParticientValidateModel data) => json.encode(data.toJson());

class ParticientValidateModel {
  String? firstName;
  dynamic lastName;
  dynamic tShirtSize;
  String? attendeeUniqueId;
  String? shortCode;
  String? bookingUniqueCode;
  bool? network;
  String? deskName;
  String? message;
  int? status;

  ParticientValidateModel({
    this.firstName,
    this.lastName,
    this.tShirtSize,
    this.attendeeUniqueId,
    this.shortCode,
    this.bookingUniqueCode,
    this.network,
    this.deskName,
    this.message,
    this.status,
  });

  factory ParticientValidateModel.fromJson(Map<String, dynamic> json) => ParticientValidateModel(
    firstName: json["first_name"],
    lastName: json["last_name"],
    tShirtSize: json["tShirtSize"],
    attendeeUniqueId: json["attendee_unique_id"],
    shortCode: json["short_code"],
    bookingUniqueCode: json["booking_unique_code"],
    network: json["network"],
    deskName: json["desk_name"],
    message: json["message"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "last_name": lastName,
    "tShirtSize": tShirtSize,
    "attendee_unique_id": attendeeUniqueId,
    "short_code": shortCode,
    "booking_unique_code": bookingUniqueCode,
    "network": network,
    "desk_name": deskName,
    "message": message,
    "status": status,
  };
}
