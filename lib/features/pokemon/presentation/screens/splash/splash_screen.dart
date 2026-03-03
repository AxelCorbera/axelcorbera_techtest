import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../providers/pokemon_list_provider.dart';
import 'widgets/pokeball_loading_widget.dart';

/// Pantalla de inicio con Pokébola animada.
/// Inicia la carga completa de Pokémon en segundo plano y navega a /onboarding
/// solo cuando AMBAS condiciones se cumplen: animación finalizada Y datos cargados.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<double> _scaleUp;

  bool _animationDone = false;
  bool _dataReady = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleUp = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    // Iniciar la carga de todos los Pokémon.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(pokemonListProvider.notifier).loadAll();
    });

    // Esperar el tiempo mínimo de animación.
    Future.delayed(
      const Duration(milliseconds: AppConstants.splashDurationMs),
      () {
        if (!mounted) return;
        setState(() => _animationDone = true);
        _tryNavigate();
      },
    );
  }

  void _tryNavigate() {
    if (_animationDone && _dataReady && mounted) {
      context.go('/onboarding');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Observa el estado de carga; navega en cuanto termina (éxito o error).
    ref.listen<PokemonListState>(pokemonListProvider, (_, state) {
      if (!state.isLoading && !_dataReady) {
        setState(() => _dataReady = true);
        _tryNavigate();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: FadeTransition(
        opacity: _fadeIn,
        child: Center(
          child: ScaleTransition(
            scale: _scaleUp,
            child: const PokeballLoadingWidget(size: 200, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
