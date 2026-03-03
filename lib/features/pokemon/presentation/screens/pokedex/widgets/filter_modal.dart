import 'package:axelcorbera_techtest/core/widgets/custom_button.dart';
import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../core/constants/app_constants.dart';
import '../../../../../../core/constants/pokemon_type_translations.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../core/theme/app_text_styles.dart';
import '../../../providers/search_filter_provider.dart';

/// Bottom-sheet modal for filtering Pokémon by type.
void showFilterModal(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _FilterModal(),
  );
}

class _FilterModal extends ConsumerStatefulWidget {
  const _FilterModal();

  @override
  ConsumerState<_FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends ConsumerState<_FilterModal> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = ref.read(typeFilterProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = ref.watch(localeProvider);
    final buttonWidth = MediaQuery.of(context).size.width / 1.1;

    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (_, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),
              // Handle
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                    FocusScope.of(context).unfocus();
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  l10n.filterTitle,
                  style: AppTextStyles.headlineMedium,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      title: Text(
                        l10n.filterType,
                        style: AppTextStyles.headlineMedium,
                      ),
                      iconColor: AppColors.textSecondary,
                      initiallyExpanded: true,
                      children: AppConstants.pokemonTypes
                          .map(
                            (type) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                PokemonTypeTranslations.translate(type, locale),
                              ),
                              trailing: Theme(
                                data: Theme.of(context).copyWith(
                                  checkboxTheme: CheckboxThemeData(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    fillColor: WidgetStateProperty.all(
                                      _selected == type
                                          ? AppColors.secondary
                                          : Colors.transparent,
                                    ),
                                    side: const BorderSide(
                                      width: 1,
                                      color: Color(0xffd6d6d6),
                                    ),
                                  ),
                                ),
                                child: Transform.scale(
                                  scale: 1.2,
                                  child: Checkbox(
                                    value: _selected == type,
                                    onChanged: (value) => setState(
                                      () => _selected = value! ? type : null,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 5,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      CustomButton(
                        text: l10n.filterApply,
                        onPressed: () {
                          ref
                              .read(typeFilterProvider.notifier)
                              .apply(_selected);
                          Navigator.pop(context);
                          FocusScope.of(context).unfocus();
                        },
                        width: buttonWidth,
                      ),
                      const SizedBox(height: 12),
                      CustomButton(
                        text: l10n.filterCancel,
                        onPressed: () {
                          Navigator.pop(context);
                          FocusScope.of(context).unfocus();
                        },
                        isPrimary: false,
                        width: buttonWidth,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
