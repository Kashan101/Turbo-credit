class AddBankCardResponseModel {
  int? statusCode;
  String? message;
  Data? data;

  AddBankCardResponseModel({this.statusCode, this.message, this.data});

  AddBankCardResponseModel.fromJson(Map<String, dynamic> json) {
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
  int? cardBalance;
  int? cardStatus;
  int? id;
  int? userId;
  String? cardTitle;
  String? cardNumber;
  String? cardExpiry;
  int? cardCvc;
  Null? cardPin;
  Null? cardBankType;
  Null? cardBank;

  Data(
      {this.createdAt,
      this.updatedAt,
      this.cardBalance,
      this.cardStatus,
      this.id,
      this.userId,
      this.cardTitle,
      this.cardNumber,
      this.cardExpiry,
      this.cardCvc,
      this.cardPin,
      this.cardBankType,
      this.cardBank});

  Data.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cardBalance = json['card_balance'];
    cardStatus = json['card_status'];
    id = json['id'];
    userId = json['user_id'];
    cardTitle = json['card_title'];
    cardNumber = json['card_number'];
    cardExpiry = json['card_expiry'];
    cardCvc = json['card_cvc'];
    cardPin = json['card_pin'];
    cardBankType = json['card_bank_type'];
    cardBank = json['card_bank'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['card_balance'] = this.cardBalance;
    data['card_status'] = this.cardStatus;
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['card_title'] = this.cardTitle;
    data['card_number'] = this.cardNumber;
    data['card_expiry'] = this.cardExpiry;
    data['card_cvc'] = this.cardCvc;
    data['card_pin'] = this.cardPin;
    data['card_bank_type'] = this.cardBankType;
    data['card_bank'] = this.cardBank;
    return data;
  }
}
