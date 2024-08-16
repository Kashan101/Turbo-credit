class AddBankCardRequestModel {
  String? cardTitle;
  String? cardNumber;
  String? cardExpiry;
  int? cardCvc;

  AddBankCardRequestModel({this.cardTitle, this.cardNumber, this.cardExpiry, this.cardCvc});

  AddBankCardRequestModel.fromJson(Map<String, dynamic> json) {
    cardTitle = json['card_title'];
    cardNumber = json['card_number'];
    cardExpiry = json['card_expiry'];
    cardCvc = json['card_cvc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['card_title'] = this.cardTitle;
    data['card_number'] = this.cardNumber;
    data['card_expiry'] = this.cardExpiry;
    data['card_cvc'] = this.cardCvc;
    return data;
  }
}
