import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../data/models/character.dart';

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

    final backgroundColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    final headlineStyle = TextStyle(
      color: isDark ? Colors.white : const Color(0xFF595959),
      fontSize: 17,
      fontFamily: 'SF Pro',
      fontWeight: FontWeight.w700,
      height: 1.1,
      letterSpacing: -0.40,
    );

    final baseStyle = TextStyle(
      color: isDark ? Colors.grey[400] : const Color(0xFFB2B2B2),
      fontSize: 12,
      fontFamily: 'SF Pro',
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: -0.40,
    );

    return Container(
      decoration: ShapeDecoration(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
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
                      color: isDark ? Colors.grey[800] : Colors.grey[200],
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
                        horizontal: 16.0, vertical: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              character.name,
                              style: headlineStyle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                _buildStatusDot(character.status),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${character.status} • ${character.species}',
                                    style: baseStyle,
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
                              style: baseStyle.copyWith(fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Loc: ${character.location}',
                              style: baseStyle.copyWith(fontSize: 11),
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
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.1),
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
                          curve: Curves.elasticOut, // Эффект пружины
                          reverseCurve: Curves.easeIn,
                        ),
                        child: child,
                      );
                    },
                    child: Icon(
                      character.isFavorite
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      // Важно: ключ нужен, чтобы Flutter понял, что иконка сменилась
                      key: ValueKey<bool>(character.isFavorite),
                      color: character.isFavorite
                          ? (isDark ? Colors.white : const Color(0xFF595959))
                          : Colors.grey[400],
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
        color = const Color(0xFF00C853);
        break;
      case 'dead':
        color = const Color(0xFFFF3D00);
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
