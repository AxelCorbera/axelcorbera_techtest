import '../entities/pokemon_entity.dart';
import '../entities/pokemon_list_item_entity.dart';
import '../entities/pokemon_species_entity.dart';

/// Repositorio abstracto que define el contrato de datos de Pokémon.
abstract class PokemonRepository {
  /// Obtiene una lista paginada de nombres y URLs de Pokémon.
  Future<List<PokemonListItemEntity>> getPokemonList({
    int limit = 20,
    int offset = 0,
  });

  /// Obtiene los detalles completos de un solo Pokémon por [name] o id.
  Future<PokemonEntity> getPokemonDetail(String name);

  /// Obtiene la información de especie (descripción, categoría, género).
  /// [locale] es el código de idioma (ej. 'es', 'en').
  /// Si no existe entrada para [locale] se usa 'es' como fallback.
  Future<PokemonSpeciesEntity> getPokemonSpecies(
    String name, {
    String locale = 'es',
  });

  /// Devuelve los tipos que infligen doble daño a [types] (debilidades).
  /// [locale] es el código de idioma (ej. 'es', 'en').
  /// Si no existe entrada para [locale] se usa 'es' como fallback.
  Future<List<String>> getPokemonWeaknesses(List<String> types, {String locale = 'es'});
}
