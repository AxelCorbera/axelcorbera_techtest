import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/pokemon_list_provider.dart';
import '../../providers/search_filter_provider.dart';
import 'widgets/stat_card.dart';

/// Pestaña de perfil — estadísticas del entrenador y configuraciones (cambio de idioma).
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listState = ref.watch(pokemonListProvider);
    final favoritesAsync = ref.watch(favoritesProvider);
    final locale = ref.watch(localeProvider);

    final caughtCount = listState.items.length;
    final favCount = favoritesAsync.value?.length ?? 0;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileTitle),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            // Profile header
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha: 0.7),
                  ],
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.profileTrainerName,
                    style: AppTextStyles.headlineMedium.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.profileExplorer,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            // Stats row
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: StatCard(
                      label: l10n.profileCaptured,
                      value: '$caughtCount',
                      icon: Icons.catching_pokemon,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      label: l10n.profileFavorites,
                      value: '$favCount',
                      icon: Icons.favorite,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Settings section
            Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      l10n.profileSettings,
                      style: AppTextStyles.titleLarge,
                    ),
                  ),
                  // Language switcher
                  ListTile(
                    leading: const Icon(
                      Icons.language,
                      color: AppColors.primary,
                    ),
                    title: Text(l10n.profileLanguage),
                    subtitle: Text(
                      locale == 'en'
                          ? l10n.profileLanguageEn
                          : l10n.profileLanguageEs,
                    ),
                    trailing: ToggleButtons(
                      isSelected: [locale == 'en', locale == 'es'],
                      onPressed: (i) => ref
                          .read(localeProvider.notifier)
                          .set(i == 0 ? 'en' : 'es'),
                      borderRadius: BorderRadius.circular(8),
                      selectedColor: Colors.white,
                      fillColor: AppColors.primary,
                      constraints: const BoxConstraints(
                        minWidth: 44,
                        minHeight: 36,
                      ),
                      children: const [
                        Text(
                          'EN',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'ES',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  const Divider(indent: 16),
                  ListTile(
                    leading: const Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                    ),
                    title: Text(l10n.profileVersion),
                    trailing: Text('1.0.0', style: AppTextStyles.bodyMedium),
                  ),
                  ListTile(
                    leading: const Icon(Icons.code, color: AppColors.primary),
                    title: Text(l10n.profileBuiltWith),
                    trailing: const Text('Flutter + Riverpod'),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
