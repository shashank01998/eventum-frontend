// Currency data models for multi-currency support

import 'dart:convert';

/// Currency model representing a supported currency
class Currency {
  final String code; // ISO 4217 code: 'USD', 'EUR', etc.
  final String name; // Full name: 'US Dollar'
  final String symbol; // Symbol: '$'
  final int minorUnits; // Decimal places (usually 2)
  final List<String> countries;

  Currency({
    required this.code,
    required this.name,
    required this.symbol,
    required this.minorUnits,
    required this.countries,
  });

  factory Currency.fromJson(Map<String, dynamic> json) => Currency(
        code: json['code'] as String,
        name: json['name'] as String,
        symbol: json['symbol'] as String,
        minorUnits: json['minor_units'] as int? ?? 2,
        countries: json['countries'] != null
            ? List<String>.from(json['countries'])
            : [],
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'name': name,
        'symbol': symbol,
        'minor_units': minorUnits,
        'countries': countries,
      };

  @override
  String toString() => '$symbol $code - $name';
}

/// Response model for supported currencies API
class SupportedCurrenciesResponse {
  final bool status;
  final int code;
  final String message;
  final List<Currency>? data;

  SupportedCurrenciesResponse({
    required this.status,
    required this.code,
    required this.message,
    this.data,
  });

  factory SupportedCurrenciesResponse.fromJson(Map<String, dynamic> json) =>
      SupportedCurrenciesResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        data: json['data'] != null
            ? (json['data'] as List).map((e) => Currency.fromJson(e)).toList()
            : null,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'data': data?.map((e) => e.toJson()).toList(),
      };
}

String supportedCurrenciesResponseToJson(SupportedCurrenciesResponse data) =>
    json.encode(data.toJson());

SupportedCurrenciesResponse supportedCurrenciesResponseFromJson(String str) =>
    SupportedCurrenciesResponse.fromJson(json.decode(str));

/// Response model for currency validation
class ValidateCurrencyResponse {
  final bool status;
  final int code;
  final String message;
  final bool? valid;
  final Currency? currency;

  ValidateCurrencyResponse({
    required this.status,
    required this.code,
    required this.message,
    this.valid,
    this.currency,
  });

  factory ValidateCurrencyResponse.fromJson(Map<String, dynamic> json) =>
      ValidateCurrencyResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        valid: json['valid'] as bool?,
        currency: json['currency'] != null
            ? Currency.fromJson(json['currency'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'valid': valid,
        'currency': currency?.toJson(),
      };
}

String validateCurrencyResponseToJson(ValidateCurrencyResponse data) =>
    json.encode(data.toJson());

ValidateCurrencyResponse validateCurrencyResponseFromJson(String str) =>
    ValidateCurrencyResponse.fromJson(json.decode(str));

/// Response model for currency formatting
class FormatCurrencyResponse {
  final bool status;
  final int code;
  final String message;
  final String? formatted; // e.g., "$1,234.56"
  final int? minorUnits; // Amount in smallest unit (cents)

  FormatCurrencyResponse({
    required this.status,
    required this.code,
    required this.message,
    this.formatted,
    this.minorUnits,
  });

  factory FormatCurrencyResponse.fromJson(Map<String, dynamic> json) =>
      FormatCurrencyResponse(
        status: json['status'] as bool,
        code: json['code'] as int,
        message: json['message'] as String,
        formatted: json['formatted'] as String?,
        minorUnits: json['minor_units'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'code': code,
        'message': message,
        'formatted': formatted,
        'minor_units': minorUnits,
      };
}

String formatCurrencyResponseToJson(FormatCurrencyResponse data) =>
    json.encode(data.toJson());

FormatCurrencyResponse formatCurrencyResponseFromJson(String str) =>
    FormatCurrencyResponse.fromJson(json.decode(str));

/// Request model for formatting currency
class FormatCurrencyRequest {
  final double amount;
  final String currency;

  FormatCurrencyRequest({
    required this.amount,
    required this.currency,
  });

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'currency': currency,
      };
}
