// Price display widget with currency formatting

import 'package:eventum_app/src/core/helper/currency_helper.dart';
import 'package:eventum_app/src/core/extension/double_extension.dart';
import 'package:flutter/material.dart';

/// Widget to display price with proper currency formatting
class PriceDisplay extends StatelessWidget {
  final double amount;
  final String currency;
  final TextStyle? textStyle;
  final bool showCurrencyCode;

  const PriceDisplay({
    required this.amount,
    required this.currency,
    this.textStyle,
    this.showCurrencyCode = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final formattedPrice = amount.toCurrency(currency);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          formattedPrice,
          style: textStyle ?? Theme.of(context).textTheme.titleMedium,
        ),
        if (showCurrencyCode) ...[
          const SizedBox(width: 4),
          Text(
            currency,
            style: (textStyle ?? Theme.of(context).textTheme.bodySmall)
                ?.copyWith(
              color: Colors.grey[600],
              fontSize:
                  ((textStyle?.fontSize ?? 14) * 0.7),
            ),
          ),
        ],
      ],
    );
  }
}

/// Widget to display discounted price with strikethrough
class DiscountedPriceDisplay extends StatelessWidget {
  final double originalPrice;
  final double discountedPrice;
  final String currency;
  final TextStyle? priceStyle;
  final TextStyle? originalPriceStyle;

  const DiscountedPriceDisplay({
    required this.originalPrice,
    required this.discountedPrice,
    required this.currency,
    this.priceStyle,
    this.originalPriceStyle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          discountedPrice.toCurrency(currency),
          style: priceStyle ??
              Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
        ),
        const SizedBox(width: 8),
        Text(
          originalPrice.toCurrency(currency),
          style: originalPriceStyle ??
              Theme.of(context).textTheme.bodyMedium?.copyWith(
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey[600],
                  ),
        ),
      ],
    );
  }
}

/// Widget to display price range
class PriceRangeDisplay extends StatelessWidget {
  final double minPrice;
  final double maxPrice;
  final String currency;
  final TextStyle? textStyle;

  const PriceRangeDisplay({
    required this.minPrice,
    required this.maxPrice,
    required this.currency,
    this.textStyle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final minFormatted = minPrice.toCurrency(currency);
    final maxFormatted = maxPrice.toCurrency(currency);

    return Text(
      '$minFormatted - $maxFormatted',
      style: textStyle ?? Theme.of(context).textTheme.titleMedium,
    );
  }
}

/// Widget to display discount percentage badge
class DiscountBadge extends StatelessWidget {
  final double discountPercent;
  final Color? backgroundColor;
  final Color? textColor;

  const DiscountBadge({
    required this.discountPercent,
    this.backgroundColor,
    this.textColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.red[600],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        CurrencyHelper.formatDiscount(discountPercent),
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Large price display for checkout/confirmation screens
class LargePriceDisplay extends StatelessWidget {
  final double amount;
  final String currency;
  final String? label;
  final Color? color;

  const LargePriceDisplay({
    required this.amount,
    required this.currency,
    this.label,
    this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 4),
        ],
        Text(
          amount.toCurrency(currency),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color ?? Theme.of(context).primaryColor,
              ),
        ),
      ],
    );
  }
}

/// Price display with breakdown (subtotal, discount, total)
class PriceBreakdownDisplay extends StatelessWidget {
  final double subtotal;
  final double? discount;
  final double? tax;
  final String currency;

  const PriceBreakdownDisplay({
    required this.subtotal,
    required this.currency,
    this.discount,
    this.tax,
    super.key,
  });

  double get total {
    double amount = subtotal;
    if (discount != null) amount -= discount!;
    if (tax != null) amount += tax!;
    return amount;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow(
          context,
          'Subtotal',
          subtotal.toCurrency(currency),
        ),
        if (discount != null && discount! > 0) ...[
          const SizedBox(height: 8),
          _buildRow(
            context,
            'Discount',
            '-${discount!.toCurrency(currency)}',
            valueColor: Colors.green[700],
          ),
        ],
        if (tax != null && tax! > 0) ...[
          const SizedBox(height: 8),
          _buildRow(
            context,
            'Tax',
            tax!.toCurrency(currency),
          ),
        ],
        const Divider(height: 24),
        _buildRow(
          context,
          'Total',
          total.toCurrency(currency),
          isTotal: true,
        ),
      ],
    );
  }

  Widget _buildRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
                color: valueColor,
                fontSize: isTotal ? 18 : null,
              ),
        ),
      ],
    );
  }
}
