import 'package:flutter/material.dart';

/// Paleta de colores central para la aplicación Pokédex.
class AppColors {
  AppColors._();

  // Colores principales
  static const Color primary = Color(0xFF1E88E5);
  static const Color secondary = Color(0xFF173EA5);
  static const Color primaryDark = Color(0xFF9B0000);
  static const Color primaryLight = Color(0xFFFF5252);
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Textos
  static const Color textPrimary = Color(0xFF121212);
  static const Color textSecondary = Color(0xFF424242);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // UI
  static const Color buttonPrimary = Color(0xFF1E88E5);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color shimmerBase = Color(0xFFEEEEEE);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color female = Color(0xFFFF7596);

  // Colores de tipos de Pokémon
  static const Map<String, Color> typeColors = {
    'normal': Color(0xFF546E7A),
    'fire': Color(0xFFFF9800),
    'water': Color(0xFF2196F3),
    'electric': Color(0xFFFDD835),
    'grass': Color(0xFF8BC34A),
    'ice': Color(0xFF3D8BFF),
    'fighting': Color(0xFFE53935),
    'poison': Color(0xFF9C27B0),
    'ground': Color(0xFFFFB300),
    'flying': Color(0xFF00BCD4),
    'psychic': Color(0xFF673AB7),
    'bug': Color(0xFF43A047),
    'rock': Color(0xFF795548),
    'ghost': Color(0xFF8E24AA),
    'dragon': Color(0xFF00ACC1),
    'dark': Color(0xFF546E7A),
    'steel': Color(0xFF546E7A),
    'fairy': Color(0xFFE91E63),
  };

  // Rutas de iconos para tipos de Pokémon
  static const Map<String, String> typeIcons = {
    'normal': 'assets/icons/normal.png',
    'fire': 'assets/icons/fire.png',
    'water': 'assets/icons/water.png',
    'electric': 'assets/icons/electric.png',
    'grass': 'assets/icons/grass.png',
    'ice': 'assets/icons/ice.png',
    'fighting': 'assets/icons/fighting.png',
    'poison': 'assets/icons/poison.png',
    'ground': 'assets/icons/ground.png',
    'flying': 'assets/icons/flying.png',
    'psychic': 'assets/icons/psychic.png',
    'bug': 'assets/icons/bug.png',
    'rock': 'assets/icons/rock.png',
    'ghost': 'assets/icons/ghost.png',
    'dragon': 'assets/icons/dragon.png',
    'dark': 'assets/icons/dark.png',
    'steel': 'assets/icons/steel.png',
    'fairy': 'assets/icons/fairy.png',
  };

  // Rutas de iconos para elementos de tipos de Pokémon
  static const Map<String, String> typeElements = {
    'normal': 'assets/icons/elements/normal.png',
    'fire': 'assets/icons/elements/fire.png',
    'water': 'assets/icons/elements/water.png',
    'electric': 'assets/icons/elements/electric.png',
    'grass': 'assets/icons/elements/grass.png',
    'ice': 'assets/icons/elements/ice.png',
    'fighting': 'assets/icons/elements/fighting.png',
    'poison': 'assets/icons/elements/poison.png',
    'ground': 'assets/icons/elements/ground.png',
    'flying': 'assets/icons/elements/flying.png',
    'psychic': 'assets/icons/elements/psychic.png',
    'bug': 'assets/icons/elements/bug.png',
    'rock': 'assets/icons/elements/rock.png',
    'ghost': 'assets/icons/elements/ghost.png',
    'dragon': 'assets/icons/elements/dragon.png',
    'dark': 'assets/icons/elements/dark.png',
    'steel': 'assets/icons/elements/steel.png',
    'fairy': 'assets/icons/elements/fairy.png',
  };

  static Color typeColor(String type) =>
      typeColors[type.toLowerCase()] ?? const Color(0xFF546E7A);

  static String? typeIconPath(String type) => typeIcons[type.toLowerCase()];

  static String? typeElementPath(String type) =>
      typeElements[type.toLowerCase()];
}
