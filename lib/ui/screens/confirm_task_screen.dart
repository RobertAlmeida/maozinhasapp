import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:maozinhas_app/ui/widgets/maozinhas_button.dart';
import 'package:provider/provider.dart';

class ConfirmTaskScreen extends StatefulWidget {
  final Task task;

  const ConfirmTaskScreen({super.key, required this.task});

  @override
  State<ConfirmTaskScreen> createState() => _ConfirmTaskScreenState();
}

class _ConfirmTaskScreenState extends State<ConfirmTaskScreen> {
  bool _isCompleted = false;

  void _completeTask() async {
    final controller = Provider.of<AppController>(context, listen: false);
    await controller.completeTask(widget.task);

    setState(() {
      _isCompleted = true;
    });

    // Navigate back after a short delay to show the animation
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.pop();
    }
  }

  void _backout() async {
    Provider.of<AppController>(context, listen: false);
    context.go('/kid-home');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirmar Tarefa'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PageTransitionSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (
                  Widget child,
                  Animation<double> animation,
                  Animation<double> secondaryAnimation,
                ) {
                  return SharedAxisTransition(
                    animation: animation,
                    secondaryAnimation: secondaryAnimation,
                    transitionType: SharedAxisTransitionType.scaled,
                    child: child,
                  );
                },
                child: _isCompleted
                    ? KeyedSubtree(
                        key: const ValueKey('completed'),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.celebration,
                              color: AppColors.accentYellow,
                              size: 150,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Parabéns! Você ganhou ${widget.task.points} pontos!',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: AppColors.secondaryGreen,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )
                    : KeyedSubtree(
                        key: const ValueKey('confirm'),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.help_outline,
                              color: AppColors.primaryBlue,
                              size: 100,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Você concluiu a tarefa "${widget.task.name}"?',
                              style: theme.textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 40),
                            MaozinhasButton(
                              text: 'Sim, eu concluí!',
                              onPressed: _completeTask,
                              color: AppColors.secondaryGreen,
                            ),
                            const SizedBox(height: 20),
                            MaozinhasButton(
                              text: 'Ainda não',
                              onPressed: () => context.go('/kid-home'),
                              color: AppColors.textDarkGray.withOpacity(0.5),
                            ),
                            const SizedBox(height: 20),

                          ],
                        ),
                      ),
              ),
              const SizedBox(height: 40),
              KeyedSubtree(
                key: const ValueKey('confirm'),
                child: Column(
                  children: [
                    MaozinhasButton(
                      text: 'Voltar',
                      onPressed: _backout,
                      color: const Color.fromARGB(255, 95, 173, 247),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
