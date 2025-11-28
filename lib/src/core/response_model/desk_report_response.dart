// To parse this JSON data, do
//
//     final deskReportResponse = deskReportResponseFromJson(jsonString);

import 'dart:convert';

import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_report/deskt_report_page.dart';

DeskReportResponse deskReportResponseFromJson(String str) =>
    DeskReportResponse.fromJson(json.decode(str));

String deskReportResponseToJson(DeskReportResponse data) =>
    json.encode(data.toJson());

class DeskReportResponse {
  int status;
  List<Request> requests;

  DeskReportResponse({
    required this.status,
    required this.requests,
  });

  factory DeskReportResponse.fromJson(Map<String, dynamic> json) =>
      DeskReportResponse(
        status: json["status"],
        requests: json["requests"] != null
            ? List<Request>.from(
                json["requests"].map((x) => Request.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "requests": List<dynamic>.from(requests.map((x) => x.toJson())),
      };
}

class Request {
  bool? deskUsersInvited;
  bool? participantsInvited;
  String reportDate;
  int noOfDesks;
  String? participantsInvitedOn;
  int drId;
  bool isAlphabet;
  int eventId;
  String? deskUsersInvitedOn;
  bool isVip;
  List<Desk> deskList;

  Request({
    required this.deskUsersInvited,
    required this.participantsInvited,
    required this.reportDate,
    required this.noOfDesks,
    required this.participantsInvitedOn,
    required this.drId,
    required this.isAlphabet,
    required this.eventId,
    required this.deskUsersInvitedOn,
    required this.isVip,
    required this.deskList,
  });

  factory Request.fromJson(Map<String, dynamic> json) => Request(
        deskUsersInvited: json["desk_users_invited"],
        participantsInvited: json["participants_invited"],
        reportDate: json["report_date"],
        noOfDesks: json["no_of_desks"],
        participantsInvitedOn: json["participants_invited_on"],
        drId: json["dr_id"],
        isAlphabet: json["is_alphabet"],
        eventId: json["event_id"],
        deskUsersInvitedOn: json["desk_users_invited_on"],
        isVip: json["is_vip"],
        deskList: parseDeskData(json["deskview"]),
      );

  Map<String, dynamic> toJson() => {
        "desk_users_invited": deskUsersInvited,
        "participants_invited": participantsInvited,
        "report_date": reportDate,
        "no_of_desks": noOfDesks,
        "participants_invited_on": participantsInvitedOn,
        "dr_id": drId,
        "is_alphabet": isAlphabet,
        "event_id": eventId,
        "desk_users_invited_on": deskUsersInvitedOn,
        "is_vip": isVip,
      };
}

List<Desk> parseDeskData(Map<String, dynamic> jsonData) {
  List<Desk> desks = [];

  // Add VIP Desk data if available
  if (jsonData.containsKey('vip_desk')) {
    desks.add(Desk(
        name: "VIP Registration Desk",
        alphabets: "All",
        attendees: jsonData['vip_desk']['total'],
        deskReportId: jsonData['vip_desk']['desk_report_id']));
  }

  // Loop through all desk entries dynamically
  jsonData.forEach((key, value) {
    if (key != 'vip_desk') {
      // Skip VIP desk as it's already added
      String deskNumber =
          key.replaceAll(RegExp(r'[^0-9]'), ''); // Extract the desk number
      String alphabetRange =
          "${value['from'].toUpperCase()}, ${value['to'].toUpperCase()}";

      desks.add(Desk(
        name: "Registration Desk $deskNumber",
        alphabets: alphabetRange,
        attendees: value['total'],
        deskReportId: value['desk_report_id'],
      ));
    }
  });

  return desks;
}
