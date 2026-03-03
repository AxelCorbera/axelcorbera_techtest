import '../repositories/pokemon_repository.dart';

/// Caso de uso: obtener las debilidades de un Pokémon dado su lista de tipos.
class GetPokemonWeaknessesUseCase {
  const GetPokemonWeaknessesUseCase(this._repository);

  final PokemonRepository _repository;

  Future<List<String>> call(List<String> types, {String locale = 'es'}) =>
      _repository.getPokemonWeaknesses(types, locale: locale);
}
