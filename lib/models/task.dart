import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 1)
class Task extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String category; // Icon: hygiene, study, house, emotional, food

  @HiveField(3)
  String description;

  @HiveField(4)
  int points;

  @HiveField(5)
  String recurrence; // daily / weekly

  @HiveField(6)
  bool isCompleted;

  @HiveField(7)
  DateTime? lastCompletedDate;

  Task({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.points,
    required this.recurrence,
    this.isCompleted = false,
    this.lastCompletedDate,
  });

  // Helper to check if a daily task needs to be reset
  bool get shouldResetDaily {
    if (recurrence == 'daily' && lastCompletedDate != null) {
      final now = DateTime.now();
      return lastCompletedDate!.day != now.day ||
          lastCompletedDate!.month != now.month ||
          lastCompletedDate!.year != now.year;
    }
    return false;
  }
}
