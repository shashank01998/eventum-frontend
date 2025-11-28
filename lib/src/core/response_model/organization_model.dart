// Organization data models

import 'dart:convert';

/// Organization model
class Organization {
  final int id;
  final String name;
  final String subdomain;
  final String domain;
  final String? logoUrl;
  final String primaryColor;
  final String secondaryColor;
  final String adminEmail;
  final String? contactEmail;
  final String? contactPhone;
  final String? address;
  final String timezone;
  final String currency;
  final String language;
  final int status; // 1=Active, 2=Inactive
  final DateTime created;
  final DateTime updated;

  Organization({
    required this.id,
    required this.name,
    required this.subdomain,
    required this.domain,
    this.logoUrl,
    required this.primaryColor,
    required this.secondaryColor,
    required this.adminEmail,
    this.contactEmail,
    this.contactPhone,
    this.address,
    required this.timezone,
    required this.currency,
    required this.language,
    required this.status,
    required this.created,
    required this.updated,
  });

  factory Organization.fromJson(Map<String, dynamic> json) => Organization(
        id: json['id'] as int,
        name: json['name'] as String,
        subdomain: json['subdomain'] as String,
        domain: json['domain'] as String,
        logoUrl: json['logo_url'] as String?,
        primaryColor: json['primary_color'] as String? ?? '#000000',
        secondaryColor: json['secondary_color'] as String? ?? '#FFFFFF',
        adminEmail: json['admin_email'] as String,
        contactEmail: json['contact_email'] as String?,
        contactPhone: json['contact_phone'] as String?,
        address: json['address'] as String?,
        timezone: json['timezone'] as String? ?? 'Asia/Kolkata',
        currency: json['currency'] as String? ?? 'INR',
        language: json['language'] as String? ?? 'en',
        status: json['status'] as int? ?? 1,
        created: DateTime.parse(json['created'] as String),
        updated: DateTime.parse(json['updated'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subdomain': subdomain,
        'domain': domain,
        'logo_url': logoUrl,
        'primary_color': primaryColor,
        'secondary_color': secondaryColor,
        'admin_email': adminEmail,
        'contact_email': contactEmail,
        'contact_phone': contactPhone,
        'address': address,
        'timezone': timezone,
        'currency': currency,
        'language': language,
        'status': status,
        'created': created.toIso8601String(),
        'updated': updated.toIso8601String(),
      };

  Organization copyWith({
    int? id,
    String? name,
    String? subdomain,
    String? domain,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? adminEmail,
    String? contactEmail,
    String? contactPhone,
    String? address,
    String? timezone,
    String? currency,
    String? language,
    int? status,
    DateTime? created,
    DateTime? updated,
  }) {
    return Organization(
      id: id ?? this.id,
      name: name ?? this.name,
      subdomain: subdomain ?? this.subdomain,
      domain: domain ?? this.domain,
      logoUrl: logoUrl ?? this.logoUrl,
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      adminEmail: adminEmail ?? this.adminEmail,
      contactEmail: contactEmail ?? this.contactEmail,
      contactPhone: contactPhone ?? this.contactPhone,
      address: address ?? this.address,
      timezone: timezone ?? this.timezone,
      currency: currency ?? this.currency,
      language: language ?? this.language,
      status: status ?? this.status,
      created: created ?? this.created,
      updated: updated ?? this.updated,
    );
  }
}

/// Request model for creating an organization
class CreateOrgRequest {
  final String name;
  final String subdomain;
  final String adminEmail;
  final String? currency;
  final String? timezone;
  final String? contactEmail;
  final String? contactPhone;
  final String? address;
  final String? primaryColor;
  final String? secondaryColor;
  final String? logoUrl;

  CreateOrgRequest({
    required this.name,
    required this.subdomain,
    required this.adminEmail,
    this.currency,
    this.timezone,
    this.contactEmail,
    this.contactPhone,
    this.address,
    this.primaryColor,
    this.secondaryColor,
    this.logoUrl,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'name': name,
      'subdomain': subdomain,
      'admin_email': adminEmail,
    };

    if (currency != null) data['currency'] = currency;
    if (timezone != null) data['timezone'] = timezone;
    if (contactEmail != null) data['contact_email'] = contactEmail;
    if (contactPhone != null) data['contact_phone'] = contactPhone;
    if (address != null) data['address'] = address;
    if (primaryColor != null) data['primary_color'] = primaryColor;
    if (secondaryColor != null) data['secondary_color'] = secondaryColor;
    if (logoUrl != null) data['logo_url'] = logoUrl;

    return data;
  }
}

/// Access information returned after org creation
class AccessInfo {
  final String dashboardUrl;
  final String apiBase;
  final String adminTokenHeader;

  AccessInfo({
    required this.dashboardUrl,
    required this.apiBase,
    required this.adminTokenHeader,
  });

  factory AccessInfo.fromJson(Map<String, dynamic> json) => AccessInfo(
        dashboardUrl: json['dashboard_url'] as String,
        apiBase: json['api_base'] as String,
        adminTokenHeader: json['admin_token_header'] as String,
      );

  Map<String, dynamic> toJson() => {
        'dashboard_url': dashboardUrl,
        'api_base': apiBase,
        'admin_token_header': adminTokenHeader,
      };
}

/// Data returned after successful organization creation
class OrgCreatedData {
  final Organization organization;
  final String adminToken;
  final String setupUrl;
  final AccessInfo accessInfo;

  OrgCreatedData({
    required this.organization,
    required this.adminToken,
    required this.setupUrl,
    required this.accessInfo,
  });

  factory OrgCreatedData.fromJson(Map<String, dynamic> json) => OrgCreatedData(
        organization: Organization.fromJson(json['organization']),
        adminToken: json['admin_token'] as String,
        setupUrl: json['setup_url'] as String,
        accessInfo: AccessInfo.fromJson(json['access_info']),
      );

  Map<String, dynamic> toJson() => {
        'organization': organization.toJson(),
        'admin_token': adminToken,
        'setup_url': setupUrl,
        'access_info': accessInfo.toJson(),
      };
}

/// Response model for organization creation
class CreateOrgResponse {
  final bool status;
  final int code;
  final String message;
  final OrgCreatedData? data;

  CreateOrgResponse({
    required this.status,
    required this.code,
    required this.message,
    this.data,
  });

  factory CreateOrgResponse.fromJson(Map<String, dynamic> json) =>
      CreateOrgResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        data: json['data'] != null
            ? OrgCreatedData.fromJson(json['data'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'data': data?.toJson(),
      };
}

String createOrgResponseToJson(CreateOrgResponse data) =>
    json.encode(data.toJson());

CreateOrgResponse createOrgResponseFromJson(String str) =>
    CreateOrgResponse.fromJson(json.decode(str));

/// Response model for organization details
class OrgDetailsResponse {
  final bool status;
  final int code;
  final String message;
  final Organization? data;

  OrgDetailsResponse({
    required this.status,
    required this.code,
    required this.message,
    this.data,
  });

  factory OrgDetailsResponse.fromJson(Map<String, dynamic> json) =>
      OrgDetailsResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        data: json['data'] != null ? Organization.fromJson(json['data']) : null,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'data': data?.toJson(),
      };
}

String orgDetailsResponseToJson(OrgDetailsResponse data) =>
    json.encode(data.toJson());

OrgDetailsResponse orgDetailsResponseFromJson(String str) =>
    OrgDetailsResponse.fromJson(json.decode(str));

/// Response model for validating subdomain
class ValidateSubdomainResponse {
  final bool status;
  final int code;
  final String message;
  final bool? available;

  ValidateSubdomainResponse({
    required this.status,
    required this.code,
    required this.message,
    this.available,
  });

  factory ValidateSubdomainResponse.fromJson(Map<String, dynamic> json) =>
      ValidateSubdomainResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        available: json['available'] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'available': available,
      };
}

String validateSubdomainResponseToJson(ValidateSubdomainResponse data) =>
    json.encode(data.toJson());

ValidateSubdomainResponse validateSubdomainResponseFromJson(String str) =>
    ValidateSubdomainResponse.fromJson(json.decode(str));

/// Subdomain rules
class SubdomainRules {
  final int minLength;
  final int maxLength;
  final String pattern;
  final List<String> reserved;

  SubdomainRules({
    required this.minLength,
    required this.maxLength,
    required this.pattern,
    required this.reserved,
  });

  factory SubdomainRules.fromJson(Map<String, dynamic> json) => SubdomainRules(
        minLength: json['min_length'] as int,
        maxLength: json['max_length'] as int,
        pattern: json['pattern'] as String,
        reserved: List<String>.from(json['reserved']),
      );

  Map<String, dynamic> toJson() => {
        'min_length': minLength,
        'max_length': maxLength,
        'pattern': pattern,
        'reserved': reserved,
      };
}

/// Organization setup information
class OrgSetupInfo {
  final List<String> supportedCurrencies;
  final List<String> supportedTimezones;
  final SubdomainRules subdomainRules;

  OrgSetupInfo({
    required this.supportedCurrencies,
    required this.supportedTimezones,
    required this.subdomainRules,
  });

  factory OrgSetupInfo.fromJson(Map<String, dynamic> json) => OrgSetupInfo(
        supportedCurrencies: List<String>.from(json['supported_currencies']),
        supportedTimezones: List<String>.from(json['supported_timezones']),
        subdomainRules: SubdomainRules.fromJson(json['subdomain_rules']),
      );

  Map<String, dynamic> toJson() => {
        'supported_currencies': supportedCurrencies,
        'supported_timezones': supportedTimezones,
        'subdomain_rules': subdomainRules.toJson(),
      };
}

/// Response model for organization setup info
class OrgSetupInfoResponse {
  final bool status;
  final int code;
  final String message;
  final OrgSetupInfo? data;

  OrgSetupInfoResponse({
    required this.status,
    required this.code,
    required this.message,
    this.data,
  });

  factory OrgSetupInfoResponse.fromJson(Map<String, dynamic> json) =>
      OrgSetupInfoResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        data: json['data'] != null ? OrgSetupInfo.fromJson(json['data']) : null,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'data': data?.toJson(),
      };
}

String orgSetupInfoResponseToJson(OrgSetupInfoResponse data) =>
    json.encode(data.toJson());

OrgSetupInfoResponse orgSetupInfoResponseFromJson(String str) =>
    OrgSetupInfoResponse.fromJson(json.decode(str));

/// Response model for organizations list
class OrgListResponse {
  final bool status;
  final int code;
  final String message;
  final List<Organization>? data;

  OrgListResponse({
    required this.status,
    required this.code,
    required this.message,
    this.data,
  });

  factory OrgListResponse.fromJson(Map<String, dynamic> json) =>
      OrgListResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        data: json['data'] != null
            ? (json['data'] as List)
                .map((e) => Organization.fromJson(e))
                .toList()
            : null,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'data': data?.map((e) => e.toJson()).toList(),
      };
}

String orgListResponseToJson(OrgListResponse data) =>
    json.encode(data.toJson());

OrgListResponse orgListResponseFromJson(String str) =>
    OrgListResponse.fromJson(json.decode(str));
