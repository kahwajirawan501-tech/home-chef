import 'package:hive/hive.dart';

part 'notification_model.g.dart'; // سنولد هذا الملف تلقائيًا

@HiveType(typeId: 0)
class NotificationModel extends HiveObject {
  @HiveField(0)
  late String title;

  @HiveField(1)
  late String body;

  @HiveField(2)
  late String role;

  @HiveField(3)
  late String timestamp;

  @HiveField(4)
  late Map<String, dynamic> data;

  NotificationModel({
    required this.title,
    required this.body,
    required this.role,
    required this.timestamp,
    required this.data,
  });
}
