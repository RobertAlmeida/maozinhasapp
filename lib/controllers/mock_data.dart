import 'package:maozinhas_app/models/child.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/app_constants.dart';

// Mock data for initial state
final mockChild = Child(
  id: 'child_001',
  name: 'Leo',
  age: 6,
  avatarColor: '0xFF4BA3C7', // primaryBlue
  points: 150,
);

final mockTasks = [
  Task(
    id: 'task_001',
    name: 'Escovar os dentes',
    category: TaskCategory.hygiene,
    description: 'Escovar os dentes após acordar.',
    points: 10,
    recurrence: 'daily',
    isCompleted: false,
  ),
  Task(
    id: 'task_002',
    name: 'Arrumar a cama',
    category: TaskCategory.house,
    description: 'Deixar o quarto organizado.',
    points: 15,
    recurrence: 'daily',
    isCompleted: true,
    lastCompletedDate: DateTime.now(),
  ),
  Task(
    id: 'task_003',
    name: 'Ler um livro',
    category: TaskCategory.study,
    description: 'Ler por 15 minutos antes de dormir.',
    points: 20,
    recurrence: 'daily',
    isCompleted: false,
  ),
  Task(
    id: 'task_004',
    name: 'Ajudar a por a mesa',
    category: TaskCategory.house,
    description: 'Colocar pratos e talheres na mesa.',
    points: 10,
    recurrence: 'weekly',
    isCompleted: false,
  ),
];

final mockRewards = [
  Reward(
    id: 'reward_001',
    name: '30 minutos de vídeo game',
    cost: 50,
    icon: 'gamepad',
  ),
  Reward(
    id: 'reward_002',
    name: 'Noite do filme',
    cost: 100,
    icon: 'movie',
  ),
  Reward(
    id: 'reward_003',
    name: 'Escolher o jantar',
    cost: 75,
    icon: 'restaurant',
  ),
];
