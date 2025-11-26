import 'package:flutter/material.dart';
import 'package:maozinhas_app/controllers/mock_data.dart';
import 'package:maozinhas_app/models/child.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/services/local_data_service.dart';

class AppController extends ChangeNotifier {
  final LocalDataService _dataService = LocalDataService();

  Child? _currentChild;
  List<Task> _tasks = [];
  List<Reward> _rewards = [];

  Child? get currentChild => _currentChild;
  List<Task> get tasks => _tasks;
  List<Reward> get rewards => _rewards;

  bool get isInitialized => _currentChild != null;

  // --- Initialization and Mocking ---

  Future<void> initialize() async {
    await _dataService.init();
    await _loadData();
  }

  Future<void> _loadData() async {
    // Load child data
    final children = _dataService.getChildren();
    if (children.isEmpty) {
      // Use mock data if no child is found (simulating first-time setup)
      await _dataService.saveChild(mockChild);
      _currentChild = mockChild;
    } else {
      // For MVP, just use the first child found
      _currentChild = children.first;
    }

    // Load tasks and rewards
    _tasks = _dataService.getTasks();
    _rewards = _dataService.getRewards();

    if (_tasks.isEmpty) {
      for (var task in mockTasks) {
        await _dataService.saveTask(task);
      }
      _tasks = mockTasks;
    }

    if (_rewards.isEmpty) {
      for (var reward in mockRewards) {
        await _dataService.saveReward(reward);
      }
      _rewards = mockRewards;
    }

    _resetDailyTasks();
    notifyListeners();
  }

  void _resetDailyTasks() {
    bool changed = false;
    for (var task in _tasks) {
      if (task.shouldResetDaily) {
        task.isCompleted = false;
        task.lastCompletedDate = null;
        _dataService.saveTask(task);
        changed = true;
      }
    }
    if (changed) {
      _tasks = _dataService.getTasks();
    }
  }

  // --- Task Operations ---

  List<Task> get todayTasks {
    _resetDailyTasks(); // Ensure tasks are up-to-date before displaying
    return _tasks;
  }

  Future<void> saveTask(Task task) async {
    await _dataService.saveTask(task);
    _tasks = _dataService.getTasks();
    notifyListeners();
  }

  Future<void> deleteTask(Task task) async {
    await _dataService.deleteTask(task);
    _tasks = _dataService.getTasks();
    notifyListeners();
  }

  Future<void> completeTask(Task task) async {
    if (_currentChild == null) return;

    task.isCompleted = true;
    task.lastCompletedDate = DateTime.now();
    await _dataService.saveTask(task);

    _currentChild!.points += task.points;
    await _dataService.saveChild(_currentChild!);

    _tasks = _dataService.getTasks();
    notifyListeners();
  }

  // --- Reward Operations ---

  Future<void> saveReward(Reward reward) async {
    await _dataService.saveReward(reward);
    _rewards = _dataService.getRewards();
    notifyListeners();
  }

  Future<void> deleteReward(Reward reward) async {
    await _dataService.deleteReward(reward);
    _rewards = _dataService.getRewards();
    notifyListeners();
  }

  Future<bool> redeemReward(Reward reward) async {
    if (_currentChild == null || _currentChild!.points < reward.cost) {
      return false;
    }

    _currentChild!.points -= reward.cost;
    await _dataService.saveChild(_currentChild!);

    notifyListeners();
    return true;
  }

  // --- Child/Parent Operations (Mocked) ---

  // Mocked login/child selection for MVP
  Future<void> selectChild(Child child) async {
    _currentChild = child;
    _tasks = _dataService.getTasks();
    _rewards = _dataService.getRewards();
    _resetDailyTasks();
    notifyListeners();
  }


  Future<void> saveChild(Child child) async {
    await _dataService.saveChild(child);
    // No need to update _currentChild here, as it's handled by selectChild in the calling screen
    notifyListeners();
  }

  Future<void> updateChildProfile(String name, int age, String avatarColor) async {
    if (_currentChild == null) return;
    _currentChild!.name = name;
    _currentChild!.age = age;
    _currentChild!.avatarColor = avatarColor;
    await _dataService.saveChild(_currentChild!);
    notifyListeners();
  }
}
