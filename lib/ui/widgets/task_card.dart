// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:maozinhas_app/ui/widgets/point_badge.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final bool isParentView;

  const TaskCard({
    super.key,
    required this.task,
    this.onEdit,
    this.onDelete,
    this.onTap,
    this.isParentView = false,
  });

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Higiene':
        return Icons.clean_hands;
      case 'Estudo':
        return Icons.book;
      case 'Casa':
        return Icons.home;
      case 'Emocional':
        return Icons.self_improvement;
      case 'Alimentação':
        return Icons.restaurant;
      default:
        return Icons.task;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color =
        task.isCompleted ? AppColors.secondaryGreen : AppColors.primaryBlue;

    return Card(
      color: task.isCompleted
          ? AppColors.secondaryGreen.withOpacity(0.1)
          : theme.cardTheme.color,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getIconForCategory(task.category),
                  color: color,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              // Task Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: task.isCompleted
                            ? theme.textTheme.bodyMedium?.color
                                ?.withOpacity(0.6)
                            : theme.textTheme.titleMedium?.color,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (isParentView)
                      Text(
                        task.recurrence == 'daily' ? 'Diária' : 'Semanal',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.textTheme.bodySmall?.color
                              ?.withOpacity(0.7),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Points and Status
              Row(
                children: [
                  PointBadge(points: task.points),
                  if (task.isCompleted)
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Icon(Icons.check_circle,
                          color: AppColors.secondaryGreen, size: 24),
                    ),
                  if (isParentView)
                    PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit' && onEdit != null) onEdit!();
                        if (value == 'delete' && onDelete != null) onDelete!();
                      },
                      itemBuilder: (BuildContext context) =>
                          <PopupMenuEntry<String>>[
                        const PopupMenuItem<String>(
                          value: 'edit',
                          child: Text('Editar'),
                        ),
                        const PopupMenuItem<String>(
                          value: 'delete',
                          child: Text('Apagar'),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KidTaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;

  const KidTaskCard({
    super.key,
    required this.task,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color =
        task.isCompleted ? AppColors.secondaryGreen : AppColors.primaryBlue;

    return Card(
      color: task.isCompleted
          ? AppColors.secondaryGreen.withOpacity(0.1)
          : theme.cardTheme.color,
      child: InkWell(
        onTap: task.isCompleted ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon
              Icon(
                _getIconForCategory(task.category),
                color: color,
                size: 60,
              ),
              const SizedBox(height: 10),
              // Task Name
              Text(
                task.name,
                style: theme.textTheme.headlineSmall?.copyWith(
                  decoration:
                      task.isCompleted ? TextDecoration.lineThrough : null,
                  color: task.isCompleted
                      ? theme.textTheme.headlineSmall?.color?.withOpacity(0.6)
                      : theme.textTheme.headlineSmall?.color,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              // Points and Status
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PointBadge(points: task.points, isLarge: true),
                  if (task.isCompleted)
                    const Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Icon(Icons.star,
                          color: AppColors.accentYellow, size: 30),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Higiene':
        return Icons.clean_hands;
      case 'Estudo':
        return Icons.book;
      case 'Casa':
        return Icons.home;
      case 'Emocional':
        return Icons.self_improvement;
      case 'Alimentação':
        return Icons.restaurant;
      default:
        return Icons.task;
    }
  }
}
