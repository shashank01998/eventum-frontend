// To parse this JSON data, do
//
//     final createPaymentResponseModel = createPaymentResponseModelFromJson(jsonString);

import 'dart:convert';

CreatePaymentResponseModel createPaymentResponseModelFromJson(String str) => CreatePaymentResponseModel.fromJson(json.decode(str));

String createPaymentResponseModelToJson(CreatePaymentResponseModel data) => json.encode(data.toJson());

class CreatePaymentResponseModel {
  int? amount;
  String? userEmail;
  String? userContact;
  String? paymentId;
  String? status;
  int? code;
  String? paymentUrl;
  String? bookingUniqueCode;
  String? message;
  String? currency; // Multi-currency support
  String? paymentGateway; // razorpay, stripe, paypal
  Map<String, dynamic>? gatewayConfig; // Gateway-specific config

  CreatePaymentResponseModel({
    required this.message,
    required this.amount,
    required this.userEmail,
    required this.userContact,
    required this.paymentId,
    required this.status,
    required this.code,
    required this.paymentUrl,
    required this.bookingUniqueCode,
    this.currency,
    this.paymentGateway,
    this.gatewayConfig,
  });

  factory CreatePaymentResponseModel.fromJson(Map<String, dynamic> json) => CreatePaymentResponseModel(
    message: json["message"]??'',
    amount: json["amount"],
    userEmail: json["user_email"],
    userContact: json["user_contact"],
    paymentId: json["payment_id"],
    status: json["status"].toString(),
    code: json["code"],
    paymentUrl: json["payment_url"],
    bookingUniqueCode: json["booking_unique_code"],
    currency: json["currency"],
    paymentGateway: json["payment_gateway"] ?? "razorpay", // Default to razorpay
    gatewayConfig: json["gateway_config"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "amount": amount,
    "user_email": userEmail,
    "user_contact": userContact,
    "payment_id": paymentId,
    "status": status,
    "code": code,
    "payment_url": paymentUrl,
    "booking_unique_code": bookingUniqueCode,
  };
}
