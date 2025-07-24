class DepositReceivers {
  String? fullName;
  String? method;
  String?contactNumber;
  String? sId;

  DepositReceivers({this.fullName, this.method, this.sId,this.contactNumber});

  DepositReceivers.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
    method = json['method'];
    sId = json['_id'];
    contactNumber=json['contactNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fullName'] = this.fullName;
    data['method'] = this.method;
    data['_id'] = this.sId;
    return data;
  }
}