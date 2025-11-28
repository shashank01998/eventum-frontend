// To parse this JSON data, do
//
//     final saveDeskModel = saveDeskModelFromJson(jsonString);

import 'dart:convert';

SaveDeskModel saveDeskModelFromJson(String str) => SaveDeskModel.fromJson(json.decode(str));

String saveDeskModelToJson(SaveDeskModel data) => json.encode(data.toJson());

class SaveDeskModel {
  String? message;
  int? status;
  int? drId;

  SaveDeskModel({
    this.message,
    this.status,
    this.drId,
  });

  factory SaveDeskModel.fromJson(Map<String, dynamic> json) => SaveDeskModel(
    message: json["message"],
    status: json["status"],
    drId: json["dr_id"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "status": status,
    "dr_id": drId,
  };
}
