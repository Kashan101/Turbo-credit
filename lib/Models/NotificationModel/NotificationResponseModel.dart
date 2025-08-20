class NotificationResponseModel {
  int? statusCode;
  String? message;
  List<Data>? data;

  NotificationResponseModel({this.statusCode, this.message, this.data});

  NotificationResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  int? id;
  String? type;
  String? desc;
  List<Notifications>? notifications;

  Data({this.id, this.type, this.desc, this.notifications});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    desc = json['desc'];
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type'] = this.type;
    data['desc'] = this.desc;
    if (this.notifications != null) {
      data['notifications'] = this.notifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Notifications {
  int? id;
  int? typeId;
  String? title;
  String? body;
  String? createdAt;

  Notifications({this.id, this.typeId, this.title, this.body, this.createdAt});

  Notifications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeId = json['typeId'];
    title = json['title'];
    body = json['body'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['typeId'] = this.typeId;
    data['title'] = this.title;
    data['body'] = this.body;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
