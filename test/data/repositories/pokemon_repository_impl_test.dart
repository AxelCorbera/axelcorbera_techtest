import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:axelcorbera_techtest/features/pokemon/data/datasources/pokemon_remote_datasource.dart';
import 'package:axelcorbera_techtest/features/pokemon/data/models/pokemon_list_response_model.dart';
import 'package:axelcorbera_techtest/features/pokemon/data/models/pokemon_model.dart';
import 'package:axelcorbera_techtest/features/pokemon/data/repositories/pokemon_repository_impl.dart';

import 'pokemon_repository_impl_test.mocks.dart';

@GenerateMocks([PokemonRemoteDataSource])
void main() {
  late PokemonRepositoryImpl repository;
  late MockPokemonRemoteDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockPokemonRemoteDataSource();
    repository = PokemonRepositoryImpl(mockDataSource);
  });

  group('PokemonRepositoryImpl.getPokemonList', () {
    const tResponse = PokemonListResponseModel(
      count: 2,
      results: [
        PokemonListItemModel(
          name: 'bulbasaur',
          url: 'https://pokeapi.co/api/v2/pokemon/1/',
        ),
        PokemonListItemModel(
          name: 'ivysaur',
          url: 'https://pokeapi.co/api/v2/pokemon/2/',
        ),
      ],
    );

    test('should return entity list on success', () async {
      when(
        mockDataSource.getPokemonList(limit: 20, offset: 0),
      ).thenAnswer((_) async => tResponse);

      final result = await repository.getPokemonList(limit: 20, offset: 0);

      expect(result.length, 2);
      expect(result.first.name, 'bulbasaur');
      expect(result.first.id, 1);
    });

    test('should propagate exceptions', () {
      when(
        mockDataSource.getPokemonList(limit: 20, offset: 0),
      ).thenThrow(Exception('Server error'));

      expect(
        () => repository.getPokemonList(limit: 20, offset: 0),
        throwsException,
      );
    });
  });

  group('PokemonRepositoryImpl.getPokemonDetail', () {
    final tModel = PokemonModel(
      id: 1,
      name: 'bulbasaur',
      height: 7,
      weight: 69,
      baseExperience: 64,
      types: const [
        PokemonTypeSlotModel(
          slot: 1,
          type: PokemonTypeModel(
            name: 'grass',
            url: 'https://pokeapi.co/api/v2/type/12/',
          ),
        ),
      ],
      stats: const [
        PokemonStatSlotModel(
          baseStat: 45,
          stat: PokemonStatModel(
            name: 'hp',
            url: 'https://pokeapi.co/api/v2/stat/1/',
          ),
        ),
      ],
      abilities: const [],
    );

    test('should map model to entity', () async {
      when(
        mockDataSource.getPokemonDetail('bulbasaur'),
      ).thenAnswer((_) async => tModel);

      final result = await repository.getPokemonDetail('bulbasaur');

      expect(result.id, 1);
      expect(result.name, 'bulbasaur');
      expect(result.types, ['grass']);
      expect(result.stats.first.name, 'hp');
      expect(result.stats.first.value, 45);
      expect(result.heightInM, 0.7);
      expect(result.weightInKg, 6.9);
    });
  });
}
