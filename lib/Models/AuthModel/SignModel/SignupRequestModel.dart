class SignupRequestModel {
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
  String? deviceToken;
  String? byReferel;
  Address? address;

  SignupRequestModel(
      {this.name,
      this.email,
      this.phone,
      this.sSN,
      this.deviceToken,
      this.userAccountNumber,
      this.dob,
      this.password,
      this.pinCode,
      this.byReferel,
      this.idFrontPic,
      this.idBackPic,
      this.userImage,
      this.address});

  SignupRequestModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    deviceToken = json['device_token'];
    sSN = json['SSN'];
    userAccountNumber = json['user_account_number'];
    dob = json['dob'];
    password = json['password'];
    pinCode = json['pin_code'];
    idFrontPic = json['id_front_pic'];
    idBackPic = json['id_back_pic'];
    userImage = json['user_image'];
    byReferel = json['by_referel'];
    address = json['address'] != null ? new Address.fromJson(json['address']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data['device_token'] = this.deviceToken;
    data['phone'] = this.phone;
    data['SSN'] = this.sSN;
    data['user_account_number'] = this.userAccountNumber;
    data['dob'] = this.dob;
    data['password'] = this.password;
    data['pin_code'] = this.pinCode;
    data['id_front_pic'] = this.idFrontPic;
    data['id_back_pic'] = this.idBackPic;
    data['user_image'] = this.userImage;
    data['by_referel'] = this.byReferel;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    return data;
  }
}

class Address {
  String? streetAddress;
  String? houseNumber;
  String? city;
  String? state;
  String? zipCode;

  Address({this.streetAddress, this.houseNumber, this.city, this.state, this.zipCode});

  Address.fromJson(Map<String, dynamic> json) {
    streetAddress = json['street_address'];
    houseNumber = json['house_number'];
    city = json['city'];
    state = json['state'];
    zipCode = json['zip_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['street_address'] = this.streetAddress;
    data['house_number'] = this.houseNumber;
    data['city'] = this.city;
    data['state'] = this.state;
    data['zip_code'] = this.zipCode;
    return data;
  }
}
