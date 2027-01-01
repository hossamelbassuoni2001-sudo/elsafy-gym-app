import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_logo.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import 'managers/trainees_list_view_model.dart';
import 'widgets/trainee_list_tile.dart';

/// Trainer trainees list screen matching `design/screens/16-trainees-list`.
class TraineesListScreen extends ConsumerWidget {
  const TraineesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final traineesAsync = ref.watch(allTraineesProvider);
    final filterState = ref.watch(traineesListViewModelProvider);
    final filterVm = ref.read(traineesListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        title: Row(
          children: [
            const ElSafyLogo(size: 36, borderRadius: 9999),
            const SizedBox(width: AppTheme.gutterSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.roleTrainer, style: textTheme.labelSmall),
                  Text(
                    l10n.traineesTitle,
                    style: textTheme.headlineSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.trainerUpgradeRequests),
            tooltip: l10n.upgradeRequestsTitle,
            icon: const Icon(Symbols.workspace_premium, size: 20),
          ),
          const SizedBox(width: 4),
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Symbols.person, size: 20),
          ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: filterVm.setQuery,
                      decoration: InputDecoration(
                        hintText: l10n.searchTraineeHint,
                        prefixIcon: Icon(
                          Symbols.search,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  ElSafyButton(
                    label: l10n.newButton,
                    icon: Symbols.person_add,
                    fullWidth: false,
                    onPressed: () => context.push(RouteNames.newSubscription),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Row(
                children: [
                  _TierChip(
                    label: l10n.filterAll,
                    selected: filterState.tier == TraineeTierFilter.all,
                    onTap: () => filterVm.setTier(TraineeTierFilter.all),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  _TierChip(
                    label: l10n.levelVip,
                    selected: filterState.tier == TraineeTierFilter.vip,
                    onTap: () => filterVm.setTier(TraineeTierFilter.vip),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  _TierChip(
                    label: l10n.levelRegular,
                    selected: filterState.tier == TraineeTierFilter.regular,
                    onTap: () => filterVm.setTier(TraineeTierFilter.regular),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterLg),
              Expanded(
                child: traineesAsync.when(
                  loading: () => const LoadingView(),
                  error: (err, _) => ErrorView(
                    message: l10n.errorGeneric,
                    onRetry: () => ref.invalidate(allTraineesProvider),
                    retryLabel: l10n.retry,
                  ),
                  data: (trainees) {
                    final filtered = filterVm.filterTrainees(trainees);
                    if (filtered.isEmpty) {
                      return EmptyView(
                        title: l10n.noTraineesFound,
                        icon: Symbols.group,
                      );
                    }
                    return ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppTheme.gutterMd),
                      itemBuilder: (context, index) {
                        final trainee = filtered[index];
                        return TraineeListTile(
                          trainee: trainee,
                          highlightNew: index == 0,
                          onTap: () => context.push(
                            '${RouteNames.trainerTrainees}/${trainee.uid}',
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TierChip extends StatelessWidget {
  const _TierChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: scheme.primary,
      backgroundColor: scheme.surfaceContainer,
      labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
          ),
      side: BorderSide(
        color: selected ? scheme.primary : scheme.outlineVariant,
      ),
      shape: const StadiumBorder(),
      showCheckmark: false,
    );
  }
}
