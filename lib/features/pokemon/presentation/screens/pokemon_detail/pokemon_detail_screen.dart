import 'package:axelcorbera_techtest/features/pokemon/presentation/screens/pokemon_detail/widgets/gender_bar.dart';
import 'package:axelcorbera_techtest/features/pokemon/presentation/screens/pokemon_detail/widgets/info_tail.dart';
import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../providers/providers.dart';
import '../splash/widgets/pokeball_loading_widget.dart';
import '../../../../../core/widgets/pokemon_type_chip.dart';

/// Pantalla de detalle de un Pokémon
class PokemonDetailScreen extends ConsumerWidget {
  const PokemonDetailScreen({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(pokemonDetailProvider(name));
    final isFav = ref.watch(
      favoritesProvider.select((s) => s.value?.contains(name) ?? false),
    );
    final l10n = AppLocalizations.of(context)!;

    return detailAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: PokeballLoadingWidget())),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('${l10n.genericError}: $e')),
      ),
      data: (pokemon) {
        final typeColor = AppColors.typeColor(pokemon.primaryType);
        final elementPath = AppColors.typeElementPath(pokemon.primaryType);
        final typesKey = pokemon.types.join(',');

        final speciesAsync = ref.watch(pokemonSpeciesProvider(name));
        final weaknessesAsync = ref.watch(pokemonWeaknessesProvider(typesKey));

        final screenSize = MediaQuery.of(context).size;
        final headerHeight = screenSize.height * 0.15;
        const spriteHeight = 180.0;
        const spriteOverhang = spriteHeight / 2;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: typeColor,
            elevation: 0,
            automaticallyImplyLeading: false,
            leading: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.of(context).pop(),
              child: const Icon(
                CupertinoIcons.back,
                color: AppColors.background,
              ),
            ),
            actions: [
              IconButton(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    key: ValueKey(isFav),
                    color: AppColors.background,
                  ),
                ),
                onPressed: () =>
                    ref.read(favoritesProvider.notifier).toggle(name),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    // Semicirculo de fondo con el color del tipo + elemento (si tiene)
                    Container(
                      height: headerHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: typeColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.elliptical(
                            screenSize.width * 0.5,
                            120,
                          ),
                          bottomRight: Radius.elliptical(
                            screenSize.width * 0.5,
                            120,
                          ),
                        ),
                      ),
                      // Icono del elemento
                      child: elementPath != null
                          ? Center(
                              child: ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    AppColors.background,
                                    typeColor.withValues(alpha: 0.8),
                                  ],
                                ).createShader(bounds),
                                blendMode: BlendMode.srcIn,
                                child: Image.asset(
                                  elementPath,
                                  height: screenSize.height,
                                  width: screenSize.height / 2,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            )
                          : null,
                    ),
                    // Sprite
                    Positioned(
                      bottom: -spriteOverhang,
                      child: Hero(
                        tag: 'pokemon-$name',
                        child: CachedNetworkImage(
                          imageUrl: pokemon.displaySpriteUrl,
                          height: spriteHeight,
                          fit: BoxFit.contain,
                          placeholder: (_, __) => const SizedBox.shrink(),
                          errorWidget: (_, __, ___) => const Icon(
                            Icons.catching_pokemon,
                            size: 100,
                            color: AppColors.background,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: spriteOverhang + 12),

                // Contenido
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nombre
                      Text(
                        pokemon.formattedName,
                        style: AppTextStyles.headlineLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),

                      // ID
                      Text(
                        pokemon.formattedId,
                        style: AppTextStyles.pokemonNumber.copyWith(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Tipo
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: pokemon.types
                            .map((t) => PokemonTypeChip(type: t))
                            .toList(),
                      ),
                      const SizedBox(height: 20),

                      // Descripción + métricas (desde el endpoint de especies)
                      speciesAsync.when(
                        loading: () => const Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        error: (_, __) => const SizedBox.shrink(),
                        data: (species) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Descripción
                            Text(
                              species.description,
                              style: AppTextStyles.bodyMedium,
                              textAlign: TextAlign.start,
                            ),
                            const SizedBox(height: 24),

                            // Altura + Peso
                            Row(
                              children: [
                                Expanded(
                                  child: InfoTile(
                                    icon: Icons.monitor_weight_outlined,
                                    label: l10n.detailWeight,
                                    value:
                                        '${pokemon.weightInKg.toStringAsFixed(1)} kg',
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: InfoTile(
                                    icon: Icons.height,
                                    label: l10n.detailHeight,
                                    value:
                                        '${pokemon.heightInM.toStringAsFixed(1)} m',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Categoría + Habilidad
                            Row(
                              children: [
                                Expanded(
                                  child: InfoTile(
                                    icon: Icons.category_outlined,
                                    label: l10n.detailCategory,
                                    value: species.category,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: InfoTile(
                                    icon: Icons.auto_fix_high_outlined,
                                    label: l10n.detailAbility,
                                    value: pokemon.abilities.isNotEmpty
                                        ? pokemon.abilities.first[0]
                                                  .toUpperCase() +
                                              pokemon.abilities.first
                                                  .substring(1)
                                                  .replaceAll('-', ' ')
                                        : '-',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            // Género
                            Center(
                              child: Text(
                                l10n.detailGender,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (species.genderRate >= 0)
                              GenderBar(genderRate: species.genderRate)
                            else
                              Center(
                                child: Text(
                                  l10n.detailGenderless,
                                  style: AppTextStyles.bodyMedium,
                                ),
                              ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),

                      // Debilidades
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          l10n.detailWeaknesses,
                          style: AppTextStyles.headlineMedium,
                        ),
                      ),
                      const SizedBox(height: 10),
                      weaknessesAsync.when(
                        loading: () => const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        error: (_, __) => const SizedBox.shrink(),
                        data: (weaknesses) => Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: weaknesses
                                .map((t) => PokemonTypeChip(type: t))
                                .toList(),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
