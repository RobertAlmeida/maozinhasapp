import 'package:flutter/material.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';

class PointBadge extends StatelessWidget {
  final int points;
  final bool isLarge;

  const PointBadge({
    super.key,
    required this.points,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isLarge ? 12 : 8,
        vertical: isLarge ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: AppColors.accentYellow,
        borderRadius: BorderRadius.circular(isLarge ? 16 : 12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star,
            color: AppColors.white,
            size: isLarge ? 20 : 14,
          ),
          SizedBox(width: isLarge ? 6 : 4),
          Text(
            '$points',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: isLarge ? 16 : 12,
                ),
          ),
        ],
      ),
    );
  }
}
