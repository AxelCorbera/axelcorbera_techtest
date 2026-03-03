import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:axelcorbera_techtest/features/pokemon/domain/entities/pokemon_list_item_entity.dart';
import 'package:axelcorbera_techtest/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:axelcorbera_techtest/features/pokemon/domain/usecases/get_pokemon_list_usecase.dart';

import 'get_pokemon_list_usecase_test.mocks.dart';

@GenerateMocks([PokemonRepository])
void main() {
  late GetPokemonListUseCase useCase;
  late MockPokemonRepository mockRepository;

  setUp(() {
    mockRepository = MockPokemonRepository();
    useCase = GetPokemonListUseCase(mockRepository);
  });

  const tItems = [
    PokemonListItemEntity(
      name: 'bulbasaur',
      url: 'https://pokeapi.co/api/v2/pokemon/1/',
    ),
    PokemonListItemEntity(
      name: 'ivysaur',
      url: 'https://pokeapi.co/api/v2/pokemon/2/',
    ),
  ];

  group('GetPokemonListUseCase', () {
    test('should delegate to repository with correct params', () async {
      when(
        mockRepository.getPokemonList(limit: 20, offset: 0),
      ).thenAnswer((_) async => tItems);

      final result = await useCase(limit: 20, offset: 0);

      expect(result, tItems);
      verify(mockRepository.getPokemonList(limit: 20, offset: 0));
      verifyNoMoreInteractions(mockRepository);
    });

    test('should propagate exceptions from repository', () async {
      when(
        mockRepository.getPokemonList(limit: 20, offset: 0),
      ).thenThrow(Exception('Network error'));

      expect(() => useCase(limit: 20, offset: 0), throwsException);
    });
  });

  group('PokemonListItemEntity', () {
    test('should extract id from url', () {
      const entity = PokemonListItemEntity(
        name: 'bulbasaur',
        url: 'https://pokeapi.co/api/v2/pokemon/1/',
      );
      expect(entity.id, 1);
    });

    test('should return 0 for malformed url', () {
      const entity = PokemonListItemEntity(name: 'unknown', url: 'bad-url');
      expect(entity.id, 0);
    });
  });
}
