import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'utils/theme_provider.dart';
import 'utils/settings_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider(),
        ),
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => SettingsProvider(),
        ),
      ],
      child: const RecipeApp(),
    ),
  );
}