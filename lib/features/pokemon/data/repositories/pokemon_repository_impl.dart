import '../../domain/entities/pokemon_entity.dart';
import '../../domain/entities/pokemon_list_item_entity.dart';
import '../../domain/entities/pokemon_species_entity.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../datasources/pokemon_remote_datasource.dart';
import '../models/pokemon_species_model.dart';

/// Implementación concreta de [PokemonRepository] utilizando la API remota.
class PokemonRepositoryImpl implements PokemonRepository {
  const PokemonRepositoryImpl(this._remoteDataSource);

  final PokemonRemoteDataSource _remoteDataSource;

  @override
  Future<List<PokemonListItemEntity>> getPokemonList({
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _remoteDataSource.getPokemonList(
      limit: limit,
      offset: offset,
    );
    return response.results
        .map((m) => PokemonListItemEntity(name: m.name, url: m.url))
        .toList();
  }

  @override
  Future<PokemonEntity> getPokemonDetail(String name) async {
    final model = await _remoteDataSource.getPokemonDetail(name);
    return model.toEntity();
  }

  @override
  Future<PokemonSpeciesEntity> getPokemonSpecies(
    String name, {
    String locale = 'es',
  }) async {
    final model = await _remoteDataSource.getPokemonSpecies(name);

    // Busca entrada para el locale solicitado
    // si no existe, la primera disponible.
    LocalizedEntry _pick(List<LocalizedEntry> entries) => entries.firstWhere(
      (e) => e.language == locale,
      orElse: () => entries.firstWhere(
        (e) => e.language == 'es',
        orElse: () => entries.first,
      ),
    );

    final description = _pick(model.flavorTextEntries).text
        .replaceAll('\n', ' ')
        .replaceAll('\f', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    final category = _pick(model.genera).text;

    return PokemonSpeciesEntity(
      description: description,
      category: category,
      genderRate: model.genderRate,
    );
  }

  @override
  Future<List<String>> getPokemonWeaknesses(List<String> types, {String locale = 'es'}) async {
    final weaknesses = <String>{};
    for (final type in types) {
      final model = await _remoteDataSource.getPokemonTypeDetail(type);
      weaknesses.addAll(model.doubleDamageFrom);
    }
    return weaknesses.toList()..sort();
  }
}
