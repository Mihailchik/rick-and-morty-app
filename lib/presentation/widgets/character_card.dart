import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../core/theme/core_theme.dart';

class CharacterCard extends StatelessWidget {
  final Character character;
  final VoidCallback onFavoriteToggle;

  const CharacterCard({
    super.key,
    required this.character,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = isDark ? AppColors.cardDark : AppColors.cardLight;

    return Container(
      decoration: ShapeDecoration(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(28), // Keeping specific card radius
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 50,
            offset: Offset(0, 20),
            spreadRadius: 0,
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 4,
                  child: CachedNetworkImage(
                    imageUrl: character.image,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: isDark
                          ? const Color(0xFF2C2C2E)
                          : const Color(0xFFE0E0E0),
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.paddingM, vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              character.name,
                              style: AppTextStyles.title.copyWith(fontSize: 17),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                _buildStatusDot(character.status),
                                const SizedBox(width: AppDimens.paddingS),
                                Expanded(
                                  child: Text(
                                    '${character.status} • ${character.species}',
                                    style: AppTextStyles.caption.copyWith(
                                      color: isDark
                                          ? AppColors.textGrey
                                          : const Color(0xFFB2B2B2),
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Origin: ${character.origin}',
                              style:
                                  AppTextStyles.caption.copyWith(fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Loc: ${character.location}',
                              style:
                                  AppTextStyles.caption.copyWith(fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: onFavoriteToggle,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.cardDark.withValues(alpha: 0.8)
                          : Colors.white.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ]),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return ScaleTransition(
                        scale: CurvedAnimation(
                          parent: animation,
                          curve:
                              Curves.elasticOut, // Эффект пружинки при нажатии
                          reverseCurve: Curves.easeIn,
                        ),
                        child: child,
                      );
                    },
                    child: Icon(
                      character.isFavorite
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      // Важно: ключ нужен чтобы анимация срабатывала при смене состояния
                      key: ValueKey<bool>(character.isFavorite),
                      color: character.isFavorite
                          ? (isDark ? Colors.white : Colors.black)
                          : (isDark ? Colors.grey[400] : Colors.grey[400]),
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusDot(String status) {
    Color color = const Color(0xFFB0BEC5); // Default grey
    switch (status.toLowerCase()) {
      case 'alive':
        color = AppColors.success;
        break;
      case 'dead':
        color = AppColors.error;
        break;
    }

    return Container(
      width: 8,
      height: 8,
      decoration:
          BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [
        BoxShadow(
          // ignore: deprecated_member_use
          color: color.withOpacity(0.4),
          blurRadius: 4,
          spreadRadius: 1,
        )
      ]),
    );
  }
}
