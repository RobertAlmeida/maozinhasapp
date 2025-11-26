import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:maozinhas_app/ui/widgets/reward_card.dart';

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
        backgroundColor: success ? AppColors.secondaryGreen : AppColors.errorRed,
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

          if (rewards.isEmpty) {
            return Center(
              child: Text(
                'Nenhuma recompensa cadastrada.',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Seus Pontos: $currentPoints',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.accentYellow,
                      ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
              ),
            ],
          );
        },
      ),
    );
  }
}
