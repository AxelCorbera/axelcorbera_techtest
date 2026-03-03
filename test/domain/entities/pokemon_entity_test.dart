import 'package:flutter_test/flutter_test.dart';
import 'package:axelcorbera_techtest/features/pokemon/domain/entities/pokemon_entity.dart';

void main() {
  const tPokemon = PokemonEntity(
    id: 25,
    name: 'pikachu',
    height: 4,
    weight: 60,
    baseExperience: 112,
    types: ['electric'],
    stats: [
      PokemonStatEntity(name: 'hp', value: 35),
      PokemonStatEntity(name: 'attack', value: 55),
    ],
    abilities: ['static', 'lightning-rod'],
    spriteUrl: 'https://example.com/sprite.png',
    artworkUrl: 'https://example.com/artwork.png',
  );

  group('PokemonEntity', () {
    test('formattedId pads to 3 digits', () {
      expect(tPokemon.formattedId, 'Nº025');
    });

    test('formattedName capitalises first letter', () {
      expect(tPokemon.formattedName, 'Pikachu');
    });

    test('heightInM converts decimetres to metres', () {
      expect(tPokemon.heightInM, 0.4);
    });

    test('weightInKg converts hectograms to kilograms', () {
      expect(tPokemon.weightInKg, 6.0);
    });

    test('primaryType returns first type', () {
      expect(tPokemon.primaryType, 'electric');
    });

    test('displaySpriteUrl prefers artworkUrl', () {
      expect(tPokemon.displaySpriteUrl, 'https://example.com/artwork.png');
    });

    test('formattedName replaces hyphens with spaces', () {
      const e = PokemonEntity(
        id: 386,
        name: 'deoxys-attack',
        height: 17,
        weight: 608,
        baseExperience: 270,
        types: ['psychic'],
        stats: [],
        abilities: [],
        spriteUrl: null,
        artworkUrl: null,
      );
      expect(e.formattedName, 'Deoxys attack');
    });
  });
}
