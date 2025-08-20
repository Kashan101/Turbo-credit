import 'package:flutter/services.dart';

class SetCardNumberFormatter extends TextInputFormatter {
  int numberSet;
  String textAddInSpace;

  SetCardNumberFormatter({this.numberSet = 4, this.textAddInSpace = " - "});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue previousValue,
    TextEditingValue nextValue,
  ) {
    var inputText = nextValue.text;

    if (nextValue.selection.baseOffset == 0) {
      return nextValue;
    }

    var bufferString = StringBuffer();
    for (int i = 0; i < inputText.length; i++) {
      bufferString.write(inputText[i]);
      var nonZeroIndexValue = i + 1;
      if (nonZeroIndexValue % numberSet == 0 && nonZeroIndexValue != inputText.length) {
        bufferString.write(textAddInSpace);
      }
    }

    var string = bufferString.toString();
    return nextValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(
        offset: string.length,
      ),
    );
  }
}
