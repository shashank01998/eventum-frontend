// To parse this JSON data, do
//
//     final viewDeskDetailsResponse = viewDeskDetailsResponseFromJson(jsonString);

import 'dart:convert';

ViewDeskDetailsResponse viewDeskDetailsResponseFromJson(String str) => ViewDeskDetailsResponse.fromJson(json.decode(str));

String viewDeskDetailsResponseToJson(ViewDeskDetailsResponse data) => json.encode(data.toJson());

class ViewDeskDetailsResponse {
  List<DeskReportDetail> deskReportDetails;
  dynamic deskUsersInvited;
  dynamic deskUsersInvitedOn;
  int drId;
  int eventId;
  bool isAlphabet;
  bool isVip;
  int noOfDesks;
  dynamic participantsInvited;
  dynamic participantsInvitedOn;
  String reportDate;

  ViewDeskDetailsResponse({
    required this.deskReportDetails,
    required this.deskUsersInvited,
    required this.deskUsersInvitedOn,
    required this.drId,
    required this.eventId,
    required this.isAlphabet,
    required this.isVip,
    required this.noOfDesks,
    required this.participantsInvited,
    required this.participantsInvitedOn,
    required this.reportDate,
  });

  factory ViewDeskDetailsResponse.fromJson(Map<String, dynamic> json) => ViewDeskDetailsResponse(
    deskReportDetails: List<DeskReportDetail>.from(json["desk_report_details"].map((x) => DeskReportDetail.fromJson(x))),
    deskUsersInvited: json["desk_users_invited"],
    deskUsersInvitedOn: json["desk_users_invited_on"],
    drId: json["dr_id"],
    eventId: json["event_id"],
    isAlphabet: json["is_alphabet"],
    isVip: json["is_vip"],
    noOfDesks: json["no_of_desks"],
    participantsInvited: json["participants_invited"],
    participantsInvitedOn: json["participants_invited_on"],
    reportDate: json["report_date"],
  );

  Map<String, dynamic> toJson() => {
    "desk_report_details": List<dynamic>.from(deskReportDetails.map((x) => x.toJson())),
    "desk_users_invited": deskUsersInvited,
    "desk_users_invited_on": deskUsersInvitedOn,
    "dr_id": drId,
    "event_id": eventId,
    "is_alphabet": isAlphabet,
    "is_vip": isVip,
    "no_of_desks": noOfDesks,
    "participants_invited": participantsInvited,
    "participants_invited_on": participantsInvitedOn,
    "report_date": reportDate,
  };
}

class DeskReportDetail {
  String deskName;
  int deskReportId;
  String endAlphabet;
  String startsAlphabet;
  int totalRegistrations;

  DeskReportDetail({
    required this.deskName,
    required this.deskReportId,
    required this.endAlphabet,
    required this.startsAlphabet,
    required this.totalRegistrations,
  });

  factory DeskReportDetail.fromJson(Map<String, dynamic> json) => DeskReportDetail(
    deskName: json["desk_name"],
    deskReportId: json["desk_report_id"],
    endAlphabet: json["end_alphabet"],
    startsAlphabet: json["starts_alphabet"],
    totalRegistrations: json["total_registrations"],
  );

  Map<String, dynamic> toJson() => {
    "desk_name": deskName,
    "desk_report_id": deskReportId,
    "end_alphabet": endAlphabet,
    "starts_alphabet": startsAlphabet,
    "total_registrations": totalRegistrations,
  };
}
