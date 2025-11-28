// To parse this JSON data, do
//
//     final viewDeskResponse = viewDeskResponseFromJson(jsonString);

import 'dart:convert';

import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_report/deskt_report_page.dart';

ViewDeskResponse viewDeskResponseFromJson(String str) =>
    ViewDeskResponse.fromJson(json.decode(str));

String viewDeskResponseToJson(ViewDeskResponse data) =>
    json.encode(data.toJson());

class ViewDeskResponse {
  List<Desk>? deskList;
  int status;

  ViewDeskResponse({
    required this.deskList,
    required this.status,
  });

  factory ViewDeskResponse.fromJson(Map<String, dynamic> json) =>
      ViewDeskResponse(
        deskList:
            json["deskview"] != null ? parseDeskData(json["deskview"]) : null,
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "data": deskList,
        "status": status,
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
