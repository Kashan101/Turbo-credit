class PlaidLinkResponseModel {
  String? expiration;
  String? linkToken;
  String? requestId;

  PlaidLinkResponseModel({this.expiration, this.linkToken, this.requestId});

  PlaidLinkResponseModel.fromJson(Map<String, dynamic> json) {
    expiration = json['expiration'];
    linkToken = json['link_token'];
    requestId = json['request_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expiration'] = this.expiration;
    data['link_token'] = this.linkToken;
    data['request_id'] = this.requestId;
    return data;
  }
}
