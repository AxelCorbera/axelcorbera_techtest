import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/pokemon/presentation/providers/search_filter_provider.dart';
import 'l10n/app_localizations.dart';
import 'router/app_router.dart';

/// Widget raíz de la aplicación.
class PokeDexApp extends ConsumerWidget {
  const PokeDexApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localeName = ref.watch(localeProvider);

    return MaterialApp.router(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      locale: Locale(localeName),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
