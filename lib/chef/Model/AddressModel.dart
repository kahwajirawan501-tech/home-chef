class Address {
  final String labelAs;
  final String? appartment;
  final double lat;
  final double lng;

  Address({
    required this.labelAs,
    required this.appartment,
    required this.lat,
    required this.lng,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      labelAs: json['labelAs'] ?? '',
      appartment: json['appartment'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }
}
