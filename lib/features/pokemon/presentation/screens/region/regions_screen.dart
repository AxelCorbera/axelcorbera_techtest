import 'package:flutter/material.dart';
import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import '../../../../../core/widgets/widgets.dart';

/// Pestaña de regiones — muestra un marcador de "próximamente".
class RegionsScreen extends StatelessWidget {
  const RegionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Column(
        children: [
          // Coming soon content
          Expanded(
            child: EmptyStateWidget(
              icon: Icons.construction_outlined,
              title: l10n.regionsSoonTitle,
              subtitle: l10n.regionsSoonDesc,
              empty: false,
            ),
          ),
        ],
      ),
    );
  }
}
