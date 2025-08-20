class EditProfileRequestModel {
  String? name;
  String? phone;
  Address? address;

  EditProfileRequestModel({this.name, this.phone, this.address});

  EditProfileRequestModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    phone = json['phone'];
    address = json['address'] != null ? new Address.fromJson(json['address']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['phone'] = this.phone;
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
