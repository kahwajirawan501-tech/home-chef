class AddressForOrderModel {
  final String labelAs;
  final String? appartment;
  final double lat;
  final double lng;

  AddressForOrderModel({
    required this.labelAs,
    required this.appartment,
    required this.lat,
    required this.lng,
  });

  factory AddressForOrderModel.fromJson(Map<String, dynamic> json) {
    return AddressForOrderModel(
      labelAs: json['labelAs'] ?? '',
      appartment: json['appartment'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }
}
