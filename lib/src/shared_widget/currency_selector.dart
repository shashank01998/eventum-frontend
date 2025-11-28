// Currency selector widget

import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/src/core/helper/currency_helper.dart';
import 'package:eventum_app/src/core/response_model/currency_model.dart';
import 'package:flutter/material.dart';

class CurrencySelector extends StatelessWidget {
  final String selectedCurrency;
  final List<String>? currencies;
  final ValueChanged<String> onChanged;
  final String? labelText;
  final String? hintText;
  final bool enabled;

  const CurrencySelector({
    required this.selectedCurrency,
    required this.onChanged,
    this.currencies,
    this.labelText,
    this.hintText,
    this.enabled = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final availableCurrencies = currencies ?? CurrencyHelper.getSupportedCurrencies();

    return DropdownButtonFormField<String>(
      value: selectedCurrency,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: labelText ?? 'Currency',
        hintText: hintText ?? 'Select currency',
        border: const OutlineInputBorder(),
        enabled: enabled,
      ),
      items: availableCurrencies.map((currencyCode) {
        return DropdownMenuItem<String>(
          value: currencyCode,
          child: Row(
            children: [
              Text(
                CurrencyHelper.getCurrencySymbol(currencyCode),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$currencyCode - ${CurrencyHelper.getCurrencyName(currencyCode)}',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
      }).toList(),
      onChanged: enabled
          ? (value) {
              if (value != null) {
                onChanged(value);
              }
            }
          : null,
    );
  }
}

/// Compact currency selector (shows only code and symbol)
class CompactCurrencySelector extends StatelessWidget {
  final String selectedCurrency;
  final List<String>? currencies;
  final ValueChanged<String> onChanged;
  final bool enabled;

  const CompactCurrencySelector({
    required this.selectedCurrency,
    required this.onChanged,
    this.currencies,
    this.enabled = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final availableCurrencies = currencies ?? CurrencyHelper.getSupportedCurrencies();

    return DropdownButton<String>(
      value: selectedCurrency,
      underline: Container(
        height: 1,
        color: Colors.grey[400],
      ),
      items: availableCurrencies.map((currencyCode) {
        return DropdownMenuItem<String>(
          value: currencyCode,
          child: Text(
            '${CurrencyHelper.getCurrencySymbol(currencyCode)} $currencyCode',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        );
      }).toList(),
      onChanged: enabled
          ? (value) {
              if (value != null) {
                onChanged(value);
              }
            }
          : null,
    );
  }
}

/// Currency display chip
class CurrencyChip extends StatelessWidget {
  final String currencyCode;
  final VoidCallback? onTap;

  const CurrencyChip({
    required this.currencyCode,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).primaryColor.withOpacity(0.3),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              CurrencyHelper.getCurrencySymbol(currencyCode),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              currencyCode,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
