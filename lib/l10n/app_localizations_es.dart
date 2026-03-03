// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Pokédex';

  @override
  String get splashTagline => '¡Atrapa todos!';

  @override
  String get onboardingTitle1 => 'Todos los Pokémon en un solo lugar';

  @override
  String get onboardingDesc1 =>
      'Accede a una amplia lista de Pokémon de todas las generaciones creadas por Nintendo';

  @override
  String get onboardingTitle2 => 'Mantén tu Pokédex actualizada';

  @override
  String get onboardingDesc2 =>
      'Regístrate y guarda tu perfil, Pokémon favoritos, configuraciones y mucho más en la aplicación';

  @override
  String get onboardingButtonNext => 'Continuar';

  @override
  String get onboardingButtonStart => 'Empecemos';

  @override
  String get navPokedex => 'Pokédex';

  @override
  String get navRegions => 'Regiones';

  @override
  String get navFavorites => 'Favoritos';

  @override
  String get navProfile => 'Perfil';

  @override
  String get searchHint => 'Buscar un Pokémon...';

  @override
  String get filterTitle => 'Filtrar por tipo';

  @override
  String get filterType => 'Tipo';

  @override
  String get filterApply => 'Aplicar';

  @override
  String get filterCancel => 'Cancelar';

  @override
  String get filterAll => 'Todos';

  @override
  String get noFavoritesTitle => 'No has marcado ningún Pokémon como favorito';

  @override
  String get noFavoritesDesc =>
      'Haz click en el icono del corazón de tus Pokémon favoritos y aparecerán aquí.';

  @override
  String get regionsTitle => 'Regiones';

  @override
  String get regionsSoonTitle => 'Muy pronto disponible';

  @override
  String get regionsSoonDesc =>
      'Estamos trabajando para traerte esta sección. Vuelve más adelante para descubrir todas las novedades.';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileTrainerName => 'Pokémon Trainer';

  @override
  String get profileExplorer => 'Explorer';

  @override
  String get profileCaptured => 'Capturados';

  @override
  String get profileFavorites => 'Favoritos';

  @override
  String get profileSettings => 'Ajustes';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileLanguageEn => 'Inglés';

  @override
  String get profileLanguageEs => 'Español';

  @override
  String get profileVersion => 'Versión';

  @override
  String get profileBuiltWith => 'Hecho con';

  @override
  String get detailBaseStats => 'Estadísticas Base';

  @override
  String get detailAbilities => 'Habilidades';

  @override
  String get detailAbility => 'Habilidad';

  @override
  String get detailHeight => 'Altura';

  @override
  String get detailWeight => 'Peso';

  @override
  String get detailCategory => 'Categoría';

  @override
  String get detailGender => 'GÉNERO';

  @override
  String get detailGenderless => 'Sin género';

  @override
  String get detailWeaknesses => 'Debilidades';

  @override
  String get statHp => 'PS';

  @override
  String get statAttack => 'Atq';

  @override
  String get statDefense => 'Def';

  @override
  String get statSpecialAttack => 'Atq.Esp';

  @override
  String get statSpecialDefense => 'Def.Esp';

  @override
  String get statSpeed => 'Velocidad';

  @override
  String get genericError => 'Error';

  @override
  String get errorLoading => 'Error al cargar los datos';

  @override
  String get errorRetry => 'Reintentar';

  @override
  String get noPokemonFound => 'No se encontró ningún Pokémon';
}
