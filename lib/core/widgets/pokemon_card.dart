import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../constants/api_constants.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../features/pokemon/domain/entities/pokemon_list_item_entity.dart';
import '../../features/pokemon/presentation/providers/providers.dart';
import 'pokemon_type_chip.dart';
import 'skeleton_card_widget.dart';

// Card que muestra la información de un Pokémon en la lista de la Pokédex.
class PokemonCard extends ConsumerWidget {
  const PokemonCard({super.key, required this.listItem});

  final PokemonListItemEntity listItem;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(pokemonDetailProvider(listItem.name));
    final id = listItem.id;
    final spriteUrl = ApiConstants.pokemonSpriteUrl(id);

    return detailAsync.when(
      loading: () => const SkeletonCardWidget(),
      error: (_, __) => _ErrorCard(name: listItem.name),
      data: (pokemon) {
        final typeColor = AppColors.typeColor(pokemon.primaryType);
        final elementPath = AppColors.typeElementPath(pokemon.primaryType);
        final isFav = ref.watch(
          favoritesProvider.select(
            (s) => s.value?.contains(listItem.name) ?? false,
          ),
        );

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
          child: GestureDetector(
            onTap: () async {
              await context.push('/pokemon/${listItem.name}');
              FocusScope.of(context).unfocus();
            },
            child: Container(
              height: MediaQuery.of(context).size.height * 0.12,
              decoration: BoxDecoration(
                color: typeColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: typeColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // lado izquierdo con numero, nombre y tipos
                  Expanded(
                    flex: 7,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text(
                              pokemon.formattedId,
                              style: AppTextStyles.pokemonNumber,
                            ),
                          ),
                          // Nombre
                          Expanded(
                            flex: 2,
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                pokemon.formattedName,
                                style: AppTextStyles.titleMedium.copyWith(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          // Tipos
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Wrap(
                                alignment: WrapAlignment.start,
                                crossAxisAlignment: WrapCrossAlignment.end,
                                spacing: 2,
                                runSpacing: 2,
                                children: pokemon.types
                                    .map((t) => PokemonTypeChip(type: t))
                                    .toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  //lado derecho con imagen
                  Expanded(
                    flex: 4,
                    child: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        // Sprite
                        Container(
                          decoration: BoxDecoration(
                            color: typeColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              if (elementPath != null)
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      SizedBox(
                                        child: Image.asset(
                                          elementPath,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          gradient: LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: [
                                              typeColor.withValues(alpha: 0.1),
                                              typeColor,
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              Align(
                                alignment: Alignment.center,
                                child: SizedBox(
                                  height: 60,
                                  width: 60,
                                  child: Hero(
                                    tag: 'pokemon-${listItem.name}',
                                    child: CachedNetworkImage(
                                      imageUrl: pokemon.artworkUrl ?? spriteUrl,
                                      fit: BoxFit.contain,
                                      placeholder: (_, __) =>
                                          const SizedBox.shrink(),
                                      errorWidget: (_, __, ___) =>
                                          Image.network(
                                            spriteUrl,
                                            fit: BoxFit.contain,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // ID
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Color(0xff757575).withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                            child: GestureDetector(
                              onTap: () => ref
                                  .read(favoritesProvider.notifier)
                                  .toggle(listItem.name),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  key: ValueKey(isFav),
                                  color: isFav
                                      ? Colors.red
                                      : Colors.white.withValues(alpha: 0.8),
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(child: Text(name, style: AppTextStyles.bodyMedium)),
    );
  }
}
