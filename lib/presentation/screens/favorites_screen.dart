import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/character_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/character_card.dart';
import '../../core/theme/core_theme.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FavoritesProvider>().loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return IconButton(
                onPressed: () {
                  final isDark = themeProvider.themeMode == ThemeMode.dark;
                  themeProvider.toggleTheme(!isDark);
                },
                icon: Icon(themeProvider.themeMode == ThemeMode.dark
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded),
              );
            },
          ),
          Consumer<FavoritesProvider>(
            builder: (context, provider, _) {
              return PopupMenuButton<SortOption>(
                icon: const Icon(Icons.sort_rounded),
                color: Theme.of(context).cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimens.radiusM),
                ),
                onSelected: (option) {
                  provider.setSortOption(option);
                },
                itemBuilder: (context) {
                  final isDark =
                      Theme.of(context).brightness == Brightness.dark;
                  return [
                    PopupMenuItem(
                      value: SortOption.name,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Name',
                              style: AppTextStyles.body.copyWith(
                                color: provider.currentSort == SortOption.name
                                    ? (isDark
                                        ? AppColors.textDark
                                        : AppColors.textLight) // Active
                                    : AppColors.textGrey, // Inactive
                                fontWeight:
                                    provider.currentSort == SortOption.name
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                              ),
                            ),
                          ),
                          if (provider.currentSort == SortOption.name)
                            Icon(
                              Icons.check_rounded,
                              color: isDark
                                  ? AppColors.textDark
                                  : AppColors.textLight,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: SortOption.status,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Status',
                              style: AppTextStyles.body.copyWith(
                                color: provider.currentSort == SortOption.status
                                    ? (isDark
                                        ? AppColors.textDark
                                        : AppColors.textLight)
                                    : AppColors.textGrey,
                                fontWeight:
                                    provider.currentSort == SortOption.status
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                              ),
                            ),
                          ),
                          if (provider.currentSort == SortOption.status)
                            Icon(
                              Icons.check_rounded,
                              color: isDark
                                  ? AppColors.textDark
                                  : AppColors.textLight,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  ];
                },
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, provider, child) {
          if (provider.favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_border_rounded,
                      size: 64, color: AppColors.textGrey),
                  const SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: AppTextStyles.title.copyWith(
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.of(context).size.width > 900
                  ? 4
                  : (MediaQuery.of(context).size.width > 600 ? 3 : 2),
              childAspectRatio: 0.58,
              crossAxisSpacing: AppDimens.gridSpacing,
              mainAxisSpacing: AppDimens.gridAxisSpacing,
            ),
            itemCount: provider.favorites.length,
            itemBuilder: (context, index) {
              final character = provider.favorites[index];
              return CharacterCard(
                character: character,
                onFavoriteToggle: () {
                  provider.removeFavorite(character);
                  context
                      .read<CharacterProvider>()
                      .setFavoriteLocally(character.id, false);
                },
              );
            },
          );
        },
      ),
    );
  }
}
