import 'package:axelcorbera_techtest/core/widgets/skeleton_card_widget.dart';
import 'package:flutter/material.dart';

class SkeletonListItem extends StatelessWidget {
  const SkeletonListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
      physics: const NeverScrollableScrollPhysics(),

      itemCount: 10,
      itemBuilder: (_, __) => const SkeletonCardWidget(),
    );
  }
}
