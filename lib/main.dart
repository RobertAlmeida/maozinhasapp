import 'package:flutter/material.dart';
import 'package:maozinhas/app_router.dart';
import 'package:maozinhas/controllers/app_controller.dart';
import 'package:maozinhas/ui/theme/app_theme.dart';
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
      themeMode: ThemeMode.dark, // usando o dark como default ??
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
