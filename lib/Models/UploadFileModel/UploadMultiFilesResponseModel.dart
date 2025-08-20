class UploadMultiFilesResponseModel {
  int? statusCode;
  String? message;
  List<Data>? data;

  UploadMultiFilesResponseModel({this.statusCode, this.message, this.data});

  UploadMultiFilesResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  String? createdAt;
  String? updatedAt;
  int? id;
  String? url;
  int? userLocInstallmentId;
  int? userId;

  Data({this.createdAt, this.updatedAt, this.id, this.url, this.userLocInstallmentId, this.userId});

  Data.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    id = json['id'];
    url = json['url'];
    userLocInstallmentId = json['user_loc_installment_id'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['id'] = this.id;
    data['url'] = this.url;
    data['user_loc_installment_id'] = this.userLocInstallmentId;
    data['user_id'] = this.userId;
    return data;
  }
}
