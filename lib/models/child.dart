import 'package:hive/hive.dart';

part 'child.g.dart';

@HiveType(typeId: 0)
class Child extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int age;

  @HiveField(3)
  String avatarColor; // Simple string to represent the "colored hand" avatar

  @HiveField(4)
  int points;

  Child({
    required this.id,
    required this.name,
    required this.age,
    required this.avatarColor,
    this.points = 0,
  });
}
