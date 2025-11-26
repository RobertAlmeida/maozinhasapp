import 'package:flutter/material.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:maozinhas_app/ui/widgets/point_badge.dart';

class RewardCard extends StatelessWidget {
  final Reward reward;
  final VoidCallback? onRedeem;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final bool isParentView;
  final bool canRedeem;

  const RewardCard({
    super.key,
    required this.reward,
    this.onRedeem,
    this.onEdit,
    this.onDelete,
    this.isParentView = false,
    this.canRedeem = false,
  });

  IconData _getIconForReward(String iconName) {
    switch (iconName) {
      case 'gamepad':
        return Icons.gamepad;
      case 'movie':
        return Icons.movie;
      case 'restaurant':
        return Icons.restaurant;
      default:
        return Icons.card_giftcard;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.secondaryGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getIconForReward(reward.icon),
                color: AppColors.secondaryGreen,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            // Reward Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reward.name,
                    style: theme.textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  PointBadge(points: reward.cost),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Actions
            if (isParentView)
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit' && onEdit != null) onEdit!();
                  if (value == 'delete' && onDelete != null) onDelete!();
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  const PopupMenuItem<String>(
                    value: 'edit',
                    child: Text('Editar'),
                  ),
                  const PopupMenuItem<String>(
                    value: 'delete',
                    child: Text('Apagar'),
                  ),
                ],
              )
            else if (onRedeem != null)
              ElevatedButton(
                onPressed: canRedeem ? onRedeem : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondaryGreen,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                ),
                child: const Text('Trocar'),
              ),
          ],
        ),
      ),
    );
  }
}
