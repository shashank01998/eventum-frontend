// To parse this JSON data, do
//
//     final dashboardDetailsResponseModel = dashboardDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

DashboardDetailsResponseModel dashboardDetailsResponseModelFromJson(String str) => DashboardDetailsResponseModel.fromJson(json.decode(str));

String dashboardDetailsResponseModelToJson(DashboardDetailsResponseModel data) => json.encode(data.toJson());

class DashboardDetailsResponseModel {
  String? message;
  String? email;
  String? name;
  String? mobile;
  EventDetails? eventDetails;
  int? code;

  DashboardDetailsResponseModel({
    this.message,
    this.email,
    this.name,
    this.mobile,
    this.eventDetails,
    this.code,
  });

  factory DashboardDetailsResponseModel.fromJson(Map<String, dynamic> json) => DashboardDetailsResponseModel(
    message: json["message"],
    email: json["email"],
    name: json["name"],
    mobile: json["mobile"],
    eventDetails: json["event_details"] == null ? null : EventDetails.fromJson(json["event_details"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "event_details": eventDetails?.toJson(),
    "code": code,
  };
}

class EventDetails {
  int? currentAvailableCount;
  DateTime? endDatetime;
  DateTime? startDatetime;
  int? eventId;
  int? maxQuantity;
  String? eventName;
  String? eventImage;
  int? eventStatus;
  double? revenueGenerated;
  double? collectedGateway;
  double? collectedGst;
  double? balanceExcGst;
  List<Package>? packages;
  int? freeTicktes;
  int? paidTickets;
  List<Map<String, int>>? groupedCities;
  List<Map<String, int>>? groupedCountries;
  List<Map<String, int>>? groupedGender;
  List<Map<String, int>>? yearsOfExperience;

  EventDetails({
    this.currentAvailableCount,
    this.endDatetime,
    this.startDatetime,
    this.eventId,
    this.maxQuantity,
    this.eventName,
    this.eventImage,
    this.eventStatus,
    this.revenueGenerated,
    this.collectedGateway,
    this.collectedGst,
    this.balanceExcGst,
    this.packages,
    this.freeTicktes,
    this.paidTickets,
    this.groupedCities,
    this.groupedCountries,
    this.groupedGender,
    this.yearsOfExperience,
  });

  factory EventDetails.fromJson(Map<String, dynamic> json) => EventDetails(
    currentAvailableCount: json["current_available_count"],
    endDatetime: json["end_datetime"] == null ? null : DateTime.parse(json["end_datetime"]),
    startDatetime: json["start_datetime"] == null ? null : DateTime.parse(json["start_datetime"]),
    eventId: json["event_id"],
    maxQuantity: json["max_quantity"],
    eventName: json["event_name"],
    eventImage: json["event_image"],
    eventStatus: json["event_status"],
    revenueGenerated: json["revenue_generated"]?.toDouble(),
    collectedGateway: json["collected_gateway"]?.toDouble(),
    collectedGst: json["collected_gst"]?.toDouble(),
    balanceExcGst: json["balance_exc_gst"]?.toDouble(),
    packages: json["packages"] == null ? [] : List<Package>.from(json["packages"]!.map((x) => Package.fromJson(x))),
    freeTicktes: json["free_ticktes"],
    paidTickets: json["paid_tickets"],
    groupedCities: json["grouped_cities"] == null ? [] : List<Map<String, int>>.from(json["grouped_cities"]!.map((x) => Map.from(x).map((k, v) => MapEntry<String, int>(k, v)))),
    groupedCountries: json["grouped_countries"] == null ? [] : List<Map<String, int>>.from(json["grouped_countries"]!.map((x) => Map.from(x).map((k, v) => MapEntry<String, int>(k, v)))),
    groupedGender: json["grouped_gender"] == null ? [] : List<Map<String, int>>.from(json["grouped_gender"]!.map((x) => Map.from(x).map((k, v) => MapEntry<String, int>(k, v)))),
    yearsOfExperience: json["years_of_experience"] == null ? [] : List<Map<String, int>>.from(json["years_of_experience"]!.map((x) => Map.from(x).map((k, v) => MapEntry<String, int>(k, v)))),
  );

  Map<String, dynamic> toJson() => {
    "current_available_count": currentAvailableCount,
    "end_datetime": endDatetime?.toIso8601String(),
    "start_datetime": startDatetime?.toIso8601String(),
    "event_id": eventId,
    "max_quantity": maxQuantity,
    "event_name": eventName,
    "event_image": eventImage,
    "event_status": eventStatus,
    "revenue_generated": revenueGenerated,
    "collected_gateway": collectedGateway,
    "collected_gst": collectedGst,
    "balance_exc_gst": balanceExcGst,
    "packages": packages == null ? [] : List<dynamic>.from(packages!.map((x) => x.toJson())),
    "free_ticktes": freeTicktes,
    "paid_tickets": paidTickets,
  };
}

class Package {
  String? packageName;
  int? ticketId;
  int? currentAvailableCount;
  String? ticketName;
  int? packageStatus;
  int? maxQuantity;
  int? ticketStatus;
  int? packageId;

  Package({
    this.packageName,
    this.ticketId,
    this.currentAvailableCount,
    this.ticketName,
    this.packageStatus,
    this.maxQuantity,
    this.ticketStatus,
    this.packageId,
  });

  factory Package.fromJson(Map<String, dynamic> json) => Package(
    packageName: json["package_name"],
    ticketId: json["ticket_id"],
    currentAvailableCount: json["current_available_count"],
    ticketName: json["ticket_name"],
    packageStatus: json["package_status"],
    maxQuantity: json["max_quantity"],
    ticketStatus: json["ticket_status"],
    packageId: json["package_id"],
  );

  Map<String, dynamic> toJson() => {
    "package_name": packageName,
    "ticket_id": ticketId,
    "current_available_count": currentAvailableCount,
    "ticket_name": ticketName,
    "package_status": packageStatus,
    "max_quantity": maxQuantity,
    "ticket_status": ticketStatus,
    "package_id": packageId,
  };
}
