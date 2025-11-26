import 'package:flutter/material.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    final controller = Provider.of<AppController>(context, listen: false);
    await controller.initialize();

    // Simulate a minimum splash screen duration
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Navigation logic:
    // If a child is registered, go to Kid Home. Otherwise, go to Parent Auth.
    if (controller.currentChild != null) {
      context.go('/kid-home');
    } else {
      context.go('/parent-auth');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1500),
              builder: (context, opacity, child) {
                return Opacity(
                  opacity: opacity,
                  child: Text(
                    'Mãozinhas',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: AppColors.primaryBlue,
                          fontSize: 48,
                        ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
            ),
          ],
        ),
      ),
    );
  }
}
