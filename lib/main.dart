import 'package:flutter/material.dart';
import 'screens/app_shell.dart';
import 'services/tmdb_service.dart';
import 'theme/cinevault_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CineVaultThemeController.instance.load();
  await TmdbService.loadSavedKey();
  runApp(const CineVaultApp());
}

class CineVaultApp extends StatelessWidget {
  const CineVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: CineVaultThemeController.instance,
      builder: (context, _) {
        final palette = CineVaultThemeController.instance.selected;
        return MaterialApp(
          title: 'CineVault',
          debugShowCheckedModeBanner: false,
          theme: palette.toTheme(),
          home: const AppShell(),
        );
      },
    );
  }
}
