import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/pokemon_remote_datasource.dart';
import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../../domain/usecases/get_pokemon_list_usecase.dart';
import '../../domain/usecases/get_pokemon_detail_usecase.dart';
import '../../domain/usecases/get_pokemon_species_usecase.dart';
import '../../domain/usecases/get_pokemon_weaknesses_usecase.dart';

part 'pokemon_providers.g.dart';

// ─── Infrastructure Providers ──────────────────────────────────────────────

@Riverpod(keepAlive: true)
Dio dio(Ref ref) => DioClient.create();

@Riverpod(keepAlive: true)
PokemonRemoteDataSource pokemonRemoteDataSource(Ref ref) =>
    PokemonRemoteDataSourceImpl(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
PokemonRepository pokemonRepository(Ref ref) =>
    PokemonRepositoryImpl(ref.watch(pokemonRemoteDataSourceProvider));

// ─── Use Case Providers ─────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
GetPokemonListUseCase getPokemonListUseCase(Ref ref) =>
    GetPokemonListUseCase(ref.watch(pokemonRepositoryProvider));

@Riverpod(keepAlive: true)
GetPokemonDetailUseCase getPokemonDetailUseCase(Ref ref) =>
    GetPokemonDetailUseCase(ref.watch(pokemonRepositoryProvider));

@Riverpod(keepAlive: true)
GetPokemonSpeciesUseCase getPokemonSpeciesUseCase(Ref ref) =>
    GetPokemonSpeciesUseCase(ref.watch(pokemonRepositoryProvider));

@Riverpod(keepAlive: true)
GetPokemonWeaknessesUseCase getPokemonWeaknessesUseCase(Ref ref) =>
    GetPokemonWeaknessesUseCase(ref.watch(pokemonRepositoryProvider));
