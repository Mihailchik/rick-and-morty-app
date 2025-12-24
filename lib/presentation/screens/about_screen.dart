import 'package:flutter/material.dart';
import '../../core/theme/core_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textDark : AppColors.textLight;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('About'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // App Icon & Version
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.cardDark : AppColors.cardLight,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      // Placeholder for app icon if we had one accessible as widget
                      // Using a simple icon for now
                      child: Icon(Icons.smart_toy_rounded,
                          size: 40, color: textColor),
                    ),
                  ),
                  const SizedBox(height: AppDimens.paddingM),
                  Text(
                    'Rick and Morty',
                    style: AppTextStyles.header.copyWith(fontSize: 24),
                  ),
                  const SizedBox(height: AppDimens.paddingXS),
                  Text(
                    'Version 1.0.0',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.paddingXL),

            // Legal Section
            _buildSectionHeader('Copyright & Licenses'),
            const SizedBox(height: AppDimens.paddingM),
            _buildCard(
              context,
              children: [
                _buildInfoRow(
                  'Data Source',
                  'The Rick and Morty API',
                ),
                const Divider(height: 32),
                Text(
                  'Rick and Morty is created by Justin Roiland and Dan Harmon for Adult Swim. The data and images are used without claim of ownership and belong to their respective owners.',
                  style: AppTextStyles.body.copyWith(height: 1.5, fontSize: 14),
                ),
                const SizedBox(height: 16),
                Text(
                  'This application uses the open source Rick and Morty API which uses a BSD license.',
                  style: AppTextStyles.body.copyWith(height: 1.5, fontSize: 14),
                ),
                const SizedBox(height: 16),
                Text(
                  'Data provided by Rick and Morty API, which aggregates data from the Rick and Morty Wiki under the CC-BY-SA 3.0 license.',
                  style: AppTextStyles.body.copyWith(height: 1.5, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.paddingL),

            // Additional info
            _buildSectionHeader('Attribution'),
            const SizedBox(height: AppDimens.paddingM),
            _buildCard(
              context,
              children: [
                Text(
                  'This is a fan-made application created for educational and entertainment purposes. It is not affiliated with, endorsed, sponsored, or specifically approved by Adult Swim or the creators of Rick and Morty.',
                  style: AppTextStyles.body.copyWith(height: 1.5, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: AppTextStyles.title.copyWith(fontSize: 18),
    );
  }

  Widget _buildCard(BuildContext context, {required List<Widget> children}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(AppDimens.paddingL),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.caption,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
