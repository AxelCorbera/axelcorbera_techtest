import '../entities/pokemon_list_item_entity.dart';
import '../repositories/pokemon_repository.dart';

/// Caso de uso: obtener una lista paginada de Pokémon.
class GetPokemonListUseCase {
  const GetPokemonListUseCase(this._repository);

  final PokemonRepository _repository;

  Future<List<PokemonListItemEntity>> call({int limit = 20, int offset = 0}) =>
      _repository.getPokemonList(limit: limit, offset: offset);
}
