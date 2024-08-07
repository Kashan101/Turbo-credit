class UploadFileResponseModel {
  String? filename;

  UploadFileResponseModel({this.filename});

  UploadFileResponseModel.fromJson(Map<String, dynamic> json) {
    filename = json['filename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['filename'] = this.filename;
    return data;
  }
}
