// To parse this JSON data, do
//
//     final getMyDetailsModel = getMyDetailsModelFromJson(jsonString);

import 'dart:convert';

GetMyDetailsModel getMyDetailsModelFromJson(String str) => GetMyDetailsModel.fromJson(json.decode(str));

String getMyDetailsModelToJson(GetMyDetailsModel data) => json.encode(data.toJson());

class GetMyDetailsModel {
  String? firstName;
  String? emailId;

  GetMyDetailsModel({
    this.firstName,
    this.emailId,
  });

  factory GetMyDetailsModel.fromJson(Map<String, dynamic> json) => GetMyDetailsModel(
    firstName: json["first_name"],
    emailId: json["email_id"],
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "email_id": emailId,
  };
}
