// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/pokemon_entity.dart';

part 'pokemon_model.freezed.dart';
part 'pokemon_model.g.dart';

@freezed
abstract class PokemonModel with _$PokemonModel {
  const factory PokemonModel({
    required int id,
    required String name,
    required int height,
    required int weight,
    @JsonKey(name: 'base_experience') @Default(0) int baseExperience,
    @Default([]) List<PokemonTypeSlotModel> types,
    @Default([]) List<PokemonStatSlotModel> stats,
    @Default([]) List<PokemonAbilitySlotModel> abilities,
    SpritesModel? sprites,
  }) = _PokemonModel;

  factory PokemonModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonModelFromJson(json);

  const PokemonModel._();

  PokemonEntity toEntity() => PokemonEntity(
    id: id,
    name: name,
    height: height,
    weight: weight,
    baseExperience: baseExperience,
    types: types.map((t) => t.type.name).toList(),
    stats: stats
        .map((s) => PokemonStatEntity(name: s.stat.name, value: s.baseStat))
        .toList(),
    abilities: abilities.map((a) => a.ability.name).toList(),
    spriteUrl: sprites?.frontDefault,
    artworkUrl: sprites?.other?.officialArtwork?.frontDefault,
  );
}

@freezed
abstract class PokemonTypeSlotModel with _$PokemonTypeSlotModel {
  const factory PokemonTypeSlotModel({
    required int slot,
    required PokemonTypeModel type,
  }) = _PokemonTypeSlotModel;

  factory PokemonTypeSlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeSlotModelFromJson(json);
}

@freezed
abstract class PokemonTypeModel with _$PokemonTypeModel {
  const factory PokemonTypeModel({required String name, required String url}) =
      _PokemonTypeModel;

  factory PokemonTypeModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeModelFromJson(json);
}

@freezed
abstract class PokemonStatSlotModel with _$PokemonStatSlotModel {
  const factory PokemonStatSlotModel({
    @JsonKey(name: 'base_stat') required int baseStat,
    required PokemonStatModel stat,
  }) = _PokemonStatSlotModel;

  factory PokemonStatSlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatSlotModelFromJson(json);
}

@freezed
abstract class PokemonStatModel with _$PokemonStatModel {
  const factory PokemonStatModel({required String name, required String url}) =
      _PokemonStatModel;

  factory PokemonStatModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatModelFromJson(json);
}

@freezed
abstract class PokemonAbilitySlotModel with _$PokemonAbilitySlotModel {
  const factory PokemonAbilitySlotModel({
    required PokemonAbilityModel ability,
    @JsonKey(name: 'is_hidden') @Default(false) bool isHidden,
  }) = _PokemonAbilitySlotModel;

  factory PokemonAbilitySlotModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonAbilitySlotModelFromJson(json);
}

@freezed
abstract class PokemonAbilityModel with _$PokemonAbilityModel {
  const factory PokemonAbilityModel({
    required String name,
    required String url,
  }) = _PokemonAbilityModel;

  factory PokemonAbilityModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonAbilityModelFromJson(json);
}

@freezed
abstract class SpritesModel with _$SpritesModel {
  const factory SpritesModel({
    @JsonKey(name: 'front_default') String? frontDefault,
    SpritesOtherModel? other,
  }) = _SpritesModel;

  factory SpritesModel.fromJson(Map<String, dynamic> json) =>
      _$SpritesModelFromJson(json);
}

@freezed
abstract class SpritesOtherModel with _$SpritesOtherModel {
  const factory SpritesOtherModel({
    @JsonKey(name: 'official-artwork') OfficialArtworkModel? officialArtwork,
  }) = _SpritesOtherModel;

  factory SpritesOtherModel.fromJson(Map<String, dynamic> json) =>
      _$SpritesOtherModelFromJson(json);
}

@freezed
abstract class OfficialArtworkModel with _$OfficialArtworkModel {
  const factory OfficialArtworkModel({
    @JsonKey(name: 'front_default') String? frontDefault,
  }) = _OfficialArtworkModel;

  factory OfficialArtworkModel.fromJson(Map<String, dynamic> json) =>
      _$OfficialArtworkModelFromJson(json);
}
