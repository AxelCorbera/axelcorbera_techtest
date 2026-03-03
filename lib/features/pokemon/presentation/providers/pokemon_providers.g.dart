// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dio)
final dioProvider = DioProvider._();

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'6ce29c414410d27133e0cbe3fbe09d5ff949991b';

@ProviderFor(pokemonRemoteDataSource)
final pokemonRemoteDataSourceProvider = PokemonRemoteDataSourceProvider._();

final class PokemonRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          PokemonRemoteDataSource,
          PokemonRemoteDataSource,
          PokemonRemoteDataSource
        >
    with $Provider<PokemonRemoteDataSource> {
  PokemonRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<PokemonRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PokemonRemoteDataSource create(Ref ref) {
    return pokemonRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PokemonRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PokemonRemoteDataSource>(value),
    );
  }
}

String _$pokemonRemoteDataSourceHash() =>
    r'a7f5cf5e6cb7e506657cfa983756637f0f155570';

@ProviderFor(pokemonRepository)
final pokemonRepositoryProvider = PokemonRepositoryProvider._();

final class PokemonRepositoryProvider
    extends
        $FunctionalProvider<
          PokemonRepository,
          PokemonRepository,
          PokemonRepository
        >
    with $Provider<PokemonRepository> {
  PokemonRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonRepositoryHash();

  @$internal
  @override
  $ProviderElement<PokemonRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PokemonRepository create(Ref ref) {
    return pokemonRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PokemonRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PokemonRepository>(value),
    );
  }
}

String _$pokemonRepositoryHash() => r'9a9e0ec92dacaabe05ade8495ed4f5c2d5373460';

@ProviderFor(getPokemonListUseCase)
final getPokemonListUseCaseProvider = GetPokemonListUseCaseProvider._();

final class GetPokemonListUseCaseProvider
    extends
        $FunctionalProvider<
          GetPokemonListUseCase,
          GetPokemonListUseCase,
          GetPokemonListUseCase
        >
    with $Provider<GetPokemonListUseCase> {
  GetPokemonListUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getPokemonListUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getPokemonListUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetPokemonListUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetPokemonListUseCase create(Ref ref) {
    return getPokemonListUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetPokemonListUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetPokemonListUseCase>(value),
    );
  }
}

String _$getPokemonListUseCaseHash() =>
    r'af38cd063f88696873902652721dff7e0c1d9709';

@ProviderFor(getPokemonDetailUseCase)
final getPokemonDetailUseCaseProvider = GetPokemonDetailUseCaseProvider._();

final class GetPokemonDetailUseCaseProvider
    extends
        $FunctionalProvider<
          GetPokemonDetailUseCase,
          GetPokemonDetailUseCase,
          GetPokemonDetailUseCase
        >
    with $Provider<GetPokemonDetailUseCase> {
  GetPokemonDetailUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getPokemonDetailUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getPokemonDetailUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetPokemonDetailUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetPokemonDetailUseCase create(Ref ref) {
    return getPokemonDetailUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetPokemonDetailUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetPokemonDetailUseCase>(value),
    );
  }
}

String _$getPokemonDetailUseCaseHash() =>
    r'71519732134886499981bc4ef4e6c0665a3d7661';

@ProviderFor(getPokemonSpeciesUseCase)
final getPokemonSpeciesUseCaseProvider = GetPokemonSpeciesUseCaseProvider._();

final class GetPokemonSpeciesUseCaseProvider
    extends
        $FunctionalProvider<
          GetPokemonSpeciesUseCase,
          GetPokemonSpeciesUseCase,
          GetPokemonSpeciesUseCase
        >
    with $Provider<GetPokemonSpeciesUseCase> {
  GetPokemonSpeciesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getPokemonSpeciesUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getPokemonSpeciesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetPokemonSpeciesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetPokemonSpeciesUseCase create(Ref ref) {
    return getPokemonSpeciesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetPokemonSpeciesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetPokemonSpeciesUseCase>(value),
    );
  }
}

String _$getPokemonSpeciesUseCaseHash() =>
    r'fec2b3155e4a4386399d456958de28f2453669b2';

@ProviderFor(getPokemonWeaknessesUseCase)
final getPokemonWeaknessesUseCaseProvider =
    GetPokemonWeaknessesUseCaseProvider._();

final class GetPokemonWeaknessesUseCaseProvider
    extends
        $FunctionalProvider<
          GetPokemonWeaknessesUseCase,
          GetPokemonWeaknessesUseCase,
          GetPokemonWeaknessesUseCase
        >
    with $Provider<GetPokemonWeaknessesUseCase> {
  GetPokemonWeaknessesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getPokemonWeaknessesUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getPokemonWeaknessesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetPokemonWeaknessesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetPokemonWeaknessesUseCase create(Ref ref) {
    return getPokemonWeaknessesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetPokemonWeaknessesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetPokemonWeaknessesUseCase>(value),
    );
  }
}

String _$getPokemonWeaknessesUseCaseHash() =>
    r'39c120a590cd12312733f2cef7ca9024fb9cc99d';
