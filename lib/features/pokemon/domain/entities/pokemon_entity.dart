import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_entity.freezed.dart';

/// Entidad completa de Pokémon con todas las estadísticas y detalles.
@freezed
abstract class PokemonEntity with _$PokemonEntity {
  const factory PokemonEntity({
    required int id,
    required String name,
    required int height,
    required int weight,
    required int baseExperience,
    required List<String> types,
    required List<PokemonStatEntity> stats,
    required List<String> abilities,
    required String? spriteUrl,
    required String? artworkUrl,
  }) = _PokemonEntity;

  const PokemonEntity._();

  String get formattedId => 'Nº${id.toString().padLeft(3, '0')}';

  String get formattedName =>
      name[0].toUpperCase() + name.substring(1).replaceAll('-', ' ');

  /// Altura en metros.
  double get heightInM => height / 10;

  /// Peso en kilogramos.
  double get weightInKg => weight / 10;

  String get displaySpriteUrl => artworkUrl ?? spriteUrl ?? '';

  String get primaryType => types.isNotEmpty ? types.first : 'normal';
}

// Entidad que representa una estadística de Pokémon.
@freezed
abstract class PokemonStatEntity with _$PokemonStatEntity {
  const factory PokemonStatEntity({required String name, required int value}) =
      _PokemonStatEntity;
}
