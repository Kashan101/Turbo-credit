import 'package:flutter/services.dart';

class CardExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text;
    int selectionIndex = newValue.selection.end;

    // Remove any existing '/'
    if (text.contains('/')) {
      text = text.replaceAll('/', '');
      selectionIndex--;
    }

    // Insert '/' after the first two digits
    if (text.length >= 2) {
      text = text.substring(0, 2) + '/' + text.substring(2);
      selectionIndex++;
    }

    // Ensure that the text does not exceed MM/YY format
    if (text.length > 5) {
      text = text.substring(0, 5);
      selectionIndex = text.length;
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}
