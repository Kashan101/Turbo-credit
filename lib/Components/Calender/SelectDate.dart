import 'package:flutter/material.dart';

class SelectDateCalender {
  Future<void> selectDateCalender(BuildContext context, Function(DateTime) selectDate,
      {DateTime? initialDate, DateTime? firstDate, DateTime? lastDate}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(DateTime.now().year - 100, 1),
      lastDate: lastDate ?? DateTime.now(),
    );
    if (picked != null) {
      selectDate(picked);
    }
  }
}
