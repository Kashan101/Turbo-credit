class UserLocInstallmentResponseModel {
  int? statusCode;
  String? message;
  Data? data;

  UserLocInstallmentResponseModel({this.statusCode, this.message, this.data});

  UserLocInstallmentResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  int? userId;
  int? locType;
  int? planDuration;
  String? startDate;
  String? endDate;
  int? installmentAmount;
  int? installmentType;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
      this.userId,
      this.locType,
      this.planDuration,
      this.startDate,
      this.endDate,
      this.installmentAmount,
      this.installmentType,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    locType = json['loc_type'];
    planDuration = json['plan_duration'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    installmentAmount = json['installment_amount'];
    installmentType = json['installment_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['loc_type'] = this.locType;
    data['plan_duration'] = this.planDuration;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['installment_amount'] = this.installmentAmount;
    data['installment_type'] = this.installmentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
