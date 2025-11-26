import 'package:flutter/material.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:provider/provider.dart';

class ProgressDashboardScreen extends StatelessWidget {
  const ProgressDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer<AppController>(
      builder: (context, controller, child) {
        final childProfile = controller.currentChild;
        final tasks = controller.tasks;
        final rewards = controller.rewards;

        if (childProfile == null) {
          return const Center(child: Text('Carregando dados...'));
        }

        final totalTasks = tasks.length;
        final completedTasks = tasks.where((t) => t.isCompleted).length;
        final tasksDonePercentage = totalTasks > 0 ? (completedTasks / totalTasks) : 0.0;

        // Mock data for charts
        final pointsPerWeek = [100, 150, 120, childProfile.points]; // Last 4 weeks
        const rewardsRedeemed = 2; // Mock value

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Progresso de ${childProfile.name}',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              // Current Points Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: AppColors.accentYellow, size: 40),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Pontuação Atual', style: theme.textTheme.titleMedium),
                          Text(
                            '${childProfile.points}',
                            style: theme.textTheme.headlineLarge?.copyWith(
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Tasks Done Progress
              Text('Tarefas Concluídas', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: tasksDonePercentage,
                backgroundColor: AppColors.textDarkGray.withOpacity(0.1),
                color: AppColors.secondaryGreen,
                minHeight: 10,
              ),
              const SizedBox(height: 5),
              Text(
                '$completedTasks de $totalTasks tarefas concluídas (${(tasksDonePercentage * 100).toStringAsFixed(0)}%)',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 30),
              // Points per Week Chart (Mock)
              Text('Pontos por Semana', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              Container(
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: pointsPerWeek.asMap().entries.map((entry) {
                    final index = entry.key;
                    final points = entry.value;
                    final maxPoints = pointsPerWeek.reduce((a, b) => a > b ? a : b);
                    final heightFactor = points / maxPoints;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(points.toString(), style: theme.textTheme.bodySmall),
                        const SizedBox(height: 4),
                        Container(
                          width: 30,
                          height: 50 * heightFactor,
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text('Semana ${index + 1}', style: theme.textTheme.bodySmall),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 30),
              // Rewards Redeemed (Mock)
              Text('Recompensas Trocadas', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.redeem, color: AppColors.secondaryGreen),
                  title: const Text('Total de Recompensas Trocadas (Mock)'),
                  trailing: Text('$rewardsRedeemed', style: theme.textTheme.headlineSmall),
                ),
              ),
              const SizedBox(height: 30),
              // Positive Feedback
              Card(
                color: AppColors.secondaryGreen.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      const Icon(Icons.thumb_up, color: AppColors.secondaryGreen, size: 30),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          'Ótimo trabalho! O esforço de ${childProfile.name} está dando resultados!',
                          style: theme.textTheme.titleMedium?.copyWith(color: AppColors.secondaryGreen),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
