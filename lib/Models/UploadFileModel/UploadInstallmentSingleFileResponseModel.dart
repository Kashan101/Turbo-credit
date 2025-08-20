class UploadInstallmentSingleFileResponseModel {
  int? statusCode;
  String? message;
  Data? data;

  UploadInstallmentSingleFileResponseModel({this.statusCode, this.message, this.data});

  UploadInstallmentSingleFileResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? createdAt;
  String? updatedAt;
  int? isApproved;
  int? id;
  String? url;
  int? userLocInstallmentId;
  int? userId;

  Data({this.createdAt, this.updatedAt, this.isApproved, this.id, this.url, this.userLocInstallmentId, this.userId});

  Data.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    isApproved = json['is_approved'];
    id = json['id'];
    url = json['url'];
    userLocInstallmentId = json['user_loc_installment_id'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['is_approved'] = this.isApproved;
    data['id'] = this.id;
    data['url'] = this.url;
    data['user_loc_installment_id'] = this.userLocInstallmentId;
    data['user_id'] = this.userId;
    return data;
  }
}
