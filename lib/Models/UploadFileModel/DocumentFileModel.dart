import 'dart:io';

class DocumentFileModel {
  int? id;
  int? isApproved;
  File? file;
  String? message;

  DocumentFileModel({this.id, this.isApproved, this.file, this.message});

  DocumentFileModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isApproved = json['is_approved'];
    file = json['file'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['is_approved'] = this.isApproved;
    data['file'] = this.file;
    data['message'] = this.message;
    return data;
  }
}
