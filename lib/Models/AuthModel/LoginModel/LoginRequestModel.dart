class LoginRequestModel {
  String? email;
  String? password;
  String? deviceToken;
  int? pinCode;

  LoginRequestModel({this.email, this.password, this.deviceToken, this.pinCode});

  LoginRequestModel.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    password = json['password'];
    deviceToken = json['device_token'];
    pinCode = json['pin_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['password'] = this.password;
    data['device_token'] = this.deviceToken;
    data['pin_code'] = this.pinCode;
    return data;
  }
}
