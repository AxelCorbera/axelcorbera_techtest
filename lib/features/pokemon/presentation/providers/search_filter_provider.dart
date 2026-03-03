import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_filter_provider.g.dart';

// ─── Search Query Provider ────────────────────────────────────────────────────

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void update(String query) => state = query.toLowerCase().trim();

  void clear() => state = '';
}

// ─── Type Filter Provider ─────────────────────────────────────────────────────

@riverpod
class TypeFilter extends _$TypeFilter {
  @override
  String? build() => null; // null quiere decir "todos los tipos"

  void apply(String? type) => state = type;

  void clear() => state = null;
}

// ─── Locale Provider ──────────────────────────────────────────────────────────

@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  @override
  String build() => 'es'; // Español por defecto

  void set(String locale) => state = locale;
}
