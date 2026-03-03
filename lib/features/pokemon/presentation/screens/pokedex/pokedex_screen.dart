import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import 'widgets/error_view.dart';
import 'widgets/skeleton_list_item.dart';
import 'widgets/type_filtered_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/constants/pokemon_type_translations.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import 'widgets/filter_modal.dart';
import 'widgets/pokemon_search_bar.dart';
import '../../providers/providers.dart';
import '../../../../../core/widgets/widgets.dart';

/// Pantalla principal de la Pokédex — lista, búsqueda y filtro por tipo.
/// Todos los Pokémon llegan pre-cargados desde SplashScreen.
class PokedexScreen extends ConsumerWidget {
  const PokedexScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listState = ref.watch(pokemonListProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final typeFilter = ref.watch(typeFilterProvider);
    final locale = ref.watch(localeProvider);

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: PokemonSearchBar(
                onFilterTap: () => showFilterModal(context),
              ),
            ),
            // Active filter badge
            if (typeFilter != null)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.typeColor(
                          typeFilter,
                        ).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.typeColor(typeFilter),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            PokemonTypeTranslations.translate(
                              typeFilter,
                              locale,
                            ),
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.typeColor(typeFilter),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          GestureDetector(
                            onTap: () =>
                                ref.read(typeFilterProvider.notifier).clear(),
                            child: Icon(
                              Icons.close,
                              size: 14,
                              color: AppColors.typeColor(typeFilter),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: _buildBody(
                context,
                ref,
                listState,
                searchQuery,
                typeFilter,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    PokemonListState listState,
    String searchQuery,
    String? typeFilter,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (listState.isLoading && listState.items.isEmpty) {
      return const SkeletonListItem();
    }

    if (listState.error != null && listState.items.isEmpty) {
      return ErrorView(
        error: listState.error!,
        onRetry: () => ref.read(pokemonListProvider.notifier).loadAll(),
      );
    }

    final filtered = listState.items.where((item) {
      if (searchQuery.isNotEmpty) {
        final matchesName = item.name.contains(searchQuery);
        final matchesId = item.id.toString() == searchQuery;
        if (!matchesName && !matchesId) return false;
      }
      return true;
    }).toList();

    if (filtered.isEmpty && searchQuery.isNotEmpty) {
      return Center(
        child: Text(l10n.noPokemonFound, style: AppTextStyles.bodyMedium),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(pokemonListProvider.notifier).loadAll(),
      color: AppColors.primary,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
        itemCount: filtered.length,
        itemBuilder: (ctx, i) {
          final item = filtered[i];
          if (typeFilter != null) {
            return TypeFilteredCard(item: item, typeFilter: typeFilter);
          }
          return PokemonCard(listItem: item);
        },
      ),
    );
  }
}
