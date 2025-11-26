import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/ui/widgets/reward_card.dart';

class RewardListScreen extends StatelessWidget {
  const RewardListScreen({super.key});

  void _editReward(BuildContext context, Reward reward) {
    context.go('/parent-home/create-reward', extra: reward);
  }

  void _deleteReward(BuildContext context, Reward reward) {
    final controller = Provider.of<AppController>(context, listen: false);
    controller.deleteReward(reward);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppController>(
      builder: (context, controller, child) {
        final rewards = controller.rewards;

        if (rewards.isEmpty) {
          return Center(
            child: Text(
              'Nenhuma recompensa cadastrada.',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: rewards.length,
          itemBuilder: (context, index) {
            final reward = rewards[index];
            return RewardCard(
              reward: reward,
              isParentView: true,
              onEdit: () => _editReward(context, reward),
              onDelete: () => _deleteReward(context, reward),
            );
          },
        );
      },
    );
  }
}
