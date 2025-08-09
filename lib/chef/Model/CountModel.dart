class CountModel {
  final int count;

  CountModel({required this.count});

  factory CountModel.fromJson(Map<String, dynamic> json) {
    return CountModel(count: json['count'] ?? 0);
  }
}
