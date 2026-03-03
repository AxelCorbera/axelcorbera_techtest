import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/pokemon_species_entity.dart';
import 'pokemon_providers.dart';
import 'search_filter_provider.dart';

/// Obtiene los datos de la especie (descripción, categoría, género) de un Pokémon.
/// El idioma se toma de [localeProvider] y se usa 'en' como fallback si la API
/// no tiene entrada para dicho idioma.
final pokemonSpeciesProvider =
    FutureProvider.family<PokemonSpeciesEntity, String>((ref, name) async {
      final useCase = ref.watch(getPokemonSpeciesUseCaseProvider);
      final locale = ref.watch(localeProvider);
      return useCase(name, locale: locale);
    });

/// Obtiene la lista de tipos que infligen el doble de daño a los tipos dados (debilidades).
/// [typesKey] es una cadena de nombres de tipos separados por comas.
final pokemonWeaknessesProvider = FutureProvider.family<List<String>, String>((
  ref,
  typesKey,
) async {
  final useCase = ref.watch(getPokemonWeaknessesUseCaseProvider);
  final types = typesKey.split(',').where((t) => t.isNotEmpty).toList();
  return useCase(types);
});
