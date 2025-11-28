// Currency helper for formatting and conversion

import 'dart:math';
import 'package:intl/intl.dart';

/// Helper class for currency operations
class CurrencyHelper {
  /// Map of currency codes to their symbols
  static final Map<String, String> currencySymbols = {
    'INR': '₹',
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'AUD': 'A\$',
    'CAD': 'C\$',
    'SGD': 'S\$',
    'AED': 'د.إ',
    'MYR': 'RM',
  };

  /// Map of currency codes to their names
  static final Map<String, String> currencyNames = {
    'INR': 'Indian Rupee',
    'USD': 'US Dollar',
    'EUR': 'Euro',
    'GBP': 'British Pound',
    'AUD': 'Australian Dollar',
    'CAD': 'Canadian Dollar',
    'SGD': 'Singapore Dollar',
    'AED': 'UAE Dirham',
    'MYR': 'Malaysian Ringgit',
  };

  /// Format amount with currency symbol
  /// Example: formatAmount(1234.56, 'USD') => "$1,234.56"
  static String formatAmount(double amount, String currencyCode) {
    final symbol = getCurrencySymbol(currencyCode);
    final formatter = NumberFormat('#,##0.00', 'en_US');
    final formattedAmount = formatter.format(amount);
    
    // For some currencies, symbol goes after the amount
    if (currencyCode == 'EUR') {
      return '$formattedAmount$symbol';
    }
    
    return '$symbol$formattedAmount';
  }

  /// Format amount without currency symbol
  /// Example: formatAmountOnly(1234.56) => "1,234.56"
  static String formatAmountOnly(double amount) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return formatter.format(amount);
  }

  /// Convert amount to minor units (cents, paise, etc.)
  /// Example: toMinorUnits(10.50, 'USD') => 1050 (cents)
  static int toMinorUnits(double amount, String currencyCode) {
    final minorUnits = _getMinorUnits(currencyCode);
    return (amount * pow(10, minorUnits)).round();
  }

  /// Convert from minor units to major units
  /// Example: fromMinorUnits(1050, 'USD') => 10.50
  static double fromMinorUnits(int amount, String currencyCode) {
    final minorUnits = _getMinorUnits(currencyCode);
    return amount / pow(10, minorUnits);
  }

  /// Get currency symbol for a given currency code
  /// Example: getCurrencySymbol('USD') => "$"
  static String getCurrencySymbol(String currencyCode) {
    return currencySymbols[currencyCode.toUpperCase()] ?? currencyCode;
  }

  /// Get currency name for a given currency code
  /// Example: getCurrencyName('USD') => "US Dollar"
  static String getCurrencyName(String currencyCode) {
    return currencyNames[currencyCode.toUpperCase()] ?? currencyCode;
  }

  /// Get display text for currency (symbol + code)
  /// Example: getCurrencyDisplay('USD') => "$ USD"
  static String getCurrencyDisplay(String currencyCode) {
    final symbol = getCurrencySymbol(currencyCode);
    return '$symbol $currencyCode';
  }

  /// Get full display text (symbol + code + name)
  /// Example: getCurrencyFullDisplay('USD') => "$ USD - US Dollar"
  static String getCurrencyFullDisplay(String currencyCode) {
    final symbol = getCurrencySymbol(currencyCode);
    final name = getCurrencyName(currencyCode);
    return '$symbol $currencyCode - $name';
  }

  /// Check if currency code is supported
  static bool isSupportedCurrency(String currencyCode) {
    return currencySymbols.containsKey(currencyCode.toUpperCase());
  }

  /// Get list of all supported currency codes
  static List<String> getSupportedCurrencies() {
    return currencySymbols.keys.toList();
  }

  /// Parse amount from formatted string
  /// Example: parseAmount("$1,234.56") => 1234.56
  static double? parseAmount(String formattedAmount) {
    try {
      // Remove currency symbols and spaces
      String cleaned = formattedAmount.replaceAll(RegExp(r'[^\d.,]'), '');
      // Remove commas
      cleaned = cleaned.replaceAll(',', '');
      return double.parse(cleaned);
    } catch (e) {
      return null;
    }
  }

  /// Get the number of decimal places for a currency
  /// Most currencies use 2 decimal places
  static int _getMinorUnits(String currencyCode) {
    // Special cases for currencies with different decimal places
    switch (currencyCode.toUpperCase()) {
      case 'JPY': // Japanese Yen has no decimal places
      case 'KRW': // Korean Won has no decimal places
        return 0;
      case 'BHD': // Bahraini Dinar has 3 decimal places
      case 'KWD': // Kuwaiti Dinar has 3 decimal places
        return 3;
      default:
        return 2; // Most currencies use 2 decimal places
    }
  }

  /// Format price range
  /// Example: formatPriceRange(10.00, 50.00, 'USD') => "$10.00 - $50.00"
  static String formatPriceRange(
    double minPrice,
    double maxPrice,
    String currencyCode,
  ) {
    final minFormatted = formatAmount(minPrice, currencyCode);
    final maxFormatted = formatAmount(maxPrice, currencyCode);
    return '$minFormatted - $maxFormatted';
  }

  /// Calculate discount amount
  /// Example: calculateDiscount(100, 20) => 20.00
  static double calculateDiscount(double originalPrice, double discountPercent) {
    return originalPrice * (discountPercent / 100);
  }

  /// Calculate final price after discount
  /// Example: calculateFinalPrice(100, 20) => 80.00
  static double calculateFinalPrice(double originalPrice, double discountPercent) {
    return originalPrice - calculateDiscount(originalPrice, discountPercent);
  }

  /// Format discount percentage
  /// Example: formatDiscount(20) => "20% OFF"
  static String formatDiscount(double discountPercent) {
    return '${discountPercent.toStringAsFixed(0)}% OFF';
  }

  /// Compare amounts considering floating point precision
  static bool areAmountsEqual(double amount1, double amount2,
      {double tolerance = 0.01}) {
    return (amount1 - amount2).abs() < tolerance;
  }
}
