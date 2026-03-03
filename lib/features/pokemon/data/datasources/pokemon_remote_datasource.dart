import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/pokemon_list_response_model.dart';
import '../models/pokemon_model.dart';
import '../models/pokemon_species_model.dart';
import '../models/pokemon_type_detail_model.dart';

/// Datasource remoto que se comunica con PokéAPI.
abstract class PokemonRemoteDataSource {
  Future<PokemonListResponseModel> getPokemonList({
    int limit = 20,
    int offset = 0,
  });

  Future<PokemonModel> getPokemonDetail(String name);

  Future<PokemonSpeciesRawModel> getPokemonSpecies(String name);

  Future<PokemonTypeDetailModel> getPokemonTypeDetail(String typeName);
}

class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  const PokemonRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<PokemonListResponseModel> getPokemonList({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConstants.pokemonEndpoint,
        queryParameters: {'limit': limit, 'offset': offset},
      );
      final data = response.data;
      if (data == null) throw const ServerException('Empty response.');
      return PokemonListResponseModel.fromJson(data);
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Network error',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<PokemonModel> getPokemonDetail(String name) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiConstants.pokemonEndpoint}/$name',
      );
      final data = response.data;
      if (data == null) throw const ServerException('Empty response.');
      return PokemonModel.fromJson(data);
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Network error',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<PokemonSpeciesRawModel> getPokemonSpecies(String name) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiConstants.pokemonSpeciesEndpoint}/$name',
      );
      final data = response.data;
      if (data == null) throw const ServerException('Empty response.');
      return PokemonSpeciesRawModel.fromJson(data);
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Network error',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<PokemonTypeDetailModel> getPokemonTypeDetail(String typeName) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiConstants.pokemonTypeEndpoint}/$typeName',
      );
      final data = response.data;
      if (data == null) throw const ServerException('Empty response.');
      return PokemonTypeDetailModel.fromJson(data);
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Network error',
        e.response?.statusCode,
      );
    }
  }
}
