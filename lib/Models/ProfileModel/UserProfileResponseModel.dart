class UserProfileResponseModel {
  int? statusCode;
  String? message;
  UserProfileData? data;

  UserProfileResponseModel({this.statusCode, this.message, this.data});

  UserProfileResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new UserProfileData.fromJson(json['data']) : null;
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

class UserProfileData {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? sSN;
  dynamic userAccountNumber;
  String? dob;
  String? password;
  int? pinCode;
  bool? isVerified;
  bool? isSubscribed;
  int? role;
  bool? status;
  String? idFrontPic;
  String? idBackPic;
  String? userImage;
  int? otp;
  String? createdAt;
  String? updatedAt;

  UserProfileData(
      {this.id,
      this.name,
      this.email,
      this.phone,
      this.sSN,
      this.userAccountNumber,
      this.dob,
      this.password,
      this.pinCode,
      this.isVerified,
      this.isSubscribed,
      this.role,
      this.status,
      this.idFrontPic,
      this.idBackPic,
      this.userImage,
      this.otp,
      this.createdAt,
      this.updatedAt});

  UserProfileData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    sSN = json['SSN'];
    userAccountNumber = json['user_account_number'];
    dob = json['dob'];
    password = json['password'];
    pinCode = json['pin_code'];
    isVerified = json['is_verified'];
    isSubscribed = json['is_subscribed'];
    role = json['role'];
    status = json['status'];
    idFrontPic = json['id_front_pic'];
    idBackPic = json['id_back_pic'];
    userImage = json['user_image'];
    otp = json['otp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['SSN'] = this.sSN;
    data['user_account_number'] = this.userAccountNumber;
    data['dob'] = this.dob;
    data['password'] = this.password;
    data['pin_code'] = this.pinCode;
    data['is_verified'] = this.isVerified;
    data['is_subscribed'] = this.isSubscribed;
    data['role'] = this.role;
    data['status'] = this.status;
    data['id_front_pic'] = this.idFrontPic;
    data['id_back_pic'] = this.idBackPic;
    data['user_image'] = this.userImage;
    data['otp'] = this.otp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
