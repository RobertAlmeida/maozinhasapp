import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/ui/widgets/task_card.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  void _editTask(BuildContext context, Task task) {
    context.go('/parent-home/create-task', extra: task);
  }

  void _deleteTask(BuildContext context, Task task) {
    final controller = Provider.of<AppController>(context, listen: false);
    controller.deleteTask(task);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppController>(
      builder: (context, controller, child) {
        final tasks = controller.tasks;

        if (tasks.isEmpty) {
          return Center(
            child: Text(
              'Nenhuma tarefa cadastrada.',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return TaskCard(
              task: task,
              isParentView: true,
              onEdit: () => _editTask(context, task),
              onDelete: () => _deleteTask(context, task),
            );
          },
        );
      },
    );
  }
}
