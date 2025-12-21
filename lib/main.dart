import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/core_theme.dart';
import 'data/local/database_helper.dart';
import 'data/remote/api_service.dart';
import 'data/repositories/character_repository_impl.dart';
import 'domain/repositories/character_repository.dart';
import 'presentation/providers/character_provider.dart';
import 'presentation/providers/favorites_provider.dart';
import 'presentation/providers/theme_provider.dart';
import 'presentation/screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final apiService = ApiService();
  final dbHelper = DatabaseHelper.instance;
  final repository = CharacterRepositoryImpl(
    apiService: apiService,
    dbHelper: dbHelper,
  );

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final CharacterRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharacterProvider(repository)),
        ChangeNotifierProvider(create: (_) => FavoritesProvider(repository)),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Rick and Morty',
            debugShowCheckedModeBanner: false,

            // --- LIGHT THEME ---
            theme: AppTheme.lightTheme,

            // --- DARK THEME ---
            darkTheme: AppTheme.darkTheme,

            themeMode: themeProvider.themeMode,
            home: const MainScreen(),
          );
        },
      ),
    );
  }
}
