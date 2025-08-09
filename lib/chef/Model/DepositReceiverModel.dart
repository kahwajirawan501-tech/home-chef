class DepositReceiver {
  final String id;
  final String fullName;
  final String method;
  final String contactNumber;

  DepositReceiver({
    required this.id,
    required this.fullName,
    required this.method,
    required this.contactNumber,
  });

  factory DepositReceiver.fromJson(Map<String, dynamic> json) {
    return DepositReceiver(
      id: json['_id'] ?? '',
      fullName: json['fullName'] ?? '',
      method: json['method'] ?? '',
      contactNumber: json['contactNumber'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'method': method,
      'contactNumber': contactNumber,
    };
  }
}
