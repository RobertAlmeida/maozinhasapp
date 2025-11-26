class AppConstants {
  static const String appName = 'Mãozinhas';
  static const String parentProfile = 'parent';
  static const String childProfile = 'child';
  
  // Hive Box Names
  static const String userBox = 'userBox';
  static const String taskBox = 'taskBox';
  static const String rewardBox = 'rewardBox';
  static const String childBox = 'childBox';
}

class TaskCategory {
  static const String hygiene = 'Higiene';
  static const String study = 'Estudo';
  static const String house = 'Casa';
  static const String emotional = 'Emocional';
  static const String food = 'Alimentação';

  static const List<String> all = [
    hygiene,
    study,
    house,
    emotional,
    food,
  ];
}
