class PaymentHistoryResponseModel {
  int? statusCode;
  String? message;
  List<PaymentHistory>? data;

  PaymentHistoryResponseModel({this.statusCode, this.message, this.data});

  PaymentHistoryResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PaymentHistory>[];
      json['data'].forEach((v) {
        data!.add(new PaymentHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PaymentHistory {
  int? status;
  String? paymentMethod;
  String? categoryName;
  int? categoryId;
  String? planDuration;
  String? installmentMonth;
  String? paymentAmount;
  String? date;
  int? point;

  PaymentHistory(
      {this.status,
      this.paymentMethod,
      this.categoryName,
      this.categoryId,
      this.planDuration,
      this.installmentMonth,
      this.paymentAmount,
      this.date,
      this.point});

  PaymentHistory.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    paymentMethod = json['paymentMethod'];
    categoryName = json['categoryName'];
    categoryId = json['categoryId'];
    planDuration = json['planDuration'];
    installmentMonth = json['installmentMonth'];
    paymentAmount = json['paymentAmount'];
    date = json['date'];
    point = json['point'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['paymentMethod'] = this.paymentMethod;
    data['categoryName'] = this.categoryName;
    data['categoryId'] = this.categoryId;
    data['planDuration'] = this.planDuration;
    data['installmentMonth'] = this.installmentMonth;
    data['paymentAmount'] = this.paymentAmount;
    data['date'] = this.date;
    data['point'] = this.point;
    return data;
  }
}
