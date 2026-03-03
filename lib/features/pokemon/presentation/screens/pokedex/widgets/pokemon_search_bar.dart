import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../providers/search_filter_provider.dart';

/// Barra de búsqueda con un botón de filtro a la derecha.
class PokemonSearchBar extends ConsumerStatefulWidget {
  const PokemonSearchBar({super.key, required this.onFilterTap});

  final VoidCallback onFilterTap;

  @override
  ConsumerState<PokemonSearchBar> createState() => _PokemonSearchBarState();
}

class _PokemonSearchBarState extends ConsumerState<PokemonSearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeFilter = ref.watch(typeFilterProvider);

    return Row(
      children: [
        Expanded(
          child: TextField(
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            controller: _controller,
            decoration: InputDecoration(
              hintText: _localizedHint(context),
              prefixIcon: const Icon(Icons.search, color: Color(0xff9e9e9e)),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        _controller.clear();
                        ref.read(searchQueryProvider.notifier).clear();
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Color(0xffe0e0e0), width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Color(0xffe0e0e0), width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: AppColors.secondary, width: 2),
              ),
            ),
            onChanged: (v) => ref.read(searchQueryProvider.notifier).update(v),
          ),
        ),
        const SizedBox(width: 8),
        _FilterButton(
          hasActiveFilter: activeFilter != null,
          onTap: widget.onFilterTap,
        ),
      ],
    );
  }

  String _localizedHint(BuildContext context) {
    return AppLocalizations.of(context)?.searchHint ?? 'Search a Pokémon...';
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.hasActiveFilter, required this.onTap});

  final bool hasActiveFilter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: hasActiveFilter ? AppColors.secondary : AppColors.background,
          shape: BoxShape.circle,
          border: Border.all(
            color: hasActiveFilter ? AppColors.secondary : Color(0xffe0e0e0),
          ),
        ),
        child: Icon(
          Icons.filter_alt,
          color: hasActiveFilter ? Colors.white : Color(0xff9e9e9e),
          size: 22,
        ),
      ),
    );
  }
}
