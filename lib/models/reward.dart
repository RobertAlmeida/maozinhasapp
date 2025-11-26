import 'package:hive/hive.dart';

part 'reward.g.dart';

@HiveType(typeId: 2)
class Reward extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int cost;

  @HiveField(3)
  String icon; // Simple string for icon name

  Reward({
    required this.id,
    required this.name,
    required this.cost,
    required this.icon,
  });
}
