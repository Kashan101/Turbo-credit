class GetUserLocResponseModel {
  int? statusCode;
  String? message;
  List<UserLocData>? data;

  GetUserLocResponseModel({this.statusCode, this.message, this.data});

  GetUserLocResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <UserLocData>[];
      json['data'].forEach((v) {
        data!.add(new UserLocData.fromJson(v));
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

class UserLocData {
  int? id;
  int? userId;
  int? locType;
  int? planDuration;
  String? startDate;
  String? endDate;
  int? installmentAmount;
  int? installmentType;
  int? isApproved;
  String? message;
  bool? payment;
  String? createdAt;
  String? updatedAt;
  List<UserLocInstallmentDocs>? userLocInstallmentDocs;

  UserLocData(
      {this.id,
      this.userId,
      this.locType,
      this.planDuration,
      this.startDate,
      this.payment,
      this.endDate,
      this.installmentAmount,
      this.installmentType,
      this.isApproved,
      this.message,
      this.createdAt,
      this.updatedAt,
      this.userLocInstallmentDocs});

  UserLocData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    locType = json['loc_type'];
    planDuration = json['plan_duration'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    installmentAmount = json['installment_amount'];
    installmentType = json['installment_type'];
    isApproved = json['is_approved'];
    payment = json['payment'];
    message = json['message'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['userLocInstallmentDocs'] != null) {
      userLocInstallmentDocs = <UserLocInstallmentDocs>[];
      json['userLocInstallmentDocs'].forEach((v) {
        userLocInstallmentDocs!.add(new UserLocInstallmentDocs.fromJson(v));
      });
    }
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
    data['is_approved'] = this.isApproved;
    data['payment'] = this.payment;
    data['message'] = this.message;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userLocInstallmentDocs != null) {
      data['userLocInstallmentDocs'] = this.userLocInstallmentDocs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserLocInstallmentDocs {
  int? id;
  int? userId;
  int? userLocInstallmentId;
  String? url;
  int? isApproved;
  String? message;
  String? createdAt;
  String? updatedAt;

  UserLocInstallmentDocs(
      {this.id,
      this.userId,
      this.userLocInstallmentId,
      this.url,
      this.isApproved,
      this.message,
      this.createdAt,
      this.updatedAt});

  UserLocInstallmentDocs.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    userLocInstallmentId = json['user_loc_installment_id'];
    url = json['url'];
    isApproved = json['is_approved'];
    message = json['message'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['user_loc_installment_id'] = this.userLocInstallmentId;
    data['url'] = this.url;
    data['is_approved'] = this.isApproved;
    data['message'] = this.message;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
