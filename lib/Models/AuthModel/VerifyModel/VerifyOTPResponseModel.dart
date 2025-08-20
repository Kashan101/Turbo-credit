class VerifyOTPResponseModel {
  int? statusCode;
  String? message;
  String? accessToken;

  VerifyOTPResponseModel({this.statusCode, this.message, this.accessToken});

  VerifyOTPResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    accessToken = json['accessToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    data['accessToken'] = this.accessToken;
    return data;
  }
}
