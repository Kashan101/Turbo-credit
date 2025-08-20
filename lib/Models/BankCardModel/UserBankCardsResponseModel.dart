class UserBankCardsResponseModel {
  int? statusCode;
  String? message;
  List<CardData>? data;

  UserBankCardsResponseModel({this.statusCode, this.message, this.data});

  UserBankCardsResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CardData>[];
      json['data'].forEach((v) {
        data!.add(new CardData.fromJson(v));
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

class CardData {
  int? id;
  int? userId;
  double? cardBalance;
  String? cardTitle;
  String? cardNumber;
  int? cardPin;
  int? cardBankType;
  String? cardExpiry;
  int? cardCvc;
  String? cardBank;
  int? cardStatus;
  String? createdAt;
  String? updatedAt;

  CardData(
      {this.id,
      this.userId,
      this.cardBalance,
      this.cardTitle,
      this.cardNumber,
      this.cardPin,
      this.cardBankType,
      this.cardExpiry,
      this.cardCvc,
      this.cardBank,
      this.cardStatus,
      this.createdAt,
      this.updatedAt});

  CardData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    cardBalance = json['card_balance'];
    cardTitle = json['card_title'];
    cardNumber = json['card_number'];
    cardPin = json['card_pin'];
    cardBankType = json['card_bank_type'];
    cardExpiry = json['card_expiry'];
    cardCvc = json['card_cvc'];
    cardBank = json['card_bank'];
    cardStatus = json['card_status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['card_balance'] = this.cardBalance;
    data['card_title'] = this.cardTitle;
    data['card_number'] = this.cardNumber;
    data['card_pin'] = this.cardPin;
    data['card_bank_type'] = this.cardBankType;
    data['card_expiry'] = this.cardExpiry;
    data['card_cvc'] = this.cardCvc;
    data['card_bank'] = this.cardBank;
    data['card_status'] = this.cardStatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
