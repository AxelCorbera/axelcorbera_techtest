// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonModel _$PokemonModelFromJson(
  Map<String, dynamic> json,
) => _PokemonModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  height: (json['height'] as num).toInt(),
  weight: (json['weight'] as num).toInt(),
  baseExperience: (json['base_experience'] as num?)?.toInt() ?? 0,
  types:
      (json['types'] as List<dynamic>?)
          ?.map((e) => PokemonTypeSlotModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  stats:
      (json['stats'] as List<dynamic>?)
          ?.map((e) => PokemonStatSlotModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  abilities:
      (json['abilities'] as List<dynamic>?)
          ?.map(
            (e) => PokemonAbilitySlotModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  sprites: json['sprites'] == null
      ? null
      : SpritesModel.fromJson(json['sprites'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonModelToJson(_PokemonModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'height': instance.height,
      'weight': instance.weight,
      'base_experience': instance.baseExperience,
      'types': instance.types,
      'stats': instance.stats,
      'abilities': instance.abilities,
      'sprites': instance.sprites,
    };

_PokemonTypeSlotModel _$PokemonTypeSlotModelFromJson(
  Map<String, dynamic> json,
) => _PokemonTypeSlotModel(
  slot: (json['slot'] as num).toInt(),
  type: PokemonTypeModel.fromJson(json['type'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonTypeSlotModelToJson(
  _PokemonTypeSlotModel instance,
) => <String, dynamic>{'slot': instance.slot, 'type': instance.type};

_PokemonTypeModel _$PokemonTypeModelFromJson(Map<String, dynamic> json) =>
    _PokemonTypeModel(name: json['name'] as String, url: json['url'] as String);

Map<String, dynamic> _$PokemonTypeModelToJson(_PokemonTypeModel instance) =>
    <String, dynamic>{'name': instance.name, 'url': instance.url};

_PokemonStatSlotModel _$PokemonStatSlotModelFromJson(
  Map<String, dynamic> json,
) => _PokemonStatSlotModel(
  baseStat: (json['base_stat'] as num).toInt(),
  stat: PokemonStatModel.fromJson(json['stat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonStatSlotModelToJson(
  _PokemonStatSlotModel instance,
) => <String, dynamic>{'base_stat': instance.baseStat, 'stat': instance.stat};

_PokemonStatModel _$PokemonStatModelFromJson(Map<String, dynamic> json) =>
    _PokemonStatModel(name: json['name'] as String, url: json['url'] as String);

Map<String, dynamic> _$PokemonStatModelToJson(_PokemonStatModel instance) =>
    <String, dynamic>{'name': instance.name, 'url': instance.url};

_PokemonAbilitySlotModel _$PokemonAbilitySlotModelFromJson(
  Map<String, dynamic> json,
) => _PokemonAbilitySlotModel(
  ability: PokemonAbilityModel.fromJson(
    json['ability'] as Map<String, dynamic>,
  ),
  isHidden: json['is_hidden'] as bool? ?? false,
);

Map<String, dynamic> _$PokemonAbilitySlotModelToJson(
  _PokemonAbilitySlotModel instance,
) => <String, dynamic>{
  'ability': instance.ability,
  'is_hidden': instance.isHidden,
};

_PokemonAbilityModel _$PokemonAbilityModelFromJson(Map<String, dynamic> json) =>
    _PokemonAbilityModel(
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$PokemonAbilityModelToJson(
  _PokemonAbilityModel instance,
) => <String, dynamic>{'name': instance.name, 'url': instance.url};

_SpritesModel _$SpritesModelFromJson(Map<String, dynamic> json) =>
    _SpritesModel(
      frontDefault: json['front_default'] as String?,
      other: json['other'] == null
          ? null
          : SpritesOtherModel.fromJson(json['other'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SpritesModelToJson(_SpritesModel instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'other': instance.other,
    };

_SpritesOtherModel _$SpritesOtherModelFromJson(Map<String, dynamic> json) =>
    _SpritesOtherModel(
      officialArtwork: json['official-artwork'] == null
          ? null
          : OfficialArtworkModel.fromJson(
              json['official-artwork'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SpritesOtherModelToJson(_SpritesOtherModel instance) =>
    <String, dynamic>{'official-artwork': instance.officialArtwork};

_OfficialArtworkModel _$OfficialArtworkModelFromJson(
  Map<String, dynamic> json,
) => _OfficialArtworkModel(frontDefault: json['front_default'] as String?);

Map<String, dynamic> _$OfficialArtworkModelToJson(
  _OfficialArtworkModel instance,
) => <String, dynamic>{'front_default': instance.frontDefault};
