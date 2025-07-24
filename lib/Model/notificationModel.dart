class NotificationModelS {
  String? sId;
  String? userId;
  String? orderId;
  String? title;
  String? body;
  bool? isRead;
  UserInfo? userInfo;
  String? createdAt;
  String? updatedAt;
  int? iV;

  NotificationModelS(
      {this.sId,
        this.userId,
        this.orderId,
        this.title,
        this.body,
        this.isRead,
        this.userInfo,
        this.createdAt,
        this.updatedAt,
        this.iV});

  NotificationModelS.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    orderId = json['orderId'];
    title = json['title'];
    body = json['body'];
    isRead = json['isRead'];
    userInfo = json['userInfo'] != null
        ? new UserInfo.fromJson(json['userInfo'])
        : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['userId'] = this.userId;
    data['orderId'] = this.orderId;
    data['title'] = this.title;
    data['body'] = this.body;
    data['isRead'] = this.isRead;
    if (this.userInfo != null) {
      data['userInfo'] = this.userInfo!.toJson();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class UserInfo {
  String? fullName;
  String? role;
  String? sId;

  UserInfo({this.fullName, this.role, this.sId});

  UserInfo.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
    role = json['role'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fullName'] = this.fullName;
    data['role'] = this.role;
    data['_id'] = this.sId;
    return data;
  }
}