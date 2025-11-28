// Extension methods for double to support currency operations

import 'package:eventum_app/src/core/helper/currency_helper.dart';

extension DoubleExtension on double {
  /// Format double as currency
  /// Example: 1234.56.toCurrency('USD') => "$1,234.56"
  String toCurrency(String currencyCode) {
    return CurrencyHelper.formatAmount(this, currencyCode);
  }

  /// Convert to minor units (cents, paise, etc.)
  /// Example: 10.50.toMinorUnits('USD') => 1050
  int toMinorUnits(String currencyCode) {
    return CurrencyHelper.toMinorUnits(this, currencyCode);
  }

  /// Format as amount only (no currency symbol)
  /// Example: 1234.56.formatAmount() => "1,234.56"
  String formatAmount() {
    return CurrencyHelper.formatAmountOnly(this);
  }

  /// Calculate percentage of this amount
  /// Example: 100.0.percentOf(20) => 20.0
  double percentOf(double percentage) {
    return this * (percentage / 100);
  }

  /// Apply discount percentage and return new amount
  /// Example: 100.0.applyDiscount(20) => 80.0
  double applyDiscount(double discountPercent) {
    return CurrencyHelper.calculateFinalPrice(this, discountPercent);
  }

  /// Get discount amount
  /// Example: 100.0.discountAmount(20) => 20.0
  double discountAmount(double discountPercent) {
    return CurrencyHelper.calculateDiscount(this, discountPercent);
  }

  /// Round to 2 decimal places (standard for currency)
  /// Example: 10.556.roundToCurrency() => 10.56
  double roundToCurrency() {
    return (this * 100).round() / 100;
  }

  /// Check if amount is equal considering floating point precision
  /// Example: 10.0.isEqualTo(10.001, tolerance: 0.01) => true
  bool isEqualTo(double other, {double tolerance = 0.01}) {
    return CurrencyHelper.areAmountsEqual(this, other, tolerance: tolerance);
  }
}

extension IntExtension on int {
  /// Convert from minor units to major units
  /// Example: 1050.fromMinorUnits('USD') => 10.50
  double fromMinorUnits(String currencyCode) {
    return CurrencyHelper.fromMinorUnits(this, currencyCode);
  }

  /// Format as currency from minor units
  /// Example: 1050.toCurrencyFromMinorUnits('USD') => "$10.50"
  String toCurrencyFromMinorUnits(String currencyCode) {
    final amount = CurrencyHelper.fromMinorUnits(this, currencyCode);
    return CurrencyHelper.formatAmount(amount, currencyCode);
  }
}
