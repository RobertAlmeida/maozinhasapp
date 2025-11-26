import 'package:flutter/material.dart';
import 'package:maozinhas_app/app_router.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/ui/theme/app_theme.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppController(),
      child: const MaozinhasApp(),
    ),
  );
}

class MaozinhasApp extends StatelessWidget {
  const MaozinhasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Mãozinhas',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark, // For MVP, default to light mode
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      
    );
  }
}
