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
  int? pinCode;
  bool? isVerified;
  bool? isSubscribed;
  int? role;
  bool? status;
  String? idFrontPic;
  String? idBackPic;
  String? userImage;
  bool? idFrontPicVerified;
  bool? idBackPicVerified;
  bool? userImageVerified;
  String? createdAt;
  int? isDocsVerified;
  String? verificationDesc;
  String? updatedAt;
  String? myReferelCode;
  String? byReferel;
  int? myReferelsCount;
  Address? address;

  UserProfileData(
      {this.id,
      this.name,
      this.email,
      this.phone,
      this.sSN,
      this.userAccountNumber,
      this.dob,
      this.pinCode,
      this.isVerified,
      this.isSubscribed,
      this.role,
      this.status,
      this.myReferelCode,
      this.byReferel,
      this.myReferelsCount,
      this.idFrontPic,
      this.isDocsVerified,
      this.verificationDesc,
      this.idBackPic,
      this.userImage,
      this.idFrontPicVerified,
      this.idBackPicVerified,
      this.userImageVerified,
      this.createdAt,
      this.updatedAt,
      this.address});

  UserProfileData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    sSN = json['SSN'];
    userAccountNumber = json['user_account_number'];
    dob = json['dob'];
    pinCode = json['pin_code'];
    isVerified = json['is_verified'];
    isSubscribed = json['is_subscribed'];
    isDocsVerified = json['is_docs_verified'];
    verificationDesc = json['verification_desc'];
    role = json['role'];
    status = json['status'];
    idFrontPic = json['id_front_pic'];
    idBackPic = json['id_back_pic'];
    userImage = json['user_image'];
    idFrontPicVerified = json['id_front_pic_verified'];
    idBackPicVerified = json['id_back_pic_verified'];
    userImageVerified = json['user_image_verified'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    myReferelCode = json['my_referel_code'];
    byReferel = json['by_referel'];
    myReferelsCount = json['my_referels_count'];
    address = json['Address'] != null ? new Address.fromJson(json['Address']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['SSN'] = this.sSN;
    data['is_docs_verified'] = this.isDocsVerified;
    data['verification_desc'] = this.verificationDesc;
    data['user_account_number'] = this.userAccountNumber;
    data['dob'] = this.dob;
    data['pin_code'] = this.pinCode;
    data['is_verified'] = this.isVerified;
    data['is_subscribed'] = this.isSubscribed;
    data['role'] = this.role;
    data['status'] = this.status;
    data['id_front_pic'] = this.idFrontPic;
    data['id_back_pic'] = this.idBackPic;
    data['user_image'] = this.userImage;
    data['id_front_pic_verified'] = this.idFrontPicVerified;
    data['id_back_pic_verified'] = this.idBackPicVerified;
    data['user_image_verified'] = this.userImageVerified;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['my_referel_code'] = this.myReferelCode;
    data['by_referel'] = this.byReferel;
    data['my_referels_count'] = this.myReferelsCount;
    if (this.address != null) {
      data['Address'] = this.address!.toJson();
    }
    return data;
  }
}

class Address {
  int? id;
  int? userId;
  String? streetAddress;
  String? houseNumber;
  String? city;
  String? state;
  String? zipCode;
  String? createdAt;
  String? updatedAt;

  Address(
      {this.id,
      this.userId,
      this.streetAddress,
      this.houseNumber,
      this.city,
      this.state,
      this.zipCode,
      this.createdAt,
      this.updatedAt});

  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    streetAddress = json['street_address'];
    houseNumber = json['house_number'];
    city = json['city'];
    state = json['state'];
    zipCode = json['zip_code'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['street_address'] = this.streetAddress;
    data['house_number'] = this.houseNumber;
    data['city'] = this.city;
    data['state'] = this.state;
    data['zip_code'] = this.zipCode;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
