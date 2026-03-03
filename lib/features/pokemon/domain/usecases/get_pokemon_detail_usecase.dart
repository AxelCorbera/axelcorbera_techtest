import '../entities/pokemon_entity.dart';
import '../repositories/pokemon_repository.dart';

/// Caso de uso: obtener los detalles completos de un solo Pokémon.
class GetPokemonDetailUseCase {
  const GetPokemonDetailUseCase(this._repository);

  final PokemonRepository _repository;

  Future<PokemonEntity> call(String name) => _repository.getPokemonDetail(name);
}
