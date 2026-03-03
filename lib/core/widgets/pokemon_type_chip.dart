import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/pokemon_type_translations.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../features/pokemon/presentation/providers/search_filter_provider.dart';

/// Chip que muestra el tipo de un Pokémon con su icono y nombre localizado.
class PokemonTypeChip extends ConsumerWidget {
  const PokemonTypeChip({super.key, required this.type});

  final String type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final typeColor = AppColors.typeColor(type);
    final iconPath = AppColors.typeIconPath(type);
    final label = PokemonTypeTranslations.translate(type, locale);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: typeColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconPath != null) ...[
            Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(2),
              child: Image.asset(iconPath, color: typeColor),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: AppTextStyles.labelMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
