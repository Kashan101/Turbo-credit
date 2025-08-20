import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  final NumberFormat currencyFormatter = NumberFormat.currency(symbol: "\$ ", decimalDigits: 0);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Removing all non-digit characters
    final newText = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    // Formatting the value with the currency symbol
    final formattedText = newText != "" && newText.isNotEmpty ? currencyFormatter.format(int.parse(newText)) : "";

    // Maintaining the cursor position
    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
