import 'package:hive_flutter/hive_flutter.dart';
import 'package:maozinhas_app/models/child.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/app_constants.dart';

class LocalDataService {
  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ChildAdapter());
    Hive.registerAdapter(TaskAdapter());
    Hive.registerAdapter(RewardAdapter());

    await Hive.openBox<Child>(AppConstants.childBox);
    await Hive.openBox<Task>(AppConstants.taskBox);
    await Hive.openBox<Reward>(AppConstants.rewardBox);
  }

  // --- Child Operations ---
  Box<Child> get childBox => Hive.box<Child>(AppConstants.childBox);

  List<Child> getChildren() => childBox.values.toList();

  Future<void> saveChild(Child child) async {
    if (child.id.isEmpty) {
      child.id = DateTime.now().millisecondsSinceEpoch.toString();
    }
    await childBox.put(child.id, child);
  }

  // --- Task Operations ---
  Box<Task> get taskBox => Hive.box<Task>(AppConstants.taskBox);

  List<Task> getTasks() => taskBox.values.toList();

  Future<void> saveTask(Task task) async {
    if (task.id.isEmpty) {
      task.id = DateTime.now().millisecondsSinceEpoch.toString();
    }
    await taskBox.put(task.id, task);
  }

  Future<void> deleteTask(Task task) async {
    await task.delete();
  }

  // --- Reward Operations ---
  Box<Reward> get rewardBox => Hive.box<Reward>(AppConstants.rewardBox);

  List<Reward> getRewards() => rewardBox.values.toList();

  Future<void> saveReward(Reward reward) async {
    if (reward.id.isEmpty) {
      reward.id = DateTime.now().millisecondsSinceEpoch.toString();
    }
    await rewardBox.put(reward.id, reward);
  }

  Future<void> deleteReward(Reward reward) async {
    await reward.delete();
  }
}
