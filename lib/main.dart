import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/local/database_helper.dart';
import 'data/remote/api_service.dart';
import 'data/repositories/character_repository.dart';
import 'presentation/providers/character_provider.dart';
import 'presentation/providers/favorites_provider.dart';
import 'presentation/providers/theme_provider.dart';
import 'presentation/screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final apiService = ApiService();
  final dbHelper = DatabaseHelper.instance;
  final repository = CharacterRepository(
    apiService: apiService,
    dbHelper: dbHelper,
  );

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final CharacterRepository repository;

  const MyApp({Key? key, required this.repository}) : super(key: key);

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

            // Светлая тема
            theme: ThemeData(
              primarySwatch: Colors.green,
              brightness: Brightness.light,
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 1,
              ),
              scaffoldBackgroundColor: Colors.grey[100],
            ),

            // Темная тема
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primarySwatch: Colors.green,
              scaffoldBackgroundColor: const Color(0xFF121212),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF1F1F1F),
                elevation: 0,
              ),
              cardColor: const Color(0xFF1E1E1E),
            ),

            themeMode: themeProvider.themeMode,
            home: const MainScreen(),
          );
        },
      ),
    );
  }
}
