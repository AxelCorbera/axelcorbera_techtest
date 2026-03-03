import '../entities/pokemon_species_entity.dart';
import '../repositories/pokemon_repository.dart';

/// Caso de uso: obtener la información de especie de un Pokémon.
/// [locale] determina el idioma del texto (descripción y categoría).
class GetPokemonSpeciesUseCase {
  const GetPokemonSpeciesUseCase(this._repository);

  final PokemonRepository _repository;

  Future<PokemonSpeciesEntity> call(String name, {String locale = 'en'}) =>
      _repository.getPokemonSpecies(name, locale: locale);
}
