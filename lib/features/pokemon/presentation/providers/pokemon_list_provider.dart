import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/pokemon_entity.dart';
import '../../domain/entities/pokemon_list_item_entity.dart';
import 'pokemon_providers.dart';

part 'pokemon_list_provider.g.dart';

// ─── List State ──────────────────────────────────────────────────────────────

/// Mantiene el estado completo de la lista de Pokémon cargada en bloque.
class PokemonListState {
  const PokemonListState({
    this.items = const [],
    this.isLoading = false,
    this.error,
  });

  final List<PokemonListItemEntity> items;
  final bool isLoading;
  final String? error;

  PokemonListState copyWith({
    List<PokemonListItemEntity>? items,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) => PokemonListState(
    items: items ?? this.items,
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : (error ?? this.error),
  );
}

// ─── Notifier ────────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
class PokemonList extends _$PokemonList {
  @override
  PokemonListState build() => const PokemonListState();

  /// Carga todos los Pokémon de una sola vez (prefetchLimit).
  /// Llamado desde SplashScreen; idempotente si ya está en curso.
  Future<void> loadAll() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final useCase = ref.read(getPokemonListUseCaseProvider);
      final items = await useCase(limit: ApiConstants.prefetchLimit, offset: 0);
      state = state.copyWith(items: items, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

// ─── Detail Provider ──────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Future<PokemonEntity> pokemonDetail(Ref ref, String name) async {
  final useCase = ref.watch(getPokemonDetailUseCaseProvider);
  return useCase(name);
}
