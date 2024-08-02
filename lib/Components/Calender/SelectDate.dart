import 'package:flutter/material.dart';

class SelectDateCalender {
  Future<void> selectDateCalender(BuildContext context, Function(DateTime) selectDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(DateTime.now().year - 100, 1),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      selectDate(picked);
    }
  }
}
