import 'package:axelcorbera_techtest/core/widgets/pokemon_card.dart';
import 'package:axelcorbera_techtest/core/widgets/skeleton_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/providers.dart';

/// Wrapper que oculta la tarjeta si el tipo de Pokémon no coincide con el filtro.
class TypeFilteredCard extends ConsumerWidget {
  const TypeFilteredCard({
    required this.item,
    required this.typeFilter,
    super.key,
  });

  final dynamic item;
  final String typeFilter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(pokemonDetailProvider(item.name));
    return detailAsync.when(
      loading: () => const SkeletonCardWidget(),
      error: (_, __) => const SizedBox.shrink(),
      data: (pokemon) {
        if (!pokemon.types.contains(typeFilter)) {
          return const SizedBox.shrink();
        }
        return PokemonCard(listItem: item);
      },
    );
  }
}
