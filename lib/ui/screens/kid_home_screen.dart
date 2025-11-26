import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:maozinhas_app/ui/widgets/task_card.dart';
import 'package:maozinhas_app/ui/widgets/app_utils.dart';

class KidHomeScreen extends StatelessWidget {
  const KidHomeScreen({super.key});

  void _confirmTask(BuildContext context, Task task) {
    context.go('/kid-confirm-task', extra: task);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppController>(
      builder: (context, controller, child) {
        final childProfile = controller.currentChild;
        final tasks = controller.todayTasks;

        if (childProfile == null) {
          return const Center(child: Text('Erro: Perfil da criança não encontrado.'));
        }

        final completedTasks = tasks.where((t) => t.isCompleted).length;
        final totalTasks = tasks.length;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text('Olá, ${childProfile.name}!'),
            actions: [
              IconButton(
                icon: const Icon(Icons.card_giftcard, color: AppColors.secondaryGreen),
                onPressed: () => context.go('/kid-rewards'),
              ),
              IconButton(
                icon: const Icon(Icons.settings, color: AppColors.primaryBlue),
                onPressed: () => context.go('/parent-auth'), // Mocked way to switch to parent view
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sua Pontuação:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${childProfile.points} Pontos',
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                color: AppColors.accentYellow,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ],
                    ),
                    AppUtils.mascote(
                      Color(int.parse(childProfile.avatarColor)),
                      size: 60,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Tarefas de Hoje ($completedTasks/$totalTasks)',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              Expanded(
                child: tasks.isEmpty
                    ? Center(
                        child: Text(
                          'Nenhuma tarefa para hoje. Peça para o responsável cadastrar!',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(16.0),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16.0,
                          mainAxisSpacing: 16.0,
                          childAspectRatio: 0.8,
                        ),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return KidTaskCard(
                            task: task,
                            onTap: () => _confirmTask(context, task),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
