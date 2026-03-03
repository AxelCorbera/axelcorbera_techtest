// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Pokédex';

  @override
  String get splashTagline => 'Gotta catch \'em all!';

  @override
  String get onboardingTitle1 => 'All Pokémon in one place';

  @override
  String get onboardingDesc1 =>
      'Access a wide list of Pokémon from all generations created by Nintendo';

  @override
  String get onboardingTitle2 => 'Keep your Pokédex updated';

  @override
  String get onboardingDesc2 =>
      'Sign up and save your profile, favorite Pokémon, settings and much more in the app';

  @override
  String get onboardingButtonNext => 'Continue';

  @override
  String get onboardingButtonStart => 'Let\'s go';

  @override
  String get navPokedex => 'Pokédex';

  @override
  String get navRegions => 'Regions';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navProfile => 'Profile';

  @override
  String get searchHint => 'Search a Pokémon...';

  @override
  String get filterTitle => 'Filter by type';

  @override
  String get filterType => 'Type';

  @override
  String get filterApply => 'Apply';

  @override
  String get filterCancel => 'Cancel';

  @override
  String get filterAll => 'All';

  @override
  String get noFavoritesTitle => 'No favorite Pokémon yet';

  @override
  String get noFavoritesDesc =>
      'Tap the heart icon on your favorite Pokémon and they will appear here.';

  @override
  String get regionsTitle => 'Regions';

  @override
  String get regionsSoonTitle => 'Coming soon';

  @override
  String get regionsSoonDesc =>
      'We are working to bring you this section. Come back later to discover all the news.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileTrainerName => 'Pokémon Trainer';

  @override
  String get profileExplorer => 'Explorer';

  @override
  String get profileCaptured => 'Caught';

  @override
  String get profileFavorites => 'Favorites';

  @override
  String get profileSettings => 'Settings';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileLanguageEn => 'English';

  @override
  String get profileLanguageEs => 'Spanish';

  @override
  String get profileVersion => 'Version';

  @override
  String get profileBuiltWith => 'Built with';

  @override
  String get detailBaseStats => 'Base Stats';

  @override
  String get detailAbilities => 'Abilities';

  @override
  String get detailAbility => 'Ability';

  @override
  String get detailHeight => 'Height';

  @override
  String get detailWeight => 'Weight';

  @override
  String get detailCategory => 'Category';

  @override
  String get detailGender => 'GENDER';

  @override
  String get detailGenderless => 'Genderless';

  @override
  String get detailWeaknesses => 'Weaknesses';

  @override
  String get statHp => 'HP';

  @override
  String get statAttack => 'Atk';

  @override
  String get statDefense => 'Def';

  @override
  String get statSpecialAttack => 'Sp.Atk';

  @override
  String get statSpecialDefense => 'Sp.Def';

  @override
  String get statSpeed => 'Speed';

  @override
  String get genericError => 'Error';

  @override
  String get errorLoading => 'Error loading data';

  @override
  String get errorRetry => 'Retry';

  @override
  String get noPokemonFound => 'No Pokémon found';
}
