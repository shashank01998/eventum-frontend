import 'package:intl/intl.dart';

extension FormatPrice on double {
  String formatPrice() {
    final formatter =
        NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);
    return formatter.format(this);
  }

   String formatPriceAndRound() {
    final formatter =
        NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);
    return formatter.format(this);
  }
}
