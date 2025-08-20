class SignupResponseModel {
  int? statusCode;
  String? message;
  Data? data;

  SignupResponseModel({this.statusCode, this.message, this.data});

  SignupResponseModel.fromJson(Map<String, dynamic> json) {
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
  bool? isVerified;
  bool? isSubscribed;
  int? role;
  bool? status;
  int? id;
  String? name;
  String? email;
  String? phone;
  String? sSN;
  String? userAccountNumber;
  String? dob;
  String? password;
  int? pinCode;
  String? idFrontPic;
  String? idBackPic;
  String? userImage;

  Data(
      {this.createdAt,
      this.updatedAt,
      this.isVerified,
      this.isSubscribed,
      this.role,
      this.status,
      this.id,
      this.name,
      this.email,
      this.phone,
      this.sSN,
      this.userAccountNumber,
      this.dob,
      this.password,
      this.pinCode,
      this.idFrontPic,
      this.idBackPic,
      this.userImage});

  Data.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    isVerified = json['is_verified'];
    isSubscribed = json['is_subscribed'];
    role = json['role'];
    status = json['status'];
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    sSN = json['SSN'];
    userAccountNumber = json['user_account_number'];
    dob = json['dob'];
    password = json['password'];
    pinCode = json['pin_code'];
    idFrontPic = json['id_front_pic'];
    idBackPic = json['id_back_pic'];
    userImage = json['user_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['is_verified'] = this.isVerified;
    data['is_subscribed'] = this.isSubscribed;
    data['role'] = this.role;
    data['status'] = this.status;
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['SSN'] = this.sSN;
    data['user_account_number'] = this.userAccountNumber;
    data['dob'] = this.dob;
    data['password'] = this.password;
    data['pin_code'] = this.pinCode;
    data['id_front_pic'] = this.idFrontPic;
    data['id_back_pic'] = this.idBackPic;
    data['user_image'] = this.userImage;
    return data;
  }
}
