import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/empty_state_widget.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/pokemon_list_provider.dart';
import '../../../../../core/widgets/pokemon_card.dart';
import '../splash/widgets/pokeball_loading_widget.dart';

/// Pantalla que muestra todos los Pokémon que el usuario ha marcado como favoritos.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoritesProvider);
    final listState = ref.watch(pokemonListProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.navFavorites,
          style: TextStyle(color: AppColors.textPrimary),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: favoritesAsync.when(
        loading: () => const Center(child: PokeballLoadingWidget()),
        error: (e, _) => Center(child: Text('${l10n.genericError}: $e')),
        data: (favorites) {
          if (favorites.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.favorite_border,
              title: l10n.noFavoritesTitle,
              subtitle: l10n.noFavoritesDesc,
            );
          }

          // Obtener los elementos de la lista para los favoritos marcados.
          final favItems = listState.items
              .where((item) => favorites.contains(item.name))
              .toList();

          if (favItems.isEmpty) {
            return const Center(child: PokeballLoadingWidget());
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favItems.length,
            itemBuilder: (_, i) => Dismissible(
              key: ValueKey(favItems[i].name),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 30),
                color: const Color(0xFFCD3131),
                child: const Icon(Icons.delete, color: Colors.white, size: 28),
              ),
              onDismissed: (direction) {
                ref.read(favoritesProvider.notifier).toggle(favItems[i].name);
              },
              child: PokemonCard(listItem: favItems[i]),
            ),
          );
        },
      ),
    );
  }
}
