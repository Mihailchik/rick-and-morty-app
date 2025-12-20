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
            theme: ThemeData(
              brightness: Brightness.light,
              primarySwatch: Colors.grey,
              scaffoldBackgroundColor:
                  const Color(0xFFF5F5F7), // Фон страниц (светло-серый)

              fontFamily: 'SF Pro',

              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFFF5F5F7), // Такой же как фон!
                surfaceTintColor:
                    Colors.transparent, // Убираем оттенок Material 3
                elevation: 0,
                centerTitle: true,
                titleTextStyle: TextStyle(
                  color: Color(0xFF595959),
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.40,
                ),
                iconTheme: IconThemeData(color: Color(0xFF595959)),
              ),

              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                backgroundColor: Color(0xFFF5F5F7), // Такой же как фон!
                elevation: 0, // Плоский, без тени (как в iOS настройках)
                selectedItemColor: Color(0xFF595959),
                unselectedItemColor: Color(0xFFB2B2B2),
                selectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.40,
                  fontSize: 12,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.40,
                  fontSize: 12,
                ),
                type: BottomNavigationBarType.fixed,
              ),
            ),

            // --- DARK THEME ---
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primarySwatch: Colors.grey,
              scaffoldBackgroundColor: const Color(0xFF121212), // Фон темный

              fontFamily: 'SF Pro',

              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF121212), // Совпадает с фоном
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.40,
                ),
                iconTheme: IconThemeData(color: Colors.white),
              ),

              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                backgroundColor: Color(0xFF121212), // Совпадает с фоном
                elevation: 0,
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.grey,
                selectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.40,
                  fontSize: 12,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.40,
                  fontSize: 12,
                ),
                type: BottomNavigationBarType.fixed,
              ),
            ),

            themeMode: themeProvider.themeMode,
            home: const MainScreen(),
          );
        },
      ),
    );
  }
}
