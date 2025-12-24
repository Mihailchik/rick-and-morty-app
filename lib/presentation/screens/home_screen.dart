import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/character_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/character_card.dart';
import '../widgets/skeleton_card.dart';
import '../../core/theme/core_theme.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CharacterProvider>().loadCharacters();
    });

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<CharacterProvider>().loadCharacters();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Rick and Morty'),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return IconButton(
                icon: Icon(
                  themeProvider.themeMode == ThemeMode.dark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                ),
                onPressed: () {
                  final isDark = themeProvider.themeMode == ThemeMode.dark;
                  themeProvider.toggleTheme(!isDark);
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<CharacterProvider>(
        builder: (context, provider, child) {
          if (provider.characters.isEmpty && provider.isLoading) {
            return GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 900
                    ? 4
                    : (MediaQuery.of(context).size.width > 600 ? 3 : 2),
                childAspectRatio: 0.62,
                crossAxisSpacing: AppDimens.gridSpacing,
                mainAxisSpacing: AppDimens.gridAxisSpacing,
              ),
              itemCount: 6,
              itemBuilder: (context, index) => const SkeletonCard(),
            );
          }

          if (provider.characters.isEmpty && provider.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppDimens.paddingXL),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppDimens.paddingL),
                      decoration: BoxDecoration(
                        color: AppColors.textGrey.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.wifi_off_rounded,
                          size: 48, color: AppColors.textGrey),
                    ),
                    const SizedBox(height: AppDimens.paddingL),
                    Text(
                      'Oops, something went wrong',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title.copyWith(
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: AppDimens.paddingS),
                    Text(
                      provider.error.toString().replaceFirst('Exception: ', ''),
                      textAlign: TextAlign.center,
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 14,
                        color: AppColors.textGrey,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: AppDimens.paddingXL),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? AppColors.cardLight
                                  : AppColors.cardDark,
                          foregroundColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? AppColors.textLight
                                  : AppColors.textDark,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppDimens.radiusM),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () => provider.loadCharacters(refresh: true),
                        child: const Text(
                          'Try Again',
                          style: AppTextStyles.button,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.loadCharacters(refresh: true),
            color: AppColors.textLight,
            child: GridView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 900
                    ? 4
                    : (MediaQuery.of(context).size.width > 600 ? 3 : 2),
                childAspectRatio: 0.58,
                crossAxisSpacing: 16,
                mainAxisSpacing: 20,
              ),
              itemCount:
                  provider.characters.length + (provider.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == provider.characters.length) {
                  return const Center(
                      child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator()));
                }

                final character = provider.characters[index];
                return CharacterCard(
                  character: character,
                  onFavoriteToggle: () {
                    provider.toggleFavorite(character);
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
