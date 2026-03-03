import 'package:axelcorbera_techtest/core/theme/app_colors.dart';
import 'package:axelcorbera_techtest/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class GenderBar extends StatelessWidget {
  const GenderBar({required this.genderRate});

  /// Porcentaje de género a partir de gender_rate de PokeAPI
  final int genderRate;

  @override
  Widget build(BuildContext context) {
    final femaleRatio = genderRate / 8.0;
    final maleRatio = 1.0 - femaleRatio;
    final femalePct = femaleRatio * 100;
    final malePct = maleRatio * 100;

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: 12,
            child: Row(
              children: [
                if (maleRatio > 0)
                  Expanded(
                    flex: malePct.round(),
                    child: Container(color: AppColors.secondary),
                  ),
                if (femaleRatio > 0)
                  Expanded(
                    flex: femalePct.round(),
                    child: Container(color: AppColors.female),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Etiquetas de género
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.male,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  '${malePct.toStringAsFixed(1)}%',
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
            Row(
              children: [
                const Icon(
                  Icons.female,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  '${femalePct.toStringAsFixed(1)}%',
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
