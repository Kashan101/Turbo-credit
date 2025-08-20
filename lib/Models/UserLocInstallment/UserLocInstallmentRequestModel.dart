class UserLocInstallmentRequestModel {
  int? locType;
  int? planDuration;
  DateTime? startDate;
  DateTime? endDate;
  dynamic installmentAmount;
  int? installmentType;

  UserLocInstallmentRequestModel(
      {this.locType,
      this.planDuration,
      this.startDate,
      this.endDate,
      this.installmentAmount,
      this.installmentType});

  UserLocInstallmentRequestModel.fromJson(Map<String, dynamic> json) {
    locType = json['loc_type'];
    planDuration = json['plan_duration'];
    startDate = json['start_date'] == null ? null : DateTime.parse(json['start_date']);
    endDate = json['end_date'] == null ? null : DateTime.parse(json['end_date']);
    installmentAmount = json['installment_amount'];
    installmentType = json['installment_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['loc_type'] = this.locType;
    data['plan_duration'] = this.planDuration;
    data['start_date'] = this.startDate?.toIso8601String();
    data['end_date'] = this.endDate?.toIso8601String();
    data['installment_amount'] = this.installmentAmount;
    data['installment_type'] = this.installmentType;
    return data;
  }
}
