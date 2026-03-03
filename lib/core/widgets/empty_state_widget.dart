import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

/// Estado genérico vacío con un icono, título y subtítulo.
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.empty = true,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool empty;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // el Magikarp del Figma venía a color
            // Se utiliza un ColorFilter para darle un tono grisáceo
            ColorFiltered(
              colorFilter: const ColorFilter.matrix([
                0.2126,
                0.7152,
                0.0722,
                0,
                80,
                0.2126,
                0.7152,
                0.0722,
                0,
                80,
                0.2126,
                0.7152,
                0.0722,
                0,
                80,
                0,
                0,
                0,
                1,
                0,
              ]),
              child: Image.asset(
                empty
                    ? 'assets/images/error.png'
                    : 'assets/images/comming_soon.png',
                width: 200,
                height: 200,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: AppTextStyles.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              subtitle,
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
