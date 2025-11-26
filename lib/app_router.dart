import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/ui/screens/splash_screen.dart';
import 'package:maozinhas_app/ui/screens/parent_auth_screen.dart';
import 'package:maozinhas_app/ui/screens/child_registration_screen.dart';
import 'package:maozinhas_app/ui/screens/parent_home_screen.dart';
import 'package:maozinhas_app/ui/screens/create_task_screen.dart';
import 'package:maozinhas_app/ui/screens/create_reward_screen.dart';
import 'package:maozinhas_app/ui/screens/kid_home_screen.dart';
import 'package:maozinhas_app/ui/screens/confirm_task_screen.dart';
import 'package:maozinhas_app/ui/screens/kid_rewards_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: '/parent-auth',
      builder: (BuildContext context, GoRouterState state) {
        return const ParentAuthScreen();
      },
    ),
    GoRoute(
      path: '/child-registration',
      builder: (BuildContext context, GoRouterState state) {
        return const ChildRegistrationScreen();
      },
    ),
    GoRoute(
      path: '/parent-home',
      builder: (BuildContext context, GoRouterState state) {
        return const ParentHomeScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'create-task',
          builder: (BuildContext context, GoRouterState state) {
            final task = state.extra as Task?;
            return CreateTaskScreen(taskToEdit: task);
          },
        ),
        GoRoute(
          path: 'create-reward',
          builder: (BuildContext context, GoRouterState state) {
            final reward = state.extra as Reward?;
            return CreateRewardScreen(rewardToEdit: reward);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/kid-home',
      builder: (BuildContext context, GoRouterState state) {
        return const KidHomeScreen();
      },
    ),
    GoRoute(
      path: '/kid-confirm-task',
      builder: (BuildContext context, GoRouterState state) {
        final task = state.extra as Task;
        return ConfirmTaskScreen(task: task);
      },
    ),
    GoRoute(
      path: '/kid-rewards',
      builder: (BuildContext context, GoRouterState state) {
        return const KidRewardsScreen();
      },
    ),
  ],
);
