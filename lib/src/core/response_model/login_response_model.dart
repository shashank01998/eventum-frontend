// To parse this JSON data, do
//
//     final loginResponseModel = loginResponseModelFromJson(jsonString);

import 'dart:convert';

LoginResponseModel loginResponseModelFromJson(String str) => LoginResponseModel.fromJson(json.decode(str));

String loginResponseModelToJson(LoginResponseModel data) => json.encode(data.toJson());

class LoginResponseModel {
  int? uid;
  String? token;
  String? firstName;
  int? userType;
  String? message;
  bool? status;

  LoginResponseModel({
    this.uid,
    this.token,
    this.firstName,
    this.userType,
    this.message,
    this.status,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) => LoginResponseModel(
    uid: json["uid"],
    token: json["token"],
    firstName: json["first_name"],
    userType: json["user_type"],
    message: json["message"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "uid": uid,
    "token": token,
    "first_name": firstName,
    "user_type": userType,
    "message": message,
    "status": status,
  };
}
