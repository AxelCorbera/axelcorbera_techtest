/// Entidad de dominio con la información adicional de la especie de un Pokémon.
/// El texto ya viene filtrado al idioma solicitado.
class PokemonSpeciesEntity {
  const PokemonSpeciesEntity({
    required this.description,
    required this.category,
    required this.genderRate,
  });

  final String description;
  final String category;

  /// -1 = genderless, 0 = 100 % male, 8 = 100 % female.
  /// Female ratio = genderRate / 8.0.
  final int genderRate;
}
