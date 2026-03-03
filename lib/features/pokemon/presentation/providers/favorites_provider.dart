import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';

part 'favorites_provider.g.dart';

// SharedPreferences Provider ──────────────────────────────────────────────

@Riverpod(keepAlive: true)
Future<SharedPreferences> sharedPreferences(Ref ref) =>
    SharedPreferences.getInstance();

// ─── Favorites Notifier ──────────────────────────────────────────────────────

/// Gestiona la lista persistente de nombres de Pokémon favoritos.
/// Se almacenan de forma local usando SharedPreferences.
@riverpod
class Favorites extends _$Favorites {
  @override
  Future<Set<String>> build() async {
    final prefs = await ref.watch(sharedPreferencesProvider.future);
    final stored = prefs.getStringList(AppConstants.favoritesKey) ?? [];
    return Set<String>.from(stored);
  }

  Future<void> toggle(String name) async {
    final current = await future;
    final prefs = await ref.read(sharedPreferencesProvider.future);
    final updated = Set<String>.from(current);
    if (updated.contains(name)) {
      updated.remove(name);
    } else {
      updated.add(name);
    }
    await prefs.setStringList(AppConstants.favoritesKey, updated.toList());
    state = AsyncData(updated);
  }

  bool isFavorite(String name) {
    return state.value?.contains(name) ?? false;
  }
}
