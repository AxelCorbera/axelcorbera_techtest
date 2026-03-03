/// Modelo raw del endpoint /type/{name}.
/// Sólo extrae los tipos que infligen doble daño (debilidades).
class PokemonTypeDetailModel {
  const PokemonTypeDetailModel({required this.doubleDamageFrom});

  final List<String> doubleDamageFrom;

  factory PokemonTypeDetailModel.fromJson(Map<String, dynamic> json) {
    final damageRelations = json['damage_relations'] as Map<String, dynamic>;
    final doubleDamageFrom =
        (damageRelations['double_damage_from'] as List<dynamic>)
            .map((e) => e['name'] as String)
            .toList();

    return PokemonTypeDetailModel(doubleDamageFrom: doubleDamageFrom);
  }
}
