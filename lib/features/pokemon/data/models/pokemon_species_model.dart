/// Entrada localizada (texto + código de idioma).
class LocalizedEntry {
  const LocalizedEntry({required this.text, required this.language});

  final String text;
  final String language;
}

/// Modelo raw devuelto por el endpoint /pokemon-species/{name}.
/// Almacena todas las entradas de idioma sin filtrar para que la capa de
/// repositorio pueda seleccionar el idioma adecuado.
class PokemonSpeciesRawModel {
  const PokemonSpeciesRawModel({
    required this.flavorTextEntries,
    required this.genera,
    required this.genderRate,
  });

  final List<LocalizedEntry> flavorTextEntries;
  final List<LocalizedEntry> genera;

  /// -1 = genderless, 0 = 100 % male, 8 = 100 % female.
  final int genderRate;

  factory PokemonSpeciesRawModel.fromJson(Map<String, dynamic> json) {
    final flavorEntries = (json['flavor_text_entries'] as List<dynamic>)
        .map(
          (e) => LocalizedEntry(
            text: e['flavor_text'] as String,
            language: e['language']['name'] as String,
          ),
        )
        .toList();

    final genera = (json['genera'] as List<dynamic>)
        .map(
          (e) => LocalizedEntry(
            text: e['genus'] as String,
            language: e['language']['name'] as String,
          ),
        )
        .toList();

    return PokemonSpeciesRawModel(
      flavorTextEntries: flavorEntries,
      genera: genera,
      genderRate: json['gender_rate'] as int,
    );
  }
}
