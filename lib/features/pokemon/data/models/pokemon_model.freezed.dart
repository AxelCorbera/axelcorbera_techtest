// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonModel {

 int get id; String get name; int get height; int get weight;@JsonKey(name: 'base_experience') int get baseExperience; List<PokemonTypeSlotModel> get types; List<PokemonStatSlotModel> get stats; List<PokemonAbilitySlotModel> get abilities; SpritesModel? get sprites;
/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonModelCopyWith<PokemonModel> get copyWith => _$PokemonModelCopyWithImpl<PokemonModel>(this as PokemonModel, _$identity);

  /// Serializes this PokemonModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.baseExperience, baseExperience) || other.baseExperience == baseExperience)&&const DeepCollectionEquality().equals(other.types, types)&&const DeepCollectionEquality().equals(other.stats, stats)&&const DeepCollectionEquality().equals(other.abilities, abilities)&&(identical(other.sprites, sprites) || other.sprites == sprites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,height,weight,baseExperience,const DeepCollectionEquality().hash(types),const DeepCollectionEquality().hash(stats),const DeepCollectionEquality().hash(abilities),sprites);

@override
String toString() {
  return 'PokemonModel(id: $id, name: $name, height: $height, weight: $weight, baseExperience: $baseExperience, types: $types, stats: $stats, abilities: $abilities, sprites: $sprites)';
}


}

/// @nodoc
abstract mixin class $PokemonModelCopyWith<$Res>  {
  factory $PokemonModelCopyWith(PokemonModel value, $Res Function(PokemonModel) _then) = _$PokemonModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, int height, int weight,@JsonKey(name: 'base_experience') int baseExperience, List<PokemonTypeSlotModel> types, List<PokemonStatSlotModel> stats, List<PokemonAbilitySlotModel> abilities, SpritesModel? sprites
});


$SpritesModelCopyWith<$Res>? get sprites;

}
/// @nodoc
class _$PokemonModelCopyWithImpl<$Res>
    implements $PokemonModelCopyWith<$Res> {
  _$PokemonModelCopyWithImpl(this._self, this._then);

  final PokemonModel _self;
  final $Res Function(PokemonModel) _then;

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? baseExperience = null,Object? types = null,Object? stats = null,Object? abilities = null,Object? sprites = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,baseExperience: null == baseExperience ? _self.baseExperience : baseExperience // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonTypeSlotModel>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStatSlotModel>,abilities: null == abilities ? _self.abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<PokemonAbilitySlotModel>,sprites: freezed == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as SpritesModel?,
  ));
}
/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpritesModelCopyWith<$Res>? get sprites {
    if (_self.sprites == null) {
    return null;
  }

  return $SpritesModelCopyWith<$Res>(_self.sprites!, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonModel].
extension PokemonModelPatterns on PokemonModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight, @JsonKey(name: 'base_experience')  int baseExperience,  List<PokemonTypeSlotModel> types,  List<PokemonStatSlotModel> stats,  List<PokemonAbilitySlotModel> abilities,  SpritesModel? sprites)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.baseExperience,_that.types,_that.stats,_that.abilities,_that.sprites);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int height,  int weight, @JsonKey(name: 'base_experience')  int baseExperience,  List<PokemonTypeSlotModel> types,  List<PokemonStatSlotModel> stats,  List<PokemonAbilitySlotModel> abilities,  SpritesModel? sprites)  $default,) {final _that = this;
switch (_that) {
case _PokemonModel():
return $default(_that.id,_that.name,_that.height,_that.weight,_that.baseExperience,_that.types,_that.stats,_that.abilities,_that.sprites);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int height,  int weight, @JsonKey(name: 'base_experience')  int baseExperience,  List<PokemonTypeSlotModel> types,  List<PokemonStatSlotModel> stats,  List<PokemonAbilitySlotModel> abilities,  SpritesModel? sprites)?  $default,) {final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that.id,_that.name,_that.height,_that.weight,_that.baseExperience,_that.types,_that.stats,_that.abilities,_that.sprites);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonModel extends PokemonModel {
  const _PokemonModel({required this.id, required this.name, required this.height, required this.weight, @JsonKey(name: 'base_experience') this.baseExperience = 0, final  List<PokemonTypeSlotModel> types = const [], final  List<PokemonStatSlotModel> stats = const [], final  List<PokemonAbilitySlotModel> abilities = const [], this.sprites}): _types = types,_stats = stats,_abilities = abilities,super._();
  factory _PokemonModel.fromJson(Map<String, dynamic> json) => _$PokemonModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  int height;
@override final  int weight;
@override@JsonKey(name: 'base_experience') final  int baseExperience;
 final  List<PokemonTypeSlotModel> _types;
@override@JsonKey() List<PokemonTypeSlotModel> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<PokemonStatSlotModel> _stats;
@override@JsonKey() List<PokemonStatSlotModel> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}

 final  List<PokemonAbilitySlotModel> _abilities;
@override@JsonKey() List<PokemonAbilitySlotModel> get abilities {
  if (_abilities is EqualUnmodifiableListView) return _abilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abilities);
}

@override final  SpritesModel? sprites;

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonModelCopyWith<_PokemonModel> get copyWith => __$PokemonModelCopyWithImpl<_PokemonModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.baseExperience, baseExperience) || other.baseExperience == baseExperience)&&const DeepCollectionEquality().equals(other._types, _types)&&const DeepCollectionEquality().equals(other._stats, _stats)&&const DeepCollectionEquality().equals(other._abilities, _abilities)&&(identical(other.sprites, sprites) || other.sprites == sprites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,height,weight,baseExperience,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_stats),const DeepCollectionEquality().hash(_abilities),sprites);

@override
String toString() {
  return 'PokemonModel(id: $id, name: $name, height: $height, weight: $weight, baseExperience: $baseExperience, types: $types, stats: $stats, abilities: $abilities, sprites: $sprites)';
}


}

/// @nodoc
abstract mixin class _$PokemonModelCopyWith<$Res> implements $PokemonModelCopyWith<$Res> {
  factory _$PokemonModelCopyWith(_PokemonModel value, $Res Function(_PokemonModel) _then) = __$PokemonModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int height, int weight,@JsonKey(name: 'base_experience') int baseExperience, List<PokemonTypeSlotModel> types, List<PokemonStatSlotModel> stats, List<PokemonAbilitySlotModel> abilities, SpritesModel? sprites
});


@override $SpritesModelCopyWith<$Res>? get sprites;

}
/// @nodoc
class __$PokemonModelCopyWithImpl<$Res>
    implements _$PokemonModelCopyWith<$Res> {
  __$PokemonModelCopyWithImpl(this._self, this._then);

  final _PokemonModel _self;
  final $Res Function(_PokemonModel) _then;

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? height = null,Object? weight = null,Object? baseExperience = null,Object? types = null,Object? stats = null,Object? abilities = null,Object? sprites = freezed,}) {
  return _then(_PokemonModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,baseExperience: null == baseExperience ? _self.baseExperience : baseExperience // ignore: cast_nullable_to_non_nullable
as int,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonTypeSlotModel>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStatSlotModel>,abilities: null == abilities ? _self._abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<PokemonAbilitySlotModel>,sprites: freezed == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as SpritesModel?,
  ));
}

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpritesModelCopyWith<$Res>? get sprites {
    if (_self.sprites == null) {
    return null;
  }

  return $SpritesModelCopyWith<$Res>(_self.sprites!, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}


/// @nodoc
mixin _$PokemonTypeSlotModel {

 int get slot; PokemonTypeModel get type;
/// Create a copy of PokemonTypeSlotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonTypeSlotModelCopyWith<PokemonTypeSlotModel> get copyWith => _$PokemonTypeSlotModelCopyWithImpl<PokemonTypeSlotModel>(this as PokemonTypeSlotModel, _$identity);

  /// Serializes this PokemonTypeSlotModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonTypeSlotModel&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slot,type);

@override
String toString() {
  return 'PokemonTypeSlotModel(slot: $slot, type: $type)';
}


}

/// @nodoc
abstract mixin class $PokemonTypeSlotModelCopyWith<$Res>  {
  factory $PokemonTypeSlotModelCopyWith(PokemonTypeSlotModel value, $Res Function(PokemonTypeSlotModel) _then) = _$PokemonTypeSlotModelCopyWithImpl;
@useResult
$Res call({
 int slot, PokemonTypeModel type
});


$PokemonTypeModelCopyWith<$Res> get type;

}
/// @nodoc
class _$PokemonTypeSlotModelCopyWithImpl<$Res>
    implements $PokemonTypeSlotModelCopyWith<$Res> {
  _$PokemonTypeSlotModelCopyWithImpl(this._self, this._then);

  final PokemonTypeSlotModel _self;
  final $Res Function(PokemonTypeSlotModel) _then;

/// Create a copy of PokemonTypeSlotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slot = null,Object? type = null,}) {
  return _then(_self.copyWith(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PokemonTypeModel,
  ));
}
/// Create a copy of PokemonTypeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonTypeModelCopyWith<$Res> get type {
  
  return $PokemonTypeModelCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonTypeSlotModel].
extension PokemonTypeSlotModelPatterns on PokemonTypeSlotModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonTypeSlotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonTypeSlotModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonTypeSlotModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeSlotModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonTypeSlotModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeSlotModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int slot,  PokemonTypeModel type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonTypeSlotModel() when $default != null:
return $default(_that.slot,_that.type);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int slot,  PokemonTypeModel type)  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeSlotModel():
return $default(_that.slot,_that.type);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int slot,  PokemonTypeModel type)?  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeSlotModel() when $default != null:
return $default(_that.slot,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonTypeSlotModel implements PokemonTypeSlotModel {
  const _PokemonTypeSlotModel({required this.slot, required this.type});
  factory _PokemonTypeSlotModel.fromJson(Map<String, dynamic> json) => _$PokemonTypeSlotModelFromJson(json);

@override final  int slot;
@override final  PokemonTypeModel type;

/// Create a copy of PokemonTypeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonTypeSlotModelCopyWith<_PokemonTypeSlotModel> get copyWith => __$PokemonTypeSlotModelCopyWithImpl<_PokemonTypeSlotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonTypeSlotModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonTypeSlotModel&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slot,type);

@override
String toString() {
  return 'PokemonTypeSlotModel(slot: $slot, type: $type)';
}


}

/// @nodoc
abstract mixin class _$PokemonTypeSlotModelCopyWith<$Res> implements $PokemonTypeSlotModelCopyWith<$Res> {
  factory _$PokemonTypeSlotModelCopyWith(_PokemonTypeSlotModel value, $Res Function(_PokemonTypeSlotModel) _then) = __$PokemonTypeSlotModelCopyWithImpl;
@override @useResult
$Res call({
 int slot, PokemonTypeModel type
});


@override $PokemonTypeModelCopyWith<$Res> get type;

}
/// @nodoc
class __$PokemonTypeSlotModelCopyWithImpl<$Res>
    implements _$PokemonTypeSlotModelCopyWith<$Res> {
  __$PokemonTypeSlotModelCopyWithImpl(this._self, this._then);

  final _PokemonTypeSlotModel _self;
  final $Res Function(_PokemonTypeSlotModel) _then;

/// Create a copy of PokemonTypeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slot = null,Object? type = null,}) {
  return _then(_PokemonTypeSlotModel(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PokemonTypeModel,
  ));
}

/// Create a copy of PokemonTypeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonTypeModelCopyWith<$Res> get type {
  
  return $PokemonTypeModelCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}


/// @nodoc
mixin _$PokemonTypeModel {

 String get name; String get url;
/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonTypeModelCopyWith<PokemonTypeModel> get copyWith => _$PokemonTypeModelCopyWithImpl<PokemonTypeModel>(this as PokemonTypeModel, _$identity);

  /// Serializes this PokemonTypeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonTypeModel&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonTypeModel(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class $PokemonTypeModelCopyWith<$Res>  {
  factory $PokemonTypeModelCopyWith(PokemonTypeModel value, $Res Function(PokemonTypeModel) _then) = _$PokemonTypeModelCopyWithImpl;
@useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class _$PokemonTypeModelCopyWithImpl<$Res>
    implements $PokemonTypeModelCopyWith<$Res> {
  _$PokemonTypeModelCopyWithImpl(this._self, this._then);

  final PokemonTypeModel _self;
  final $Res Function(PokemonTypeModel) _then;

/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonTypeModel].
extension PokemonTypeModelPatterns on PokemonTypeModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonTypeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonTypeModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonTypeModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that.name,_that.url);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String url)  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeModel():
return $default(_that.name,_that.url);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String url)?  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that.name,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonTypeModel implements PokemonTypeModel {
  const _PokemonTypeModel({required this.name, required this.url});
  factory _PokemonTypeModel.fromJson(Map<String, dynamic> json) => _$PokemonTypeModelFromJson(json);

@override final  String name;
@override final  String url;

/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonTypeModelCopyWith<_PokemonTypeModel> get copyWith => __$PokemonTypeModelCopyWithImpl<_PokemonTypeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonTypeModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonTypeModel&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonTypeModel(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class _$PokemonTypeModelCopyWith<$Res> implements $PokemonTypeModelCopyWith<$Res> {
  factory _$PokemonTypeModelCopyWith(_PokemonTypeModel value, $Res Function(_PokemonTypeModel) _then) = __$PokemonTypeModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class __$PokemonTypeModelCopyWithImpl<$Res>
    implements _$PokemonTypeModelCopyWith<$Res> {
  __$PokemonTypeModelCopyWithImpl(this._self, this._then);

  final _PokemonTypeModel _self;
  final $Res Function(_PokemonTypeModel) _then;

/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,}) {
  return _then(_PokemonTypeModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PokemonStatSlotModel {

@JsonKey(name: 'base_stat') int get baseStat; PokemonStatModel get stat;
/// Create a copy of PokemonStatSlotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonStatSlotModelCopyWith<PokemonStatSlotModel> get copyWith => _$PokemonStatSlotModelCopyWithImpl<PokemonStatSlotModel>(this as PokemonStatSlotModel, _$identity);

  /// Serializes this PokemonStatSlotModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonStatSlotModel&&(identical(other.baseStat, baseStat) || other.baseStat == baseStat)&&(identical(other.stat, stat) || other.stat == stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseStat,stat);

@override
String toString() {
  return 'PokemonStatSlotModel(baseStat: $baseStat, stat: $stat)';
}


}

/// @nodoc
abstract mixin class $PokemonStatSlotModelCopyWith<$Res>  {
  factory $PokemonStatSlotModelCopyWith(PokemonStatSlotModel value, $Res Function(PokemonStatSlotModel) _then) = _$PokemonStatSlotModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'base_stat') int baseStat, PokemonStatModel stat
});


$PokemonStatModelCopyWith<$Res> get stat;

}
/// @nodoc
class _$PokemonStatSlotModelCopyWithImpl<$Res>
    implements $PokemonStatSlotModelCopyWith<$Res> {
  _$PokemonStatSlotModelCopyWithImpl(this._self, this._then);

  final PokemonStatSlotModel _self;
  final $Res Function(PokemonStatSlotModel) _then;

/// Create a copy of PokemonStatSlotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseStat = null,Object? stat = null,}) {
  return _then(_self.copyWith(
baseStat: null == baseStat ? _self.baseStat : baseStat // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as PokemonStatModel,
  ));
}
/// Create a copy of PokemonStatSlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonStatModelCopyWith<$Res> get stat {
  
  return $PokemonStatModelCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonStatSlotModel].
extension PokemonStatSlotModelPatterns on PokemonStatSlotModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonStatSlotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonStatSlotModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonStatSlotModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonStatSlotModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonStatSlotModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonStatSlotModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'base_stat')  int baseStat,  PokemonStatModel stat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonStatSlotModel() when $default != null:
return $default(_that.baseStat,_that.stat);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'base_stat')  int baseStat,  PokemonStatModel stat)  $default,) {final _that = this;
switch (_that) {
case _PokemonStatSlotModel():
return $default(_that.baseStat,_that.stat);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'base_stat')  int baseStat,  PokemonStatModel stat)?  $default,) {final _that = this;
switch (_that) {
case _PokemonStatSlotModel() when $default != null:
return $default(_that.baseStat,_that.stat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonStatSlotModel implements PokemonStatSlotModel {
  const _PokemonStatSlotModel({@JsonKey(name: 'base_stat') required this.baseStat, required this.stat});
  factory _PokemonStatSlotModel.fromJson(Map<String, dynamic> json) => _$PokemonStatSlotModelFromJson(json);

@override@JsonKey(name: 'base_stat') final  int baseStat;
@override final  PokemonStatModel stat;

/// Create a copy of PokemonStatSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonStatSlotModelCopyWith<_PokemonStatSlotModel> get copyWith => __$PokemonStatSlotModelCopyWithImpl<_PokemonStatSlotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonStatSlotModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonStatSlotModel&&(identical(other.baseStat, baseStat) || other.baseStat == baseStat)&&(identical(other.stat, stat) || other.stat == stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseStat,stat);

@override
String toString() {
  return 'PokemonStatSlotModel(baseStat: $baseStat, stat: $stat)';
}


}

/// @nodoc
abstract mixin class _$PokemonStatSlotModelCopyWith<$Res> implements $PokemonStatSlotModelCopyWith<$Res> {
  factory _$PokemonStatSlotModelCopyWith(_PokemonStatSlotModel value, $Res Function(_PokemonStatSlotModel) _then) = __$PokemonStatSlotModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'base_stat') int baseStat, PokemonStatModel stat
});


@override $PokemonStatModelCopyWith<$Res> get stat;

}
/// @nodoc
class __$PokemonStatSlotModelCopyWithImpl<$Res>
    implements _$PokemonStatSlotModelCopyWith<$Res> {
  __$PokemonStatSlotModelCopyWithImpl(this._self, this._then);

  final _PokemonStatSlotModel _self;
  final $Res Function(_PokemonStatSlotModel) _then;

/// Create a copy of PokemonStatSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseStat = null,Object? stat = null,}) {
  return _then(_PokemonStatSlotModel(
baseStat: null == baseStat ? _self.baseStat : baseStat // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as PokemonStatModel,
  ));
}

/// Create a copy of PokemonStatSlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonStatModelCopyWith<$Res> get stat {
  
  return $PokemonStatModelCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// @nodoc
mixin _$PokemonStatModel {

 String get name; String get url;
/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonStatModelCopyWith<PokemonStatModel> get copyWith => _$PokemonStatModelCopyWithImpl<PokemonStatModel>(this as PokemonStatModel, _$identity);

  /// Serializes this PokemonStatModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonStatModel&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonStatModel(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class $PokemonStatModelCopyWith<$Res>  {
  factory $PokemonStatModelCopyWith(PokemonStatModel value, $Res Function(PokemonStatModel) _then) = _$PokemonStatModelCopyWithImpl;
@useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class _$PokemonStatModelCopyWithImpl<$Res>
    implements $PokemonStatModelCopyWith<$Res> {
  _$PokemonStatModelCopyWithImpl(this._self, this._then);

  final PokemonStatModel _self;
  final $Res Function(PokemonStatModel) _then;

/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonStatModel].
extension PokemonStatModelPatterns on PokemonStatModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonStatModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonStatModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonStatModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonStatModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that.name,_that.url);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String url)  $default,) {final _that = this;
switch (_that) {
case _PokemonStatModel():
return $default(_that.name,_that.url);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String url)?  $default,) {final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that.name,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonStatModel implements PokemonStatModel {
  const _PokemonStatModel({required this.name, required this.url});
  factory _PokemonStatModel.fromJson(Map<String, dynamic> json) => _$PokemonStatModelFromJson(json);

@override final  String name;
@override final  String url;

/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonStatModelCopyWith<_PokemonStatModel> get copyWith => __$PokemonStatModelCopyWithImpl<_PokemonStatModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonStatModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonStatModel&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonStatModel(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class _$PokemonStatModelCopyWith<$Res> implements $PokemonStatModelCopyWith<$Res> {
  factory _$PokemonStatModelCopyWith(_PokemonStatModel value, $Res Function(_PokemonStatModel) _then) = __$PokemonStatModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class __$PokemonStatModelCopyWithImpl<$Res>
    implements _$PokemonStatModelCopyWith<$Res> {
  __$PokemonStatModelCopyWithImpl(this._self, this._then);

  final _PokemonStatModel _self;
  final $Res Function(_PokemonStatModel) _then;

/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,}) {
  return _then(_PokemonStatModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PokemonAbilitySlotModel {

 PokemonAbilityModel get ability;@JsonKey(name: 'is_hidden') bool get isHidden;
/// Create a copy of PokemonAbilitySlotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonAbilitySlotModelCopyWith<PokemonAbilitySlotModel> get copyWith => _$PokemonAbilitySlotModelCopyWithImpl<PokemonAbilitySlotModel>(this as PokemonAbilitySlotModel, _$identity);

  /// Serializes this PokemonAbilitySlotModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonAbilitySlotModel&&(identical(other.ability, ability) || other.ability == ability)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ability,isHidden);

@override
String toString() {
  return 'PokemonAbilitySlotModel(ability: $ability, isHidden: $isHidden)';
}


}

/// @nodoc
abstract mixin class $PokemonAbilitySlotModelCopyWith<$Res>  {
  factory $PokemonAbilitySlotModelCopyWith(PokemonAbilitySlotModel value, $Res Function(PokemonAbilitySlotModel) _then) = _$PokemonAbilitySlotModelCopyWithImpl;
@useResult
$Res call({
 PokemonAbilityModel ability,@JsonKey(name: 'is_hidden') bool isHidden
});


$PokemonAbilityModelCopyWith<$Res> get ability;

}
/// @nodoc
class _$PokemonAbilitySlotModelCopyWithImpl<$Res>
    implements $PokemonAbilitySlotModelCopyWith<$Res> {
  _$PokemonAbilitySlotModelCopyWithImpl(this._self, this._then);

  final PokemonAbilitySlotModel _self;
  final $Res Function(PokemonAbilitySlotModel) _then;

/// Create a copy of PokemonAbilitySlotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ability = null,Object? isHidden = null,}) {
  return _then(_self.copyWith(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as PokemonAbilityModel,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PokemonAbilitySlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonAbilityModelCopyWith<$Res> get ability {
  
  return $PokemonAbilityModelCopyWith<$Res>(_self.ability, (value) {
    return _then(_self.copyWith(ability: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonAbilitySlotModel].
extension PokemonAbilitySlotModelPatterns on PokemonAbilitySlotModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonAbilitySlotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonAbilitySlotModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonAbilitySlotModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonAbilitySlotModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonAbilitySlotModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonAbilitySlotModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PokemonAbilityModel ability, @JsonKey(name: 'is_hidden')  bool isHidden)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonAbilitySlotModel() when $default != null:
return $default(_that.ability,_that.isHidden);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PokemonAbilityModel ability, @JsonKey(name: 'is_hidden')  bool isHidden)  $default,) {final _that = this;
switch (_that) {
case _PokemonAbilitySlotModel():
return $default(_that.ability,_that.isHidden);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PokemonAbilityModel ability, @JsonKey(name: 'is_hidden')  bool isHidden)?  $default,) {final _that = this;
switch (_that) {
case _PokemonAbilitySlotModel() when $default != null:
return $default(_that.ability,_that.isHidden);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonAbilitySlotModel implements PokemonAbilitySlotModel {
  const _PokemonAbilitySlotModel({required this.ability, @JsonKey(name: 'is_hidden') this.isHidden = false});
  factory _PokemonAbilitySlotModel.fromJson(Map<String, dynamic> json) => _$PokemonAbilitySlotModelFromJson(json);

@override final  PokemonAbilityModel ability;
@override@JsonKey(name: 'is_hidden') final  bool isHidden;

/// Create a copy of PokemonAbilitySlotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonAbilitySlotModelCopyWith<_PokemonAbilitySlotModel> get copyWith => __$PokemonAbilitySlotModelCopyWithImpl<_PokemonAbilitySlotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonAbilitySlotModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonAbilitySlotModel&&(identical(other.ability, ability) || other.ability == ability)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ability,isHidden);

@override
String toString() {
  return 'PokemonAbilitySlotModel(ability: $ability, isHidden: $isHidden)';
}


}

/// @nodoc
abstract mixin class _$PokemonAbilitySlotModelCopyWith<$Res> implements $PokemonAbilitySlotModelCopyWith<$Res> {
  factory _$PokemonAbilitySlotModelCopyWith(_PokemonAbilitySlotModel value, $Res Function(_PokemonAbilitySlotModel) _then) = __$PokemonAbilitySlotModelCopyWithImpl;
@override @useResult
$Res call({
 PokemonAbilityModel ability,@JsonKey(name: 'is_hidden') bool isHidden
});


@override $PokemonAbilityModelCopyWith<$Res> get ability;

}
/// @nodoc
class __$PokemonAbilitySlotModelCopyWithImpl<$Res>
    implements _$PokemonAbilitySlotModelCopyWith<$Res> {
  __$PokemonAbilitySlotModelCopyWithImpl(this._self, this._then);

  final _PokemonAbilitySlotModel _self;
  final $Res Function(_PokemonAbilitySlotModel) _then;

/// Create a copy of PokemonAbilitySlotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ability = null,Object? isHidden = null,}) {
  return _then(_PokemonAbilitySlotModel(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as PokemonAbilityModel,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PokemonAbilitySlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonAbilityModelCopyWith<$Res> get ability {
  
  return $PokemonAbilityModelCopyWith<$Res>(_self.ability, (value) {
    return _then(_self.copyWith(ability: value));
  });
}
}


/// @nodoc
mixin _$PokemonAbilityModel {

 String get name; String get url;
/// Create a copy of PokemonAbilityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonAbilityModelCopyWith<PokemonAbilityModel> get copyWith => _$PokemonAbilityModelCopyWithImpl<PokemonAbilityModel>(this as PokemonAbilityModel, _$identity);

  /// Serializes this PokemonAbilityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonAbilityModel&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonAbilityModel(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class $PokemonAbilityModelCopyWith<$Res>  {
  factory $PokemonAbilityModelCopyWith(PokemonAbilityModel value, $Res Function(PokemonAbilityModel) _then) = _$PokemonAbilityModelCopyWithImpl;
@useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class _$PokemonAbilityModelCopyWithImpl<$Res>
    implements $PokemonAbilityModelCopyWith<$Res> {
  _$PokemonAbilityModelCopyWithImpl(this._self, this._then);

  final PokemonAbilityModel _self;
  final $Res Function(PokemonAbilityModel) _then;

/// Create a copy of PokemonAbilityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonAbilityModel].
extension PokemonAbilityModelPatterns on PokemonAbilityModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonAbilityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonAbilityModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonAbilityModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonAbilityModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonAbilityModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonAbilityModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonAbilityModel() when $default != null:
return $default(_that.name,_that.url);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String url)  $default,) {final _that = this;
switch (_that) {
case _PokemonAbilityModel():
return $default(_that.name,_that.url);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String url)?  $default,) {final _that = this;
switch (_that) {
case _PokemonAbilityModel() when $default != null:
return $default(_that.name,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonAbilityModel implements PokemonAbilityModel {
  const _PokemonAbilityModel({required this.name, required this.url});
  factory _PokemonAbilityModel.fromJson(Map<String, dynamic> json) => _$PokemonAbilityModelFromJson(json);

@override final  String name;
@override final  String url;

/// Create a copy of PokemonAbilityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonAbilityModelCopyWith<_PokemonAbilityModel> get copyWith => __$PokemonAbilityModelCopyWithImpl<_PokemonAbilityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonAbilityModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonAbilityModel&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url);

@override
String toString() {
  return 'PokemonAbilityModel(name: $name, url: $url)';
}


}

/// @nodoc
abstract mixin class _$PokemonAbilityModelCopyWith<$Res> implements $PokemonAbilityModelCopyWith<$Res> {
  factory _$PokemonAbilityModelCopyWith(_PokemonAbilityModel value, $Res Function(_PokemonAbilityModel) _then) = __$PokemonAbilityModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String url
});




}
/// @nodoc
class __$PokemonAbilityModelCopyWithImpl<$Res>
    implements _$PokemonAbilityModelCopyWith<$Res> {
  __$PokemonAbilityModelCopyWithImpl(this._self, this._then);

  final _PokemonAbilityModel _self;
  final $Res Function(_PokemonAbilityModel) _then;

/// Create a copy of PokemonAbilityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,}) {
  return _then(_PokemonAbilityModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SpritesModel {

@JsonKey(name: 'front_default') String? get frontDefault; SpritesOtherModel? get other;
/// Create a copy of SpritesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpritesModelCopyWith<SpritesModel> get copyWith => _$SpritesModelCopyWithImpl<SpritesModel>(this as SpritesModel, _$identity);

  /// Serializes this SpritesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpritesModel&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault)&&(identical(other.other, this.other) || other.other == this.other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,frontDefault,other);

@override
String toString() {
  return 'SpritesModel(frontDefault: $frontDefault, other: $other)';
}


}

/// @nodoc
abstract mixin class $SpritesModelCopyWith<$Res>  {
  factory $SpritesModelCopyWith(SpritesModel value, $Res Function(SpritesModel) _then) = _$SpritesModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault, SpritesOtherModel? other
});


$SpritesOtherModelCopyWith<$Res>? get other;

}
/// @nodoc
class _$SpritesModelCopyWithImpl<$Res>
    implements $SpritesModelCopyWith<$Res> {
  _$SpritesModelCopyWithImpl(this._self, this._then);

  final SpritesModel _self;
  final $Res Function(SpritesModel) _then;

/// Create a copy of SpritesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontDefault = freezed,Object? other = freezed,}) {
  return _then(_self.copyWith(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as SpritesOtherModel?,
  ));
}
/// Create a copy of SpritesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpritesOtherModelCopyWith<$Res>? get other {
    if (_self.other == null) {
    return null;
  }

  return $SpritesOtherModelCopyWith<$Res>(_self.other!, (value) {
    return _then(_self.copyWith(other: value));
  });
}
}


/// Adds pattern-matching-related methods to [SpritesModel].
extension SpritesModelPatterns on SpritesModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpritesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpritesModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpritesModel value)  $default,){
final _that = this;
switch (_that) {
case _SpritesModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpritesModel value)?  $default,){
final _that = this;
switch (_that) {
case _SpritesModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault,  SpritesOtherModel? other)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpritesModel() when $default != null:
return $default(_that.frontDefault,_that.other);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault,  SpritesOtherModel? other)  $default,) {final _that = this;
switch (_that) {
case _SpritesModel():
return $default(_that.frontDefault,_that.other);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'front_default')  String? frontDefault,  SpritesOtherModel? other)?  $default,) {final _that = this;
switch (_that) {
case _SpritesModel() when $default != null:
return $default(_that.frontDefault,_that.other);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpritesModel implements SpritesModel {
  const _SpritesModel({@JsonKey(name: 'front_default') this.frontDefault, this.other});
  factory _SpritesModel.fromJson(Map<String, dynamic> json) => _$SpritesModelFromJson(json);

@override@JsonKey(name: 'front_default') final  String? frontDefault;
@override final  SpritesOtherModel? other;

/// Create a copy of SpritesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpritesModelCopyWith<_SpritesModel> get copyWith => __$SpritesModelCopyWithImpl<_SpritesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpritesModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpritesModel&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault)&&(identical(other.other, this.other) || other.other == this.other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,frontDefault,other);

@override
String toString() {
  return 'SpritesModel(frontDefault: $frontDefault, other: $other)';
}


}

/// @nodoc
abstract mixin class _$SpritesModelCopyWith<$Res> implements $SpritesModelCopyWith<$Res> {
  factory _$SpritesModelCopyWith(_SpritesModel value, $Res Function(_SpritesModel) _then) = __$SpritesModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault, SpritesOtherModel? other
});


@override $SpritesOtherModelCopyWith<$Res>? get other;

}
/// @nodoc
class __$SpritesModelCopyWithImpl<$Res>
    implements _$SpritesModelCopyWith<$Res> {
  __$SpritesModelCopyWithImpl(this._self, this._then);

  final _SpritesModel _self;
  final $Res Function(_SpritesModel) _then;

/// Create a copy of SpritesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontDefault = freezed,Object? other = freezed,}) {
  return _then(_SpritesModel(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as SpritesOtherModel?,
  ));
}

/// Create a copy of SpritesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpritesOtherModelCopyWith<$Res>? get other {
    if (_self.other == null) {
    return null;
  }

  return $SpritesOtherModelCopyWith<$Res>(_self.other!, (value) {
    return _then(_self.copyWith(other: value));
  });
}
}


/// @nodoc
mixin _$SpritesOtherModel {

@JsonKey(name: 'official-artwork') OfficialArtworkModel? get officialArtwork;
/// Create a copy of SpritesOtherModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpritesOtherModelCopyWith<SpritesOtherModel> get copyWith => _$SpritesOtherModelCopyWithImpl<SpritesOtherModel>(this as SpritesOtherModel, _$identity);

  /// Serializes this SpritesOtherModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpritesOtherModel&&(identical(other.officialArtwork, officialArtwork) || other.officialArtwork == officialArtwork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,officialArtwork);

@override
String toString() {
  return 'SpritesOtherModel(officialArtwork: $officialArtwork)';
}


}

/// @nodoc
abstract mixin class $SpritesOtherModelCopyWith<$Res>  {
  factory $SpritesOtherModelCopyWith(SpritesOtherModel value, $Res Function(SpritesOtherModel) _then) = _$SpritesOtherModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'official-artwork') OfficialArtworkModel? officialArtwork
});


$OfficialArtworkModelCopyWith<$Res>? get officialArtwork;

}
/// @nodoc
class _$SpritesOtherModelCopyWithImpl<$Res>
    implements $SpritesOtherModelCopyWith<$Res> {
  _$SpritesOtherModelCopyWithImpl(this._self, this._then);

  final SpritesOtherModel _self;
  final $Res Function(SpritesOtherModel) _then;

/// Create a copy of SpritesOtherModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? officialArtwork = freezed,}) {
  return _then(_self.copyWith(
officialArtwork: freezed == officialArtwork ? _self.officialArtwork : officialArtwork // ignore: cast_nullable_to_non_nullable
as OfficialArtworkModel?,
  ));
}
/// Create a copy of SpritesOtherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficialArtworkModelCopyWith<$Res>? get officialArtwork {
    if (_self.officialArtwork == null) {
    return null;
  }

  return $OfficialArtworkModelCopyWith<$Res>(_self.officialArtwork!, (value) {
    return _then(_self.copyWith(officialArtwork: value));
  });
}
}


/// Adds pattern-matching-related methods to [SpritesOtherModel].
extension SpritesOtherModelPatterns on SpritesOtherModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpritesOtherModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpritesOtherModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpritesOtherModel value)  $default,){
final _that = this;
switch (_that) {
case _SpritesOtherModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpritesOtherModel value)?  $default,){
final _that = this;
switch (_that) {
case _SpritesOtherModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'official-artwork')  OfficialArtworkModel? officialArtwork)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpritesOtherModel() when $default != null:
return $default(_that.officialArtwork);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'official-artwork')  OfficialArtworkModel? officialArtwork)  $default,) {final _that = this;
switch (_that) {
case _SpritesOtherModel():
return $default(_that.officialArtwork);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'official-artwork')  OfficialArtworkModel? officialArtwork)?  $default,) {final _that = this;
switch (_that) {
case _SpritesOtherModel() when $default != null:
return $default(_that.officialArtwork);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpritesOtherModel implements SpritesOtherModel {
  const _SpritesOtherModel({@JsonKey(name: 'official-artwork') this.officialArtwork});
  factory _SpritesOtherModel.fromJson(Map<String, dynamic> json) => _$SpritesOtherModelFromJson(json);

@override@JsonKey(name: 'official-artwork') final  OfficialArtworkModel? officialArtwork;

/// Create a copy of SpritesOtherModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpritesOtherModelCopyWith<_SpritesOtherModel> get copyWith => __$SpritesOtherModelCopyWithImpl<_SpritesOtherModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpritesOtherModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpritesOtherModel&&(identical(other.officialArtwork, officialArtwork) || other.officialArtwork == officialArtwork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,officialArtwork);

@override
String toString() {
  return 'SpritesOtherModel(officialArtwork: $officialArtwork)';
}


}

/// @nodoc
abstract mixin class _$SpritesOtherModelCopyWith<$Res> implements $SpritesOtherModelCopyWith<$Res> {
  factory _$SpritesOtherModelCopyWith(_SpritesOtherModel value, $Res Function(_SpritesOtherModel) _then) = __$SpritesOtherModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'official-artwork') OfficialArtworkModel? officialArtwork
});


@override $OfficialArtworkModelCopyWith<$Res>? get officialArtwork;

}
/// @nodoc
class __$SpritesOtherModelCopyWithImpl<$Res>
    implements _$SpritesOtherModelCopyWith<$Res> {
  __$SpritesOtherModelCopyWithImpl(this._self, this._then);

  final _SpritesOtherModel _self;
  final $Res Function(_SpritesOtherModel) _then;

/// Create a copy of SpritesOtherModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? officialArtwork = freezed,}) {
  return _then(_SpritesOtherModel(
officialArtwork: freezed == officialArtwork ? _self.officialArtwork : officialArtwork // ignore: cast_nullable_to_non_nullable
as OfficialArtworkModel?,
  ));
}

/// Create a copy of SpritesOtherModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficialArtworkModelCopyWith<$Res>? get officialArtwork {
    if (_self.officialArtwork == null) {
    return null;
  }

  return $OfficialArtworkModelCopyWith<$Res>(_self.officialArtwork!, (value) {
    return _then(_self.copyWith(officialArtwork: value));
  });
}
}


/// @nodoc
mixin _$OfficialArtworkModel {

@JsonKey(name: 'front_default') String? get frontDefault;
/// Create a copy of OfficialArtworkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficialArtworkModelCopyWith<OfficialArtworkModel> get copyWith => _$OfficialArtworkModelCopyWithImpl<OfficialArtworkModel>(this as OfficialArtworkModel, _$identity);

  /// Serializes this OfficialArtworkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficialArtworkModel&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,frontDefault);

@override
String toString() {
  return 'OfficialArtworkModel(frontDefault: $frontDefault)';
}


}

/// @nodoc
abstract mixin class $OfficialArtworkModelCopyWith<$Res>  {
  factory $OfficialArtworkModelCopyWith(OfficialArtworkModel value, $Res Function(OfficialArtworkModel) _then) = _$OfficialArtworkModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault
});




}
/// @nodoc
class _$OfficialArtworkModelCopyWithImpl<$Res>
    implements $OfficialArtworkModelCopyWith<$Res> {
  _$OfficialArtworkModelCopyWithImpl(this._self, this._then);

  final OfficialArtworkModel _self;
  final $Res Function(OfficialArtworkModel) _then;

/// Create a copy of OfficialArtworkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontDefault = freezed,}) {
  return _then(_self.copyWith(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OfficialArtworkModel].
extension OfficialArtworkModelPatterns on OfficialArtworkModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfficialArtworkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfficialArtworkModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfficialArtworkModel value)  $default,){
final _that = this;
switch (_that) {
case _OfficialArtworkModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfficialArtworkModel value)?  $default,){
final _that = this;
switch (_that) {
case _OfficialArtworkModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfficialArtworkModel() when $default != null:
return $default(_that.frontDefault);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault)  $default,) {final _that = this;
switch (_that) {
case _OfficialArtworkModel():
return $default(_that.frontDefault);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'front_default')  String? frontDefault)?  $default,) {final _that = this;
switch (_that) {
case _OfficialArtworkModel() when $default != null:
return $default(_that.frontDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfficialArtworkModel implements OfficialArtworkModel {
  const _OfficialArtworkModel({@JsonKey(name: 'front_default') this.frontDefault});
  factory _OfficialArtworkModel.fromJson(Map<String, dynamic> json) => _$OfficialArtworkModelFromJson(json);

@override@JsonKey(name: 'front_default') final  String? frontDefault;

/// Create a copy of OfficialArtworkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfficialArtworkModelCopyWith<_OfficialArtworkModel> get copyWith => __$OfficialArtworkModelCopyWithImpl<_OfficialArtworkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfficialArtworkModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfficialArtworkModel&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,frontDefault);

@override
String toString() {
  return 'OfficialArtworkModel(frontDefault: $frontDefault)';
}


}

/// @nodoc
abstract mixin class _$OfficialArtworkModelCopyWith<$Res> implements $OfficialArtworkModelCopyWith<$Res> {
  factory _$OfficialArtworkModelCopyWith(_OfficialArtworkModel value, $Res Function(_OfficialArtworkModel) _then) = __$OfficialArtworkModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault
});




}
/// @nodoc
class __$OfficialArtworkModelCopyWithImpl<$Res>
    implements _$OfficialArtworkModelCopyWith<$Res> {
  __$OfficialArtworkModelCopyWithImpl(this._self, this._then);

  final _OfficialArtworkModel _self;
  final $Res Function(_OfficialArtworkModel) _then;

/// Create a copy of OfficialArtworkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontDefault = freezed,}) {
  return _then(_OfficialArtworkModel(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
