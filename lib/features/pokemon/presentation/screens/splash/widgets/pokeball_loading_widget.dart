import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_colors.dart';

/// Pokebola animada que gira, utilizada durante los estados de carga.
class PokeballLoadingWidget extends StatefulWidget {
  const PokeballLoadingWidget({
    super.key,
    this.size = 100.0,
    this.color = AppColors.primary,
  });

  final double size;
  final Color color;

  @override
  State<PokeballLoadingWidget> createState() => _PokeballLoadingWidgetState();
}

class _PokeballLoadingWidgetState extends State<PokeballLoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotation;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _rotation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.15),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.15, end: 1.0),
        weight: 50,
      ),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) => Transform.scale(
        scale: _scale.value,
        child: Transform.rotate(
          angle: _rotation.value,
          child: Image.asset(
            'assets/images/pokeball.png',
            width: widget.size,
            height: widget.size,
          ),
        ),
      ),
    );
  }
}
