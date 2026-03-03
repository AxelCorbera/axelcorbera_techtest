import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_list_item_entity.freezed.dart';

/// Entidad ligera de Pokémon obtenida de la API paginada.
@freezed
abstract class PokemonListItemEntity with _$PokemonListItemEntity {
  const factory PokemonListItemEntity({
    required String name,
    required String url,
  }) = _PokemonListItemEntity;

  const PokemonListItemEntity._();

  /// Extrae el ID del Pokémon de su URL de recurso.
  int get id {
    final segments = url.split('/')..removeWhere((s) => s.isEmpty);
    return int.tryParse(segments.last) ?? 0;
  }
}
