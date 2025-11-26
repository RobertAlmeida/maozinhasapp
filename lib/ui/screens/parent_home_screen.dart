import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maozinhas/ui/screens/progress_dashboard_screen.dart';
import 'package:maozinhas/ui/screens/reward_list_screen.dart';
import 'package:maozinhas/ui/screens/settings_screen.dart';
import 'package:maozinhas/ui/screens/task_list_screen.dart';
import 'package:maozinhas/ui/theme/app_colors.dart';

class ParentHomeScreen extends StatefulWidget {
  const ParentHomeScreen({super.key});

  @override
  State<ParentHomeScreen> createState() => _ParentHomeScreenState();
}

class _ParentHomeScreenState extends State<ParentHomeScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const ParentTasksScreen(),
    const ParentRewardsScreen(),
    const ParentProgressScreen(),
    const ParentSettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mãozinhas - Responsável'),
        automaticallyImplyLeading: true, // Hide back button on home screen
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                context.go('/kid-home');
              },
              tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
            );
          },
        ),
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'Tarefas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: 'Recompensas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Progresso',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Configurações',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textDarkGray.withOpacity(0.6),
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Theme.of(context).cardColor,
      ),
    );
  }
}

// Placeholder Screens for Parent Navigation
class ParentTasksScreen extends StatelessWidget {
  const ParentTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/parent-home/create-task'),
        label: const Text('Nova Tarefa'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.secondaryGreen,
      ),
      body: const TaskListScreen(),
    );
  }
}

class ParentRewardsScreen extends StatelessWidget {
  const ParentRewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/parent-home/create-reward'),
        label: const Text('Nova Recompensa'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.secondaryGreen,
      ),
      body: const RewardListScreen(),
    );
  }
}

class ParentProgressScreen extends StatelessWidget {
  const ParentProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProgressDashboardScreen();
  }
}

class ParentSettingsScreen extends StatelessWidget {
  const ParentSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsScreen();
  }
}
