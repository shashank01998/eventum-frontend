// Organisation Response Model
// For API endpoints: /organisations/:orgId, /organisations/subdomain/:subdomain

import 'dart:convert';

OrganisationResponseModel organisationResponseModelFromJson(String str) =>
    OrganisationResponseModel.fromJson(json.decode(str));

String organisationResponseModelToJson(OrganisationResponseModel data) =>
    json.encode(data.toJson());

class OrganisationResponseModel {
  final bool status;
  final int code;
  final String message;
  final Organisation? data;

  OrganisationResponseModel({
    required this.status,
    required this.code,
    required this.message,
    this.data,
  });

  factory OrganisationResponseModel.fromJson(Map<String, dynamic> json) =>
      OrganisationResponseModel(
        status: json["status"] ?? false,
        code: json["code"] ?? 500,
        message: json["message"] ?? "",
        data: json["data"] != null ? Organisation.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data?.toJson(),
      };
}

class Organisation {
  final int id;
  final String name;
  final String subdomain;
  final String domain;
  final String? logoUrl;
  final String primaryColor;
  final String secondaryColor;
  final String contactEmail;
  final String? contactPhone;
  final String? address;
  final String timezone;
  final String currency;
  final String language;
  final int? status;
  final String? created;
  final String? updated;
  final String? url;
  final Map<String, dynamic>? publicConfig;

  Organisation({
    required this.id,
    required this.name,
    required this.subdomain,
    required this.domain,
    this.logoUrl,
    required this.primaryColor,
    required this.secondaryColor,
    required this.contactEmail,
    this.contactPhone,
    this.address,
    required this.timezone,
    required this.currency,
    required this.language,
    this.status,
    this.created,
    this.updated,
    this.url,
    this.publicConfig,
  });

  factory Organisation.fromJson(Map<String, dynamic> json) => Organisation(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        subdomain: json["subdomain"] ?? "",
        domain: json["domain"] ?? "",
        logoUrl: json["logo_url"],
        primaryColor: json["primary_color"] ?? "#000000",
        secondaryColor: json["secondary_color"] ?? "#FFFFFF",
        contactEmail: json["contact_email"] ?? "",
        contactPhone: json["contact_phone"],
        address: json["address"],
        timezone: json["timezone"] ?? "Asia/Kolkata",
        currency: json["currency"] ?? "INR",
        language: json["language"] ?? "en",
        status: json["status"],
        created: json["created"],
        updated: json["updated"],
        url: json["url"],
        publicConfig: json["public_config"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "subdomain": subdomain,
        "domain": domain,
        "logo_url": logoUrl,
        "primary_color": primaryColor,
        "secondary_color": secondaryColor,
        "contact_email": contactEmail,
        "contact_phone": contactPhone,
        "address": address,
        "timezone": timezone,
        "currency": currency,
        "language": language,
        "status": status,
        "created": created,
        "updated": updated,
        "url": url,
        "public_config": publicConfig,
      };
}
