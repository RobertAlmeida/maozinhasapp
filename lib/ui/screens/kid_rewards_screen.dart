import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maozinhas/controllers/app_controller.dart';
import 'package:maozinhas/models/reward.dart';
import 'package:maozinhas/ui/theme/app_colors.dart';
import 'package:maozinhas/ui/widgets/reward_card.dart';
import 'package:provider/provider.dart';

class KidRewardsScreen extends StatelessWidget {
  const KidRewardsScreen({super.key});

  void _redeemReward(BuildContext context, Reward reward) async {
    final controller = Provider.of<AppController>(context, listen: false);
    final success = await controller.redeemReward(reward);

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Recompensa resgatada! ${reward.cost} pontos foram descontados.'
              : 'Pontos insuficientes para resgatar esta recompensa.',
        ),
        backgroundColor:
            success ? AppColors.secondaryGreen : AppColors.errorRed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trocar Recompensas'),
      ),
      body: Consumer<AppController>(
        builder: (context, controller, child) {
          final rewards = controller.rewards;
          final currentPoints = controller.currentChild?.points ?? 0;

          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Título de pontos
                        Text(
                          'Seus Pontos: $currentPoints',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(color: AppColors.accentYellow),
                        ),

                        const SizedBox(height: 16),

                        /// Lista de recompensas responsiva
                        if (rewards.isEmpty)
                          Center(
                            child: Text(
                              'Nenhuma recompensa cadastrada.',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          )
                        else
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: rewards.length,
                            itemBuilder: (context, index) {
                              final reward = rewards[index];
                              return RewardCard(
                                reward: reward,
                                canRedeem: currentPoints >= reward.cost,
                                onRedeem: () => _redeemReward(context, reward),
                              );
                            },
                          ),

                        const SizedBox(height: 24),

                        /// Botão de Voltar fixado no fim
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              foregroundColor: AppColors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 15),
                              elevation: 4,
                            ),
                            onPressed: () {
                              context.go('/kid-home');
                            },
                            child: const Text('Voltar'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
